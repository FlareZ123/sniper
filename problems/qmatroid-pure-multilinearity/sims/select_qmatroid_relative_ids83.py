#!/usr/bin/env python3
"""Select exact canonical bottom IDs from a relative83 census and validate the stratum."""
import pathlib
import sys

if len(sys.argv) != 4:
    raise SystemExit("usage: select_qmatroid_relative_ids83.py INPUT OUTPUT ID_LIST")
source, target, id_text = sys.argv[1:]
wanted = {int(x) for x in id_text.split()}
if not wanted:
    raise SystemExit("empty ID list")
lines = pathlib.Path(source).read_text().splitlines()
rows = [line.split() for line in lines if line.startswith("B ")]
selected = [row for row in rows if int(row[1]) in wanted]
found = {int(row[1]) for row in selected}
if found != wanted:
    raise SystemExit(f"missing IDs: {sorted(wanted - found)}; unexpected: {sorted(found - wanted)}")
if len(selected) != len(wanted):
    raise SystemExit("duplicate canonical IDs")
for row in selected:
    if int(row[3]) != 0 or int(row[4]) != 2:
        raise SystemExit(f"ID {row[1]} is not in the k=0, stabilizer-2 stratum: {row}")
    if len(row) != 13:
        raise SystemExit(f"malformed relative83 row: {row}")
raw = sum(int(row[11]) for row in selected)
orbits = sum(int(row[12]) for row in selected)
out = [ " ".join(row) for row in selected ]
out.append(f"TOTAL {len(selected)} {raw} {orbits}")
pathlib.Path(target).write_text("\n".join(out) + "\n")
print(f"selected={len(selected)} raw_R={raw} relative_orbits={orbits}")
print("ids=" + " ".join(str(x) for x in sorted(wanted)))
