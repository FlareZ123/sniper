#!/usr/bin/env python3
"""Selectively unpack the supplied split Lean release without static archives.

Run from this directory after concatenating the two attachment parts, in .001,
.002 order, into toolchain.zip.  The zip contains one tar.zst.  Streaming it
avoids creating another 608 MB intermediate file.
"""

from pathlib import Path
import json
import tarfile
import zipfile
import zstandard

root = Path(__file__).resolve().parent
destination = root / "runtime"
destination.mkdir(exist_ok=True)
selected = []


def wanted(name):
    if "/bin/" in name:
        return name.rsplit("/", 1)[-1] in ("lean", "leanchecker")
    if "/lib/" in name and ".so" in name:
        return True
    if "/lib/lean/" in name:
        return name.endswith((".olean", ".olean.private", ".olean.server", ".ir"))
    return "/src/lean/" in name and name.endswith(".lean")


with zipfile.ZipFile(root / "toolchain.zip") as z:
    assert len(z.namelist()) == 1 and z.namelist()[0].endswith(".tar.zst")
    with z.open(z.namelist()[0]) as src:
        with zstandard.ZstdDecompressor().stream_reader(src) as raw:
            with tarfile.open(fileobj=raw, mode="r|") as archive:
                for member in archive:
                    if wanted(member.name):
                        archive.extract(member, path=destination, filter="data")
                        selected.append({"path": member.name, "bytes": member.size})

manifest = {"source": "supplied lean-4.36.0-rc2-linux.zip.001 and .002",
            "archive": "toolchain.zip", "entries": selected,
            "selected_bytes": sum(x["bytes"] for x in selected)}
(root / "toolchain-extraction.json").write_text(json.dumps(manifest, indent=2) + "\n")
print(json.dumps({"selected_entries": len(selected),
                  "selected_bytes": manifest["selected_bytes"]}))
