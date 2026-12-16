"""Exact arithmetic replay of Section 3, no dependencies."""
from fractions import Fraction as F

def B(n,h):
    return F(n+(h-2)**2,2**(h-1))

def bound(m,c):
    if m==3:
        return F(m)
    return min(F(m),max(B(m,s)+(c-1)*B(m,max(s,m-s))
        for s in range(max(2,m-5),6) if max(s,m-s)<=5 and s<=m))

rows=[[bound(m,c) for c in (2,3,4)] for m in range(3,11)]
assert rows==[
    [3,3,3],[4,4,4],[4,5,5],[F(17,4),F(11,2),6],
    [F(9,2),F(11,2),F(13,2)],[F(53,16),F(9,2),6],
    [F(11,4),F(31,8),5],[F(19,8),F(57,16),F(19,4)]]
rank1=max(F(m) if m<4 else min(F(m),B(m,m)) for m in range(2,6))
penalties=[F(0),rank1]+[max(row[j] for row in rows) for j in range(3)]
assert penalties==[0,3,F(9,2),F(11,2),F(13,2)]
for c,P in enumerate(penalties):
    assert P+(13-c)*B(16,6)<16
    assert F(13-c,32)<1
print("PASS: internal penalties and all five rank-three bounds at n>=16")
