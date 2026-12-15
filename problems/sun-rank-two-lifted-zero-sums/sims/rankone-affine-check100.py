"""Check the exact rank-one census against independent p=13 maxima and p=17 exploration."""
import sys
from pathlib import Path
p=int(sys.argv[1])
rows=Path(sys.argv[2]).read_text().splitlines()
caps=[int(x.split()[3]) for x in rows if x.startswith("cap ")]
shapes=[tuple(map(int,x.split()[1:])) for x in rows if x.startswith("shape ")]
expected={
    13:([8,12,14,16,16,18,18,20,20,22,22,24],54,33477),
    17:([10,14,16,18,20,22,22,24,24,26,26,28,28,30,30,32],139,426513),
}
m,n,states=expected[p]
assert caps==m, (caps,m)
assert len(shapes)==n, len(shapes)
assert f"states={states} " in rows[0], rows[0]
assert all(len(a)==p-1 and a==tuple(sorted(a,reverse=True)) for a in shapes)
assert len(set(shapes))==len(shapes)
for i,a in enumerate(shapes):
    for j,b in enumerate(shapes):
        if i!=j:
            assert not all(x<=y for x,y in zip(a,b))
print(f"p={p}: {states} normalized feasible profiles, {n} maximal shapes, cap table confirmed")
