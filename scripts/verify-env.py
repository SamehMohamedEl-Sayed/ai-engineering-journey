"""Smoke-test the local environment: Python, Ollama, Postgres(pgvector), Redis, API keys.

Run from the repo root:  uv run python scripts/verify-env.py
Only checks; changes nothing. API keys are reported as present/absent, never printed.
"""

from __future__ import annotations

import os
import socket
import sys
from pathlib import Path

import httpx

ROOT = Path(__file__).resolve().parent.parent


def load_env() -> None:
    env_file = ROOT / ".env"
    if not env_file.exists():
        return
    for raw in env_file.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if line and not line.startswith("#") and "=" in line:
            key, _, value = line.partition("=")
            os.environ.setdefault(key.strip(), value.strip())


def port_open(port: int) -> bool:
    with socket.socket() as s:
        s.settimeout(1)
        return s.connect_ex(("127.0.0.1", port)) == 0


def main() -> int:
    load_env()
    results: list[tuple[str, bool, str]] = []

    results.append(("Python 3.12", sys.version_info[:2] == (3, 12), sys.version.split()[0]))

    base = os.environ.get("OLLAMA_BASE_URL", "http://localhost:11434")
    try:
        tags = httpx.get(f"{base}/api/tags", timeout=3).json()
        names = sorted(m["name"] for m in tags.get("models", []))
        results.append(("Ollama server", True, ", ".join(names) or "no models pulled"))
    except httpx.HTTPError as exc:
        results.append(("Ollama server", False, str(exc)))

    results.append(("Postgres :5432", port_open(5432), "pgvector/pgvector:pg16"))
    results.append(("Redis :6379", port_open(6379), "redis:7-alpine"))

    for key in ("OPENAI_API_KEY", "ANTHROPIC_API_KEY"):
        present = bool(os.environ.get(key))
        results.append((key, present, "set" if present else "missing (needed from Day 2)"))

    width = max(len(name) for name, _, _ in results)
    for name, ok, detail in results:
        mark = "OK  " if ok else ("TODO" if name.endswith("_API_KEY") else "FAIL")
        print(f"[{mark}] {name.ljust(width)}  {detail}")

    return 0 if all(ok for name, ok, _ in results if not name.endswith("_API_KEY")) else 1


if __name__ == "__main__":
    raise SystemExit(main())
