"""Read exact arXiv TeX source without executing it or extracting an archive."""
import argparse
import gzip
import hashlib
import io
import json
import os
import re
import subprocess
import tarfile
import tempfile
from pathlib import Path

MAX_RAW = 16 * 1024 * 1024
MAX_EXPANDED = 48 * 1024 * 1024
MAX_TEX = 4 * 1024 * 1024
MAX_MEMBERS = 1000
MAX_TERMS = 12
MAX_LOCATIONS = 40
ID = re.compile(r"[0-9]{4}\.[0-9]{4,5}v[1-9][0-9]{0,2}\Z")
HOSTS = ("arxiv.org", "export.arxiv.org")


def digest(data):
    return hashlib.sha256(data).hexdigest()


def parse_terms(value):
    terms = [v.strip() for v in value.split(";")]
    if not 1 <= len(terms) <= MAX_TERMS or any(not v or len(v) > 160 or not v.isprintable() for v in terms):
        raise ValueError(f"Supply 1-{MAX_TERMS} nonempty printable literal terms, separated by semicolons")
    return terms


def source_members(raw):
    if not raw or len(raw) > MAX_RAW:
        raise ValueError("Raw source size outside bounds")
    if raw.startswith(b"\x1f\x8b"):
        with gzip.GzipFile(fileobj=io.BytesIO(raw)) as stream:
            data = stream.read(MAX_EXPANDED + 1)
    else:
        data = raw
    if len(data) > MAX_EXPANDED:
        raise ValueError("Expanded source size outside bounds")
    members = []
    total = 0
    try:
        archive = tarfile.open(fileobj=io.BytesIO(data), mode="r:")
    except tarfile.ReadError:
        if data.lstrip().startswith((b"<", b"%PDF-")) or len(data) > MAX_TEX or not re.search(rb"\\(?:documentclass|begin\{document\}|input\b)", data):
            raise ValueError("Response is neither a supported TeX tar nor a single TeX document")
        members.append(("single.tex", data))
    else:
        with archive:
            for i, member in enumerate(archive, 1):
                if i > MAX_MEMBERS:
                    raise ValueError("Archive member limit exceeded")
                if not member.isfile() or not member.name.lower().endswith((".tex", ".ltx")):
                    continue
                if member.size > MAX_TEX or total + member.size > MAX_TEX:
                    raise ValueError("TeX byte budget exceeded")
                stream = archive.extractfile(member)
                if stream is None:
                    raise ValueError("Missing regular member payload")
                with stream:
                    payload = stream.read(member.size + 1)
                if len(payload) != member.size:
                    raise ValueError("Incomplete member payload")
                total += len(payload)
                members.append((member.name, payload))
    if not members or len({name for name, _ in members}) != len(members):
        raise ValueError("No TeX members or duplicate member names")
    if len(members) > 100:
        raise ValueError("TeX member count exceeded")
    result = []
    for name, data in members:
        if len(name) > 512 or not name.isprintable():
            raise ValueError("Invalid member name")
        if b"\x00" in data:
            raise ValueError("NUL in TeX member")
        # Preserve every undecodable byte as a surrogate in the internal view.
        # Do not guess a legacy character encoding or replace bytes with U+FFFD.
        text = data.decode("utf-8-sig", errors="surrogateescape")
        result.append((name, data, text))
    return result


UNDECODABLE = re.compile(r"[\udc80-\udcff]")


def physical_lines(text):
    """CR, LF and CRLF are source line boundaries, not Unicode control characters."""
    if not text:
        return []
    lines = re.split(r"\r\n|\r|\n", text)
    if lines[-1] == "":
        lines.pop()
    return lines


def text_view(text):
    invalid = len(UNDECODABLE.findall(text))
    return {"text_view": "utf-8-sig+surrogateescape" if invalid else "utf-8-sig",
            "undecodable_bytes": invalid}


def safe_excerpt(text):
    """Render undecodable bytes visibly, without lone surrogates or partial escapes."""
    result = []
    remaining = 400
    escaped = 0
    for ch in text:
        bad = 0xDC80 <= ord(ch) <= 0xDCFF
        piece = r"\x%02x" % (ord(ch) - 0xDC00) if bad else ch
        if len(piece) > remaining:
            break
        result.append(piece)
        remaining -= len(piece)
        escaped += int(bad)
    return "".join(result), escaped


