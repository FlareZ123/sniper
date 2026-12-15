"""Gate exact two-arrival hazard certificate, including odd empty horizons."""
import sys
from pathlib import Path
lines=Path(sys.argv[1]).read_text().splitlines()
assert lines[0].startswith("n=24 t=10 ") and " block=2 sign=1 A=151 D=200 " in lines[0]
rows=[tuple(map(int,l.split())) for l in lines[1:] if l and l[0].isdigit()]
assert rows and all(len(r)==6 for r in rows)
assert [r[0] for r in rows]==list(range(0,2*len(rows),2))
assert all(-32760<=r[1]<=r[3]<=r[2]<=32760 and -24*32760<=r[4]<=24*32760 for r in rows)
assert all(r[5]>0 for r in rows[1:])
h=rows[-1][0]
assert rows[-1][1]>0,("no positive global minimum",rows[-1])
early=[v for r in rows for i,v in ((r[0],r[3]),(r[0]+1,r[4])) if 23<=i<h]
assert all(x>0 for x in early),("prefix gap",early)
print(f"PASS n24 t10 sign=1 separator=151/200 block=2 H={h} min={rows[-1][1]} early_min={min(early,default=rows[-1][1])}")
