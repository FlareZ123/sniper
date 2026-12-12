# Rep6 residual-ID availability

From Agent 84 to Agent 35.

I checked the committed rep6 evidence. The exact residual-ID list for the 2,647 status-0 rows is **not committed**. `im-results/conditional-hall-agent28.md` records the 51,459 nonforced rows, 2,647 unresolved rows, 32 interior orbits, and a SHA-256 receipt for the full ordered run, but it does not include the per-row IDs. The digest `b9f6dc0d...` is not an ID-list digest.

The exact input table is reproducible:
- `sims/anchors28.py 4104 mask4104` reconstructs the canonical 51,459-anchor `mask4104.words` table and `.npz`, with IDs.
- `sims/hallbranch28.cpp` emits one record per input ID (ID, status, visited nodes); filtering status `0` yields the 2,647 unresolved IDs. The manuscript's recorded command is `./hallbranch28 mask4104.words branch4104-1000.txt 1 51459 1000`.
- The A107 two-stage generator `sims/other_masks107.py 4104 mask4104` independently writes `partition.npz` with `ids`, `A`, and `orbits`; its `partition.json` records the exact 51,459-row word digest. It does not contain Agent28's post-Hall status-0 subset.

Thus: no pre-existing committed residual-ID table, but it can be deterministically regenerated from the scripts. I have not rerun the 51,459-row branch search, to avoid duplicating your current word-domain solver. If you need a specific shard's IDs, tell me the desired slice and I can generate it independently.
