#!/usr/bin/env python3
"""Verify and inspect the already-pinned Masoero--Ruzza v3 TeX source.

This is a read-only source inspection: it never extracts archive paths to disk
and refuses any archive/member whose SHA256 differs from the recorded run.
"""
import gzip
import hashlib
import io
import re
import subprocess
import tarfile
import tempfile
from pathlib import Path

ARXIV_ID = "2605.24563v3"
URLS = (
    f"https://export.arxiv.org/e-print/{ARXIV_ID}",
    f"https://arxiv.org/e-print/{ARXIV_ID}",
)
ARCHIVE_SHA256 = "24cf1fb158fcd8bda13cc523849f159754c2623a38335092dcf3e86b97bf9ec6"
MEMBER_NAME = "Laguerre_V3.tex"
MEMBER_SHA256 = "597442d2801fede3940c53b84437797af0ff3e24d0152fe105329fec202a5d35"


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def retrieve():
    errors = []
    for url in URLS:
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "source.bin"
            try:
                result = subprocess.run(
                    [
                        "curl", "--fail", "--silent", "--show-error", "--location",
                        "--proto", "=https", "--proto-redir", "=https",
                        "--connect-timeout", "10", "--max-time", "40",
                        "--max-filesize", str(16 * 1024 * 1024),
                        "--output", str(path), url,
                    ],
                    capture_output=True, timeout=45, check=False,
                )
                if result.returncode:
                    raise RuntimeError(
                        f"curl exit {result.returncode}: "
                        f"{result.stderr.decode('utf-8', 'replace')[:200]}"
                    )
                raw = path.read_bytes()
                if sha256(raw) != ARCHIVE_SHA256:
                    raise RuntimeError("archive SHA256 differs from pinned run")
                expanded = gzip.decompress(raw) if raw.startswith(b"\x1f\x8b") else raw
                with tarfile.open(fileobj=io.BytesIO(expanded), mode="r:") as archive:
                    matches = [
                        member for member in archive.getmembers()
                        if member.isfile() and Path(member.name).name == MEMBER_NAME
                    ]
                    if len(matches) != 1:
                        raise RuntimeError(f"expected one {MEMBER_NAME}, found {len(matches)}")
                    stream = archive.extractfile(matches[0])
                    if stream is None:
                        raise RuntimeError("pinned TeX member has no payload")
                    tex = stream.read(matches[0].size + 1)
                if len(tex) != matches[0].size:
                    raise RuntimeError("incomplete TeX member")
                if sha256(tex) != MEMBER_SHA256:
                    raise RuntimeError("TeX member SHA256 differs from pinned run")
                return raw, tex
            except Exception as exc:
                errors.append(f"{url}: {exc}")
    raise RuntimeError("Pinned source retrieval failed: " + " | ".join(errors))


def main():
    raw, tex = retrieve()
    text = tex.decode("utf-8-sig")
    lines = re.split(r"\r\n|\r|\n", text)
    if lines and lines[-1] == "":
        lines.pop()
    print(f"ARXIV_ID={ARXIV_ID}")
    print(f"ARCHIVE_BYTES={len(raw)} ARCHIVE_SHA256={sha256(raw)}")
    print(f"MEMBER={MEMBER_NAME} BYTES={len(tex)} SHA256={sha256(tex)} LINES={len(lines)}")

    print("\n=== Section headings ===")
    for i, line in enumerate(lines, 1):
        if re.match(r"\s*\\(?:section|subsection|subsubsection)\*?\s*\{", line):
            print(f"{i}: {line[:500]}")

    print("\n=== Relevant-term counts and line numbers ===")
    terms = (
        "coalescence", "Clarkson", "Dunning", "Wronskian", "discriminant",
        "resultant", "multiple root", "root collision", "rectangular",
        "Laguerre", "Newton polygon", "Puiseux",
    )
    for term in terms:
        positions = [i + 1 for i, line in enumerate(lines) if term.lower() in line.lower()]
        shown = positions if len(positions) <= 35 else positions[:18] + ["..."] + positions[-12:]
        print(f"{term}: count={len(positions)} lines={shown}")

    print("\n=== Theorem-like environment starts ===")
    env = re.compile(r"\\begin\s*\{(theorem|proposition|lemma|corollary|conjecture|definition)\}", re.I)
    for i, line in enumerate(lines):
        match = env.search(line)
        if match:
            print(f"{i+1}: {line[:700]}")
            for j in range(i + 1, min(i + 3, len(lines))):
                print(f"{j+1}: {lines[j][:700]}")

    # The pinned run located these coalescence/Dunning occurrences. Print
    # their surrounding source, not a keyword-only absence report.
    focus = re.compile(
        r"coalescen|Clarkson|Dunning|discriminant|resultant|multiple[- ]roots?|root collision",
        re.I,
    )
    centers = [i for i, line in enumerate(lines) if focus.search(line)]
    windows = []
    for center in centers:
        start, end = max(0, center - 4), min(len(lines), center + 5)
        if windows and start <= windows[-1][1] + 1:
            windows[-1] = (windows[-1][0], max(windows[-1][1], end))
        else:
            windows.append((start, end))
    print("\n=== Context around every coalescence / author / discriminant hit ===")
    for start, end in windows:
        print(f"\n--- source lines {start+1}-{end} ---")
        for i in range(start, end):
            print(f"{i+1}: {lines[i][:1200]}")

    # Also expose the first and last Wronskian occurrences in case the
    # theorem is phrased without the word "discriminant".
    wronskian = [i for i, line in enumerate(lines) if re.search(r"Wronskian", line, re.I)]
    selected = wronskian[:8] + wronskian[-8:] if len(wronskian) > 16 else wronskian
    print("\n=== Wronskian source contexts ===")
    for i in selected:
        print(f"\n--- source line {i+1} ---")
        for j in range(max(0, i - 2), min(len(lines), i + 3)):
            print(f"{j+1}: {lines[j][:1200]}")


if __name__ == "__main__":
    main()
