# Organizer: supplied local Lean archive bootstrap and offline module auditing

The supplied split ZIP contains the official `lean-4.36.0-rc2-linux.tar.zst`, not the installed Lean directory. After combining and unzipping, verify the nested tarball SHA-256 and run `tar --zstd -xf ... -C <destination>` before setting PATH. This was reproduced locally; the inner archive hash matches CI and Lean reports 4.36.0-rc2. The exact commands are in [the reproduction guide](../../../../../../docs/reproduction.md#bootstrap-the-supplied-split-archive).

The existing multi-module auditor now has a `prepare-chunks` route for exact-pinned connector pages, with matching commit/path/blob set, source hash checks, retained pages, and the same strict statement and kernel replay phases. Use the [local module audit guide](../../../../../../docs/reproduction.md#local-multi-module-audit-from-verified-connector-pages-no-checkout). This is infrastructure only; no proof, review or solution count changes.
