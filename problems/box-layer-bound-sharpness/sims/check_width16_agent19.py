"""Exact witness for a 16 by 51 rectangle-free grid in six colours.
No search or numerical tolerance is involved in this verification."""
from collections import Counter
from math import comb
BASE="""1210325304541204
0145321021235430
5103223450134104
5053035111322044
4524231123050504
1451232304254030
3405153015412432
5342520134351002
4041240235502311
1034501552124432
5222411340015453
2040452210333154
3233050524115442
0112345455302403
3015334542142201
3521024535012143
4502215412405313""".splitlines()
p=[1,2,0,4,5,3,7,8,6,9,10,11,12,13,14,15]
q=[1,2,0,4,5,3]
rows=[]
for word in BASE:
    r=tuple(map(int,word)); orig=r
    assert len(r)==16 and set(r)==set(range(6))
    for j in range(3):
        rows.append(r); out=[-1]*16
        for i in range(16):out[p[i]]=q[r[i]]
        r=tuple(out)
    assert r==orig
assert len(rows)==len(set(rows))==51
assert all(sorted(Counter(r).values())==[2,2,3,3,3,3] for r in rows)
C=Counter((i,j,r[i]) for r in rows for i in range(16) for j in range(i+1,16) if r[i]==r[j])
assert len(C)==714 and max(C.values())==1
missing=[(i,j,c) for i in range(16) for j in range(i+1,16) for c in range(6) if (i,j,c) not in C]
assert missing==[(6,12,2),(7,12,0),(8,12,1),(10,14,3),(10,14,4),(10,14,5)]
assert 6*comb(16,2)//14==51
print("PASS: width 16, height 51, 714 distinct colored slots, six omissions:",missing)
