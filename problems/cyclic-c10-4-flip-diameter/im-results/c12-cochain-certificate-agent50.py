"""Exact integer-only certificate of distance >=42 in C(12,4)."""
from itertools import combinations
from math import comb
N = 12
A = {(0,2,8),(0,2,9),(0,2,10),(0,3,6),(0,3,7),(0,3,8),(0,3,9),(0,4,6),(0,4,7),(0,4,8),(0,5,7),(1,3,6),(1,3,7),(1,3,8),(1,4,6),(2,4,6),(2,9,11),(3,8,11),(3,9,11),(4,7,10),(4,7,11),(4,8,10),(4,8,11),(4,9,11),(5,7,10),(5,7,11),(5,8,10),(6,8,10)}
B = {(0,6,10),(0,7,9),(0,7,10),(1,3,11),(1,4,11),(1,5,9),(1,5,10),(1,5,11),(1,6,9),(1,6,10),(1,6,11),(1,7,9),(1,7,10),(2,4,10),(2,4,11),(2,5,8),(2,5,9),(2,5,10),(2,5,11),(2,6,8),(2,6,9),(2,7,9),(3,5,8),(3,5,9),(3,5,10),(3,6,8),(4,6,8),(7,9,11)}
ENCODED = "0----0+----0+--00+-0++++++++-0000+00+++0+++++0+0+00+++0+++++0+0+0++0++0++++00+++++++-0000++++++++0+0++++++++++++0+0++++++++++++0++++++++++00++++++00+00+0++00++00+++++++++0++---0+++++++++00++0++--++++0-0-------0-00++++++00+0-0+++0+++++--++-0+++++++0+++++++++++++0++0-++++0++++++++++00++000++++0+++0+0---0+++0-0-0+-000-00--+++00-------0--++0+0+0+++++++0++++0++++0++++0-0---0+++0+0+00000+0---00+00-----00--0--+++++00-000------000--------000------------000--------0+"
def separated(t):
    return min(t[1]-t[0], t[2]-t[1], N+t[0]-t[2]) >= 2
def intertwines(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
for T in (A,B):
    assert len(T)==comb(N-4,2)
    assert all(separated(t) for t in T)
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
five=list(combinations(range(N),5))
assert len(ENCODED)==comb(N-1,5)
z=dict(zip(combinations(range(1,N),5),map({"-":-1,"0":0,"+":1}.__getitem__,ENCODED),strict=True))
def weight(s):
    return z.get(s,0)
for s in combinations(range(N),6):
    assert abs(sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6)))<=1
def chain(T):
    return [s for s in five if all(not separated(t) or t in T for t in combinations(s,3))]
cA,cB=chain(A),chain(B)
assert len(cA)==len(cB)==comb(N-3,2)
wA,wB=sum(map(weight,cA)),sum(map(weight,cB))
assert wB-wA==42
assert max(sum(v in t for t in A|B) for v in range(N))==14
print("Cochain inequalities:",comb(N,6),"simplices:",len(cA),len(cB),"weights:",wA,wB,"lower bound:",wB-wA)
