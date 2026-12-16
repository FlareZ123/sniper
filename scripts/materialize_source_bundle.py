#!/usr/bin/env python3
"""Verify and materialize connector-exported problem-local text; never run it."""
import argparse
import base64
import binascii
import hashlib
import json
from pathlib import Path
import re

SCHEMA = "sniper-problem-source-bundle-v1"
REPOSITORY = "FlareZ123/sniper"
MAX_BYTES = 8000
MAX_JSON = 32768
PATH = re.compile(r"problems/[A-Za-z0-9][A-Za-z0-9_.-]*/(?:[A-Za-z0-9][A-Za-z0-9_.-]*/)*[A-Za-z0-9][A-Za-z0-9_.-]*")
SHA = re.compile(r"[0-9a-f]{40}")


def unique_object(pairs):
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError("duplicate JSON key: " + key)
        obj[key] = value
    return obj


def load_bundle(path):
    """Validate the entire bundle before creating any output directory."""
    with path.open("rb") as stream:
        raw = stream.read(MAX_JSON + 1)
    if len(raw) > MAX_JSON:
        raise ValueError("bundle JSON exceeds 32 KiB")
    data = json.loads(raw, object_pairs_hook=unique_object)
    if not isinstance(data, dict) or data.get("schema") != SCHEMA or data.get("repository") != REPOSITORY:
        raise ValueError("unsupported bundle schema or repository")
    rev, entries = data.get("revision"), data.get("files")
    if not isinstance(rev, str) or not SHA.fullmatch(rev) or not isinstance(entries, list) or not 1 <= len(entries) <= 4:
        raise ValueError("require one full revision and 1-4 files")
    sources, metadata, total = {}, {}, 0
    for entry in entries:
        if not isinstance(entry, dict):
            raise ValueError("invalid entry")
        name, blob, size, encoded = (entry.get(k) for k in ("path", "blob_sha", "size", "content_base64"))
        if not isinstance(name, str) or not PATH.fullmatch(name) or name in sources:
            raise ValueError("invalid or duplicate problem-local path")
        if not isinstance(blob, str) or not SHA.fullmatch(blob) or type(size) is not int or not 0 <= size <= MAX_BYTES or not isinstance(encoded, str):
            raise ValueError("invalid blob metadata: " + name)
        try:
            content = base64.b64decode(encoded, validate=True)
            content.decode("utf-8")
        except (ValueError, binascii.Error) as exc:
            raise ValueError("invalid encoded UTF-8 source: " + name) from exc
        if b"\0" in content or content.startswith(b"version https://git-lfs.github.com/spec/v1\n"):
            raise ValueError("binary data or Git LFS pointer: " + name)
        if len(content) != size or base64.b64encode(content).decode("ascii") != encoded:
            raise ValueError("inconsistent source size or encoding: " + name)
        if hashlib.sha1(f"blob {size}\0".encode("ascii") + content).hexdigest() != blob:
            raise ValueError("Git blob hash mismatch: " + name)
        total += size
        if total > MAX_BYTES:
            raise ValueError("bundle exceeds source-byte limit")
        sources[name] = content
        metadata[name] = {"blob_sha": blob, "size": size, "sha256": hashlib.sha256(content).hexdigest()}
    if len({name.split("/")[1] for name in sources}) != 1:
        raise ValueError("files must belong to one problem")
    if any(b.startswith(a + "/") for a in sources for b in sources if a != b):
        raise ValueError("file/directory collision")
    manifest = {"schema": "sniper-materialized-source-bundle-v1", "repository": REPOSITORY,
                "revision": rev, "bundle_sha256": hashlib.sha256(raw).hexdigest(),
                "files": metadata, "execution": "not-run"}
    return raw, sources, manifest


def materialize(bundle, out):
    raw, sources, manifest = load_bundle(bundle)
    out.mkdir(parents=True, exist_ok=False)
    (out / "bundle.json").write_bytes(raw)
    for name, content in sources.items():
        target = out / "sources" / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)
    (out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    return manifest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bundle", type=Path)
    parser.add_argument("--out", type=Path, required=True, help="new output directory")
    args = parser.parse_args()
    try:
        result = materialize(args.bundle, args.out)
    except (ValueError, OSError) as exc:
        parser.error(str(exc))
    print(f"Verified and materialized {len(result['files'])} file(s) at {result['revision']}; nothing executed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
