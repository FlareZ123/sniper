"""Expand bounded Organizer compaction data without publishing the transport.

Reuse the research checkpoint's exact literal parser and Git object helpers;
the existing compaction publisher independently validates the expanded diff.
"""
import re

from scripts.publish_research_checkpoint import (
    PATCH_MANIFEST_LIMIT, PATCH_INDEX_LIMIT, apply_literal_index_patches,
    diff_paths, git, mode, obj, out, parse_index_patch_manifest, read, require,
)

MANIFEST = "agents/organizer/.compaction-patches.json"
ROOT = "results/README.md"
PORTFOLIO = "problems/README.md"
CATALOGS = {"results/candidate-solutions.md", "results/partial-results.md"}
SHARD = re.compile(r"results/catalog-details-[0-9]{8}-[a-z0-9-]+\.md")


def expand_compaction_transport(parent, transport):
    """Expand only permitted literal records at the exact pinned parent."""
    require(mode(parent, MANIFEST) is None and mode(transport, MANIFEST) == "100644",
            "Expected new ordinary Organizer compaction manifest")
    raw = set(diff_paths(parent, transport))
    require(("A", MANIFEST) in raw and 1 <= len(raw) <= 2,
            "Transport may add only its manifest and an optional detail shard")
    manifest_blob = obj(transport, MANIFEST)
    require(int(out("cat-file", "-s", manifest_blob)) <= PATCH_MANIFEST_LIMIT,
            "Compaction manifest exceeds 1 MiB")
    items = parse_index_patch_manifest(read(transport, MANIFEST))
    targets = {item["path"] for item in items}
    extra = raw - {("A", MANIFEST)}
    if targets == {PORTFOLIO}:
        require(not extra, "Portfolio transport must contain only the manifest")
    else:
        require(targets == {ROOT} or targets <= CATALOGS,
                "Unsupported or mixed compaction index targets")
        require(len(extra) == 1, "Catalog/root transport needs exactly one new detail shard")
        status, shard = next(iter(extra))
        require(status == "A" and SHARD.fullmatch(shard)
                and mode(parent, shard) is None and mode(transport, shard) == "100644",
                "Expected a new ordinary bounded detail shard")
        require(int(out("cat-file", "-s", obj(transport, shard))) <= 131072,
                "Detail shard exceeds 128 KiB")
    planned = {}
    for item in items:
        path, base = item["path"], item["base_blob"]
        require(mode(parent, path) == mode(transport, path) == "100644"
                and obj(parent, path) == obj(transport, path) == base,
                "Compaction patch base blob/mode mismatch or direct edit: " + path)
        require(int(out("cat-file", "-s", base)) <= PATCH_INDEX_LIMIT,
                "Compaction index exceeds 64 MiB: " + path)
        revised = apply_literal_index_patches(read(parent, path), item["edits"])
        blob = git("hash-object", "-w", "--stdin", data=revised).stdout.decode().strip()
        require(blob != base and item.get("expected_blob", blob) == blob,
                "Reconstructed compaction blob mismatch: " + path)
        planned[path] = blob
        print("COMPACTION_PATCH_INDEX", path, base, blob, len(revised), flush=True)
    # Data only: never check out or execute the transport, and do not push
    # either it or the reconstructed local commit.
    git("read-tree", transport)
    git("update-index", "--force-remove", "--", MANIFEST)
    for path, blob in planned.items():
        git("update-index", "--add", "--cacheinfo", f"100644,{blob},{path}")
    tree = out("write-tree")
    expanded = out("commit-tree", tree, "-p", parent, "-m",
                   "Organizer: expand literal compaction transport " + transport[:12])
    expected = extra | {("M", path) for path in planned}
    require(set(diff_paths(parent, expanded)) == expected
            and obj(expanded, MANIFEST) is None
            and all(mode(expanded, path) == "100644" and obj(expanded, path) == blob
                    for path, blob in planned.items())
            and all(mode(expanded, path) == mode(transport, path)
                    and obj(expanded, path) == obj(transport, path)
                    for _, path in extra),
            "Unexpected expanded compaction diff")
    print("COMPACTION_PATCH_TRANSPORT", transport, "EXPANDED", expanded, flush=True)
    return expanded
