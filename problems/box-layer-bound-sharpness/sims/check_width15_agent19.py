"""Exact witness for a 15 by 52 rectangle-free grid in six colours."""
from collections import Counter
from math import comb
BASE="""400301552145322
435024512102345
541504350134220
330215152443210
551320430424132
054353350122421
440331205051512
514232040142533
540435320510211
024452334501105
023324504511250
342220303151455
001354211045253
020433152213054
251042503450331
451122300501324
405215240335431""".splitlines()
p=[1,2,0,4,5,3,7,8,6,10,11,9,13,14,12]
q=[1,2,0,4,5,3]
fixed=tuple(map(int,"012012012345345"))
def T(r):
    out=[-1]*15
    for i,c in enumerate(r):out[p[i]]=q[c]
    return tuple(out)
rows=[]
for word in BASE:
    r=tuple(map(int,word)); orig=r
    assert len(r)==15 and set(r)==set(range(6))
    for j in range(3):rows.append(r);r=T(r)
    assert r==orig
assert T(fixed)==fixed
rows.append(fixed)
assert len(rows)==len(set(rows))==52
assert all(sorted(Counter(r).values())==[2,2,2,3,3,3] for r in rows)
C=Counter((i,j,r[i]) for r in rows for i in range(15) for j in range(i+1,15) if r[i]==r[j])
assert len(C)==624 and max(C.values())==1
missing=[(i,j,c) for i in range(15) for j in range(i+1,15) for c in range(6) if (i,j,c) not in C]
assert missing==[(0,13,3),(0,14,2),(1,12,0),(1,14,4),(2,12,5),(2,13,1)]
assert 6*comb(15,2)//12==52
print("PASS: width 15, height 52, 624 distinct colored slots, six omissions:",missing)
