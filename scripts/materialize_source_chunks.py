#!/usr/bin/env python3
"""Assemble pinned connector source pages offline; verify complete files, never run them."""
import argparse
import base64
import binascii
import hashlib
import json
from pathlib import Path
import re

SCHEMA = "sniper-problem-source-chunk-v1"
REPO = "FlareZ123/sniper"
CHUNK = 4500
MAX_BYTES = 524288
MAX_PAGES = 128
MAX_JSON = 16384
PATH = re.compile(r"problems/[A-Za-z0-9][A-Za-z0-9_.-]*/(?:[A-Za-z0-9][A-Za-z0-9_.-]*/)*[A-Za-z0-9][A-Za-z0-9_.-]*")
SHA = re.compile(r"[0-9a-f]{40}")
KEYS = {"schema", "repository", "revision", "path", "blob_sha", "size", "chunk_bytes", "index", "total_chunks", "content_base64"}


def unique_object(pairs):
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError("duplicate JSON key: " + key)
        obj[key] = value
    return obj


def digest(data):
    return hashlib.sha256(data).hexdigest()


def load_page(path):
    with path.open("rb") as stream:
        raw = stream.read(MAX_JSON + 1)
    if len(raw) > MAX_JSON:
        raise ValueError("page JSON exceeds 16 KiB")
    d = json.loads(raw, object_pairs_hook=unique_object)
    if not isinstance(d, dict) or set(d) != KEYS or d["schema"] != SCHEMA or d["repository"] != REPO:
        raise ValueError("unsupported or malformed page")
    name, rev, blob = d["path"], d["revision"], d["blob_sha"]
    if not isinstance(name, str) or len(name) > 1024 or not PATH.fullmatch(name):
        raise ValueError("invalid problem-local path")
    if any(not isinstance(x, str) or not SHA.fullmatch(x) for x in (rev, blob)):
        raise ValueError("invalid commit or blob SHA")
    size, chunk, index, total = (d[k] for k in ("size", "chunk_bytes", "index", "total_chunks"))
    if any(type(x) is not int for x in (size, chunk, index, total)) or not 0 <= size <= MAX_BYTES or chunk != CHUNK:
        raise ValueError("invalid chunk metadata")
    if total != max(1, (size + CHUNK - 1) // CHUNK) or not 0 <= index < total:
        raise ValueError("invalid chunk index or count")
    encoded = d["content_base64"]
    if not isinstance(encoded, str):
        raise ValueError("invalid base64 type")
    try:
        data = base64.b64decode(encoded, validate=True)
    except (ValueError, binascii.Error) as exc:
        raise ValueError("invalid base64") from exc
    if len(data) != min(CHUNK, size - index * CHUNK) or base64.b64encode(data).decode("ascii") != encoded:
        raise ValueError("wrong chunk length or noncanonical base64")
    return (rev, name, blob, size, total, index, data, raw)


def assemble(paths, *, max_files=4, gzip_paths=()):
    """Validate every page and full Git blob; exact module requests may opt in to gzip archives."""
    gzip_paths = frozenset(gzip_paths)
    if any(not isinstance(p, str) or not PATH.fullmatch(p) or not p.endswith(".lean.gz")
           for p in gzip_paths):
        raise ValueError("invalid explicit gzip source path")
    if type(max_files) is not int or not 1 <= max_files <= 8:
        raise ValueError("invalid source file limit")
    if not 1 <= len(paths) <= MAX_PAGES:
        raise ValueError("supply 1-128 pages")
    groups, revision = {}, None
    for path in paths:
        rev, name, blob, size, total, index, data, raw = load_page(path)
        if revision is not None and revision != rev:
            raise ValueError("mixed commit revisions")
        revision = rev
        group = groups.setdefault(name, {"pin": (blob, size, total), "pages": {}})
        if group["pin"] != (blob, size, total) or index in group["pages"]:
            raise ValueError("mixed metadata or duplicate chunk: " + name)
        group["pages"][index] = (data, raw)
    if not 1 <= len(groups) <= max_files or len({n.split("/")[1] for n in groups}) != 1:
        raise ValueError(f"require 1-{max_files} files from one problem")
    if not gzip_paths <= groups.keys():
        raise ValueError("missing explicitly selected gzip source")
    if sum(g["pin"][1] for g in groups.values()) > MAX_BYTES:
        raise ValueError("combined source bytes exceed 512 KiB")
    if any(b.startswith(a + "/") for a in groups for b in groups if a != b):
        raise ValueError("file/directory collision")
    sources, raw_pages, metadata = {}, [], {}
    for name, group in sorted(groups.items()):
        blob, size, total = group["pin"]
        pages = group["pages"]
        if set(pages) != set(range(total)):
            raise ValueError("missing chunk(s): " + name)
        content = b"".join(pages[i][0] for i in range(total))
        if len(content) != size or hashlib.sha1(f"blob {size}\0".encode("ascii") + content).hexdigest() != blob:
            raise ValueError("full Git blob hash mismatch: " + name)
        if name in gzip_paths:
            # The caller must pass these exact stored bytes to the bounded Lean
            # archive decoder; do not treat arbitrary binary files as text.
            if not content.startswith(b"\x1f\x8b"):
                raise ValueError("invalid gzip source archive: " + name)
        else:
            try:
                content.decode("utf-8")
            except UnicodeDecodeError as exc:
                raise ValueError("non-UTF-8 source: " + name) from exc
            if b"\0" in content or content.startswith(b"version https://git-lfs.github.com/spec/v1\n"):
                raise ValueError("binary data or Git LFS pointer: " + name)
        sources[name] = content
        chunk_records = []
        for i in range(total):
            raw = pages[i][1]
            filename = f"chunks/{len(raw_pages):03d}.json"
            raw_pages.append((filename, raw))
            chunk_records.append({"index": i, "file": filename, "sha256": digest(raw)})
        metadata[name] = {"blob_sha": blob, "size": size, "sha256": digest(content), "chunks": chunk_records}
    manifest = {"schema": "sniper-materialized-source-chunks-v1", "repository": REPO,
                "revision": revision, "files": metadata, "execution": "not-run"}
    return sources, raw_pages, manifest


def materialize(paths, out):
    sources, raw_pages, manifest = assemble(paths)
    out.mkdir(parents=True, exist_ok=False)
    (out / "chunks").mkdir()
    for name, raw in raw_pages:
        (out / name).write_bytes(raw)
    for name, data in sources.items():
        target = out / "sources" / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
    (out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    return manifest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pages", nargs="+", type=Path)
    parser.add_argument("--out", type=Path, required=True, help="new output directory")
    args = parser.parse_args()
    try:
        m = materialize(args.pages, args.out)
    except (ValueError, OSError) as exc:
        parser.error(str(exc))
    print(f"Verified and materialized {len(m['files'])} file(s) at {m['revision']}; nothing executed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
