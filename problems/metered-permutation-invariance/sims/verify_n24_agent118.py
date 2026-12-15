"""Exact signed n24 certificate log gate. No statistical estimates."""
import sys
from pathlib import Path
path, meter, sign, numerator, denominator = sys.argv[1:]
meter, sign, numerator, denominator = map(int,(meter,sign,numerator,denominator))
lines=Path(path).read_text().splitlines()
assert lines and lines[0].startswith(f"n=24 t={meter} "), lines[:1]
assert f" sign={sign} A={numerator} D={denominator} " in lines[0]
rows=[tuple(map(int,l.split())) for l in lines[1:] if l and l[0].isdigit()]
assert rows and all(len(r)==5 for r in rows)
assert [r[0] for r in rows]==list(range(len(rows)))
assert all(-32760<=r[1]<=r[3]<=r[2]<=32760 for r in rows)
assert all(r[4]>0 for r in rows[1:])
h=rows[-1][0]
assert rows[-1][1]>0, ("no positive global minimum",rows[-1])
early=[r[3] for r in rows if 23<=r[0]<h]
assert all(x>0 for x in early), ("prefix gap",early)
print(f"PASS n24 t{meter} sign={sign} separator={numerator}/{denominator} H={h} min={rows[-1][1]} early_min={min(early,default=rows[-1][1])}")