def evidence(raw, terms):
    files = source_members(raw)
    locations = []
    counts = []
    excerpt = None
    # Split each member once and compile one literal expression per term.
    # Keep the existing priority-ordered global location list, while giving
    # every term its own first location even if an earlier term fills that list.
    members = [(name, data, physical_lines(text), text_view(text)) for name, data, text in files]
    for term in terms:
        count = 0
        first_location = None
        skipped = []
        pattern = re.compile(re.escape(term), re.I)
        ascii_pattern = re.compile(re.escape(term), re.I | re.ASCII) if term.isascii() else None
        for name, _, lines, view in members:
            if view["undecodable_bytes"] and ascii_pattern is None:
                # Non-ASCII characters cannot reliably be mapped to bytes in an
                # unknown encoding; report the omission instead of a false absence.
                skipped.append(name)
                continue
            matcher = ascii_pattern if view["undecodable_bytes"] else pattern
            for i, line in enumerate(lines):
                match = matcher.search(line)
                if match is None:
                    continue
                count += 1
                if first_location is None:
                    first_location = {"file": name, "line": i + 1}
                if len(locations) < MAX_LOCATIONS:
                    locations.append({"term": term, "file": name, "line": i + 1})
                if excerpt is None:
                    # At most 25 whitespace-delimited tokens and 400 characters total.
                    # Never print an entire source member or archive into public logs.
                    context = line[match.start():] + " " + " ".join(lines[i+1:i+4])
                    words = context.split()
                    rendered, escaped = safe_excerpt(" ".join(words[:25]))
                    excerpt = {"file": name, "start_line": i + 1,
                               "text": rendered, "escaped_undecodable_bytes": escaped,
                               "partial": True}
        counts.append({"term": term, "matching_lines": count,
                       "first_location": first_location,
                       "skipped_non_utf8_members": skipped})
    return {"archive_bytes": len(raw), "archive_sha256": digest(raw),
            "members": [{"file": name, "bytes": len(data), "sha256": digest(data),
                         "lines": len(lines), **view} for name, data, lines, view in members],
            "term_counts": counts, "locations": locations,
            "locations_truncated": sum(x["matching_lines"] for x in counts) > len(locations),
            "short_excerpt": excerpt}


def retrieve(arxiv_id, terms):
    if ID.fullmatch(arxiv_id) is None:
        raise ValueError("Require a modern arXiv ID with an explicit version, e.g. 2608.27972v1")
    errors = []
    for host in HOSTS:
        url = f"https://{host}/e-print/{arxiv_id}"
        try:
            with tempfile.TemporaryDirectory() as tmp:
                path = Path(tmp) / "source.bin"
                proc = subprocess.run(["curl", "--fail", "--silent", "--show-error", "--location",
                                       "--proto", "=https", "--proto-redir", "=https",
                                       "--connect-timeout", "10", "--max-time", "40",
                                       "--max-filesize", str(MAX_RAW), "--output", str(path), url],
                                      capture_output=True, timeout=45)
                if proc.returncode:
                    raise ValueError(f"curl exit {proc.returncode}")
                if path.stat().st_size > MAX_RAW:
                    raise ValueError("Download exceeds byte budget")
                report = evidence(path.read_bytes(), terms)
                return {"requested_id": arxiv_id, "requested_url": url, **report,
                        "prior_attempts": errors}
        except (OSError, ValueError, EOFError, tarfile.TarError, subprocess.TimeoutExpired) as exc:
            errors.append({"url": url, "error": str(exc)[:240]})
    raise RuntimeError(json.dumps({"requested_id": arxiv_id, "failed_attempts": errors}, ensure_ascii=True))


