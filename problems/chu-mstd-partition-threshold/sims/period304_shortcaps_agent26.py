"""Exact short cap certificate for the period-304 construction."""
from period304_agent26 import F, FL, FR, m, T, B, q
U={0,1,2,5,9,10,11,12,14,15,16,21,24,25}

def cardinalities(S):
    mask=sum(1<<x for x in S)
    s=d=0
    for x in S:
        s |= mask<<x
        d |= mask>>x
    return (len(S),s.bit_count(),2*d.bit_count()-1)

QL, QR = 26*507, 26*79
for R,D,W,expected in [
    (FL,507,U,[(5922,25353,25347),(5965,21292,21291)]),
    (FR,79,{25-u for u in U},[(795,3958,3947),(664,3306,3305)])
]:
    N=26*D
    cap=R|set(range(m,N))
    A={x for x in cap if x//D in W}
    C=cap-A
    assert A|C==cap and not A&C
    actual=[cardinalities(S) for S in (A,C)]
    assert actual==expected and all(s>d for _,s,d in actual)
    print("short cap",N,actual)
J=QL-m
assert (QL,QR,J)==(13182,2054,11292)
assert J+QR-32+2*39==13392
assert 2*(7*38+5)<=13392
for L in (7,8,13):
    packed=set().union(*(set(x+B*j for x in t) for t in T for j in range(L)))
    assert packed==(set(range(B*L))-F)|{B*L+f for f in F}
for k in range(272,3000):
    L=(k-6)//38
    u=k-38*L-4
    assert L>=7 and 2<=u<=39 and J+B*L+QR+10*u<=8*k+13392
print("PASS: period 304, four short MSTD cap sets, R(k)<=8k+13392")
