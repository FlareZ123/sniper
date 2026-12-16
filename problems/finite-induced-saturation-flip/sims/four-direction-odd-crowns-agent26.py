"""Exact arithmetic and cycle certificates for the four-direction odd-crown theorem."""
from itertools import combinations
p=101
T=(p,0,1,14)
assert all(p%d for d in range(2,11))
def vec(s):
    return (0,1) if s==p else (1,s)
def det(u,v):
    return (u[0]*v[1]-u[1]*v[0])%p
def R(d,e,s):
    return -det(vec(d),vec(s))*pow(det(vec(s),vec(e)),-1,p)%p
rows={}
B={}
for d,e in combinations(T,2):
    a,b=[R(d,e,s) for s in T if s not in (d,e)]
    z=b*pow(a,-1,p)%p
    H={pow(z,i,p) for i in range(p-1)}
    h=len(H)
    rows[d,e]=(a,b,z,h,2*h//3)
    B[d,e]={s for s in range(p+1) if s not in T and R(d,e,s)*pow(a,-1,p)%p in H}
assert list(rows.values())==[(100,36,65,10,6),(1,31,31,25,16),
    (65,70,71,25,16),(1,71,71,25,16),(1,31,31,25,16),(1,65,65,10,6)]
assert B[p,1]&B[p,14]=={5,10,15,50,66}
assert not B[p,1]&B[p,14]&B[0,1]
good=[de for de,row in rows.items() if row[3]==25]
assert {s for de in good for s in T if s not in de}==set(T)

def pattern(lengths,gaps):
    selected=[];i=0
    for length,gap in zip(lengths,gaps):
        selected.extend(range(i,i+length))
        i+=length+gap
    assert i==50
    return set(selected)

def check(A,numleft,numright,edges,remove=None):
    assert sum(v%2==0 for v in A)==numleft
    assert sum(v%2==1 for v in A)==numright
    E={tuple(sorted((v,(v+1)%50))) for v in A if (v+1)%50 in A}
    if remove:
        assert remove in E
        E.remove(remove)
    assert len(E)==edges
    deg=[sum(v in e for e in E) for v in A]
    assert max(deg,default=0)<=1

check(pattern([4]+[2]*15,[1]*16),17,17,17,(1,2))
check(pattern([1]+[2]*16,[1]*17),17,16,16)
check(pattern([2]*16,[3]+[1]*15),16,16,16)
assert 16*(p-1)*5>3*p*25
print("PASS: six direction-pair orders, nonedge coverage, and all C50 packing patterns.")
