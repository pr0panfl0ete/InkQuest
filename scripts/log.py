#!/usr/bin/env python3
"""Schreibt CHANGELOG.md als Text fuer den Reader und als Beschreibung fuer ein Release.

Aufruf: log.py reader <Zieldatei> [<Version> <CrossInk-Version>]
        log.py release <Version> <CrossInk-Version>
"""
import datetime
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def sections():
    text = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    parts = re.split(r"^## ", text, flags=re.M)[1:]
    return [(part.split("\n", 1)[0].strip(), part.split("\n", 1)[1].strip()) for part in parts]


def with_current(version, upstream):
    """Eine neue CrossInk-Version hat noch keinen eigenen Eintrag."""
    entries = sections()
    if version and not any(title.split(" ")[0] == version for title, _ in entries):
        today = datetime.date.today().strftime("%d.%m.%Y")
        entries.insert(0, (f"{version} ({today})", f"- Neue Grundlage: CrossInk {upstream}"))
    return entries


def reader(target, version="", upstream=""):
    lines = []
    for title, body in with_current(version, upstream):
        lines.append(f"== {title} ==")
        lines += [re.sub(r"^- ", "• ", line) for line in body.splitlines() if line.strip()]
    text = "\n".join(lines) + "\n"
    assert ')LOG"' not in text
    pathlib.Path(target).write_text(
        "#pragma once\n\n// Created from CHANGELOG.md of the InkQuest repository.\n"
        'inline constexpr char INKQUEST_LOG[] = R"LOG(' + text + ')LOG";\n',
        encoding="utf-8",
    )


def release(version, upstream):
    body = next(body for title, body in with_current(version, upstream) if title.split(" ")[0] == version)
    print(f"{body}\n\nAuf Basis von [CrossInk {upstream}]"
          f"(https://github.com/uxjulia/CrossInk/releases/tag/{upstream}), nur für den Xteink X4 Pro.")


{"reader": reader, "release": release}[sys.argv[1]](*sys.argv[2:])