def self_test():
    source = b"\\documentclass{article}\n\\begin{problem}\nWhat is the exact threshold?\n\\end{problem}\n"
    buffer = io.BytesIO()
    with tarfile.open(fileobj=buffer, mode="w") as archive:
        for name, payload in [("main.tex", source), ("../../untrusted.txt", b"not extracted")]:
            member = tarfile.TarInfo(name)
            member.size = len(payload)
            archive.addfile(member, io.BytesIO(payload))
        link = tarfile.TarInfo("evil.tex")
        link.type = tarfile.SYMTYPE
        link.linkname = "/etc/passwd"
        archive.addfile(link)
    raw = gzip.compress(buffer.getvalue(), mtime=0)
    result = evidence(raw, ["\\begin{problem}", "THRESHOLD", "absent"])
    assert result["archive_sha256"] == digest(raw)
    assert result["members"] == [{"file": "main.tex", "bytes": len(source), "sha256": digest(source),
                                  "lines": 4, "text_view": "utf-8-sig", "undecodable_bytes": 0}]
    assert [x["matching_lines"] for x in result["term_counts"]] == [1, 1, 0]
    assert result["short_excerpt"]["start_line"] == 2
    assert "exact threshold" in result["short_excerpt"]["text"]
    assert evidence(gzip.compress(source), ["threshold"])["members"][0]["file"] == "single.tex"
    assert evidence(source, ["absent"])["short_excerpt"] is None
    many = b"\\documentclass{article}\n" + b"match " * 100 + b"\n" + b"match\n" * 50
    report = evidence(many, ["match"])
    assert len(report["locations"]) == 40 and report["locations_truncated"]
    assert len(report["short_excerpt"]["text"].split()) <= 25
    assert len(report["short_excerpt"]["text"]) <= 400
    # Regression: common early terms must not hide a rare later match.
    late = evidence(many + b"rare theorem\\n", ["match", "RARE THEOREM", "absent"])
    assert len(late["locations"]) == MAX_LOCATIONS and late["locations_truncated"]
    assert late["term_counts"][0]["first_location"] == {"file": "single.tex", "line": 2}
    assert late["term_counts"][1]["first_location"] == {"file": "single.tex", "line": 53}
    assert late["term_counts"][2]["first_location"] is None
    # December 7 regression: two live retrievals of 2610.20267v1 failed
    # because byte 0xf2 was not valid UTF-8. Preserve the member hash, allow
    # ASCII navigation, and do not claim a non-ASCII absence.
    legacy = b"\\documentclass{article}\r\nNeedle \xf2 and \x85 bytes\r\nlast\r\n"
    report = evidence(legacy, ["NEEDLE", "\u00f2", "absent"])
    member = report["members"][0]
    assert member["sha256"] == digest(legacy) and member["bytes"] == len(legacy)
    assert member["lines"] == 3 and member["undecodable_bytes"] == 2
    assert member["text_view"] == "utf-8-sig+surrogateescape"
    assert report["term_counts"][0]["first_location"] == {"file": "single.tex", "line": 2}
    assert report["term_counts"][0]["skipped_non_utf8_members"] == []
    assert report["term_counts"][1]["skipped_non_utf8_members"] == ["single.tex"]
    assert report["term_counts"][2]["matching_lines"] == 0
    assert report["short_excerpt"]["escaped_undecodable_bytes"] == 2
    assert r"\xf2" in report["short_excerpt"]["text"] and r"\x85" in report["short_excerpt"]["text"]
    assert "\\udcf2" not in json.dumps(report)
    assert safe_excerpt("a" * 398 + "\udcf2") == ("a" * 398, 0)
    assert safe_excerpt("a" * 396 + "\udcf2") == ("a" * 396 + r"\xf2", 1)
    # A mixed archive still searches non-ASCII terms in valid UTF-8 members.
    buffer = io.BytesIO()
    utf8 = "\\documentclass{article}\nCaf\u00e9\n".encode("utf-8")
    with tarfile.open(fileobj=buffer, mode="w") as archive:
        for name, payload in [("legacy.tex", legacy), ("utf8.tex", utf8)]:
            member = tarfile.TarInfo(name)
            member.size = len(payload)
            archive.addfile(member, io.BytesIO(payload))
    mixed = evidence(gzip.compress(buffer.getvalue(), mtime=0), ["CAF\u00c9", "needle"])
    assert mixed["term_counts"][0]["matching_lines"] == 1
    assert mixed["term_counts"][0]["first_location"] == {"file": "utf8.tex", "line": 2}
    assert mixed["term_counts"][0]["skipped_non_utf8_members"] == ["legacy.tex"]
    assert mixed["term_counts"][1]["matching_lines"] == 1
    assert mixed["term_counts"][1]["skipped_non_utf8_members"] == []
    # Keep physical line coordinates even for a valid UTF-8 non-line separator.
    assert physical_lines("a\u0085b\r\nc\n") == ["a\u0085b", "c"]
    # Both actual rejected December 5 query lengths (7 and 8) and the
    # inclusive upper bound are valid; exceeding the bound still fails.
    for count in (7, 8, MAX_TERMS):
        terms = [f"term {i}" for i in range(count)]
        assert parse_terms(";".join(terms)) == terms
    for bad in [b"<html>Error</html>", b"%PDF-1.7", b"", b"\x1f\x8b"]:
        try:
            source_members(bad)
        except (ValueError, EOFError, OSError):
            pass
        else:
            raise AssertionError("Invalid source accepted")
    for bad in ["2608.27972", "https://example.com", "2608.27972v0", "../../a"]:
        assert ID.fullmatch(bad) is None
    for bad in ["", "a;;b", "a\nb", "a" * 161, ";".join(["a"] * (MAX_TERMS + 1))]:
        try:
            parse_terms(bad)
        except ValueError:
            pass
        else:
            raise AssertionError("Invalid terms accepted")
    print("PASS: tar/gzip/single source, hashes, literal locations, mixed byte-preserving search, bounded excerpt, invalid input and no archive extraction")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--id", default=os.environ.get("ARXIV_ID", ""))
    parser.add_argument("--terms", default=os.environ.get("ARXIV_TERMS", ""))
    args = parser.parse_args()
    if args.self_test:
        self_test()
    else:
        print(json.dumps(retrieve(args.id, parse_terms(args.terms)), ensure_ascii=True, indent=2))


if __name__ == "__main__":
    main()
