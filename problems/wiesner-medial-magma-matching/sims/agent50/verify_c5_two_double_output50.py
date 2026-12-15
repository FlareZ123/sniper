from collections import Counter
from pathlib import Path
import sys
EXPECTED=[1382,1385,1395,1401,1402,1407,1412,1417,1418,1442,1455,1456]
EXPECTED_ROWS={1382:593,1385:542,1395:519,1401:766,1402:762,1407:724,1412:770,1417:582,1418:582,1442:790,1455:742,1456:742}
def main(path,shard):
 rows=[x.split() for x in Path(path).read_text().splitlines() if x.strip()]
 assert len(rows)==12 and len({int(x[0]) for x in rows})==12
 assert all(int(x[1])==EXPECTED[shard] for x in rows)
 assert all(len(x)>=14 and int(x[13])==EXPECTED_ROWS[EXPECTED[shard]] for x in rows)
 counts=Counter(x[5] for x in rows)
 assert set(counts)<= {"EXCLUDE","PASS","UNKNOWN"} and counts["UNKNOWN"]==0,counts
 print(f"support {EXPECTED[shard]}: {dict(counts)}")
 if counts["PASS"]:print("PASS denotes a relaxation survivor, not a literal magma witness.")
 else:print("All 12 cost/deficit allocations are excluded.")
if __name__=="__main__":
 if len(sys.argv)!=3:raise SystemExit("usage: verify.py output.txt shard")
 main(sys.argv[1],int(sys.argv[2]))
