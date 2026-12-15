"""Exact finite determinant-sign certificate; no numerical coordinate search."""
from itertools import combinations, product
from collections import Counter

A=[tuple(map(int,t)) for t in '0123 0235 0245 0356 0456 1234 1246 1345 1456 2345'.split()]
B=[tuple(map(int,t)) for t in '0125 0134 0145 0245 0346 1256 1345 2345 2346 2356'.split()]
A65=[tuple(map(int,t)) for t in '0135 1235 0345 0246 1246 0346 1256 2356 1456 3456'.split()]
B65=[tuple(map(int,t)) for t in '1234 0135 1345 0246 2346 0156 0256 2356 1456 3456'.split()]
T=list(combinations(range(7),4))
def closure(ts):
    return {f for t in ts for k in range(5) for f in combinations(t,k)}
def dual(K):
    return {tuple(sorted(set(range(7))-set(f))) for k in range(8)
            for f in combinations(range(7),k) if f not in K}
assert len(closure(A))==len(closure(B))==64
assert dual(closure(A))==closure(B) and dual(closure(B))==closure(A)
def relabel(ts,p):
    return {tuple(sorted(p[v] for v in t)) for t in ts}
assert relabel(A,(1,2,4,3,6,5,0))==set(B65)
assert relabel(B,(1,2,4,3,5,6,0))==set(A65)
def parity(seq):
    return (-1)**sum(x>y for i,x in enumerate(seq) for y in seq[i+1:])
def orient(ts):
    seen={0:1};queue=[0]
    while queue:
        i=queue.pop()
        for j in range(len(ts)):
            s=set(ts[i])&set(ts[j])
            if len(s)!=3:continue
            u=next(k for k in range(4) if ts[i][k] not in s)
            v=next(k for k in range(4) if ts[j][k] not in s)
            q=-seen[i]*((-1)**(u+v))
            if j in seen: assert seen[j]==q
            else: seen[j]=q;queue.append(j)
    assert len(seen)==len(ts)
    return [seen[i] for i in range(len(ts))]
def domains(ts):
    d={t:{-1,0,1} for t in T}
    signs=orient(ts)
    for t,s in zip(ts,signs):d[t]={s}
    incidence=Counter(f for t in ts for f in combinations(t,3))
    bd=sorted(f for f,c in incidence.items() if c==1)
    assert bd==[tuple(map(int,t)) for t in '012 013 024 036 046 126 135 156 246 356'.split()]
    for f in bd:
        t=next(t for t in ts if set(f)<=set(t))
        i=next(i for i,v in enumerate(t) if v not in f)
        sg=next(iter(d[t]))*(-1)**i
        for x in set(range(7))-set(f):
            t2=tuple(sorted((*f,x)));j=t2.index(x)
            d[t2]&={0,sg*(-1)**j}
    assert all(d.values())
    return d

def plucker(d,core,extra,expect,force=None):
    a,b,c,e=extra
    seq=[core+p for p in [(a,b),(c,e),(a,c),(b,e),(a,e),(b,c)]]
    vs=[tuple(sorted(t)) for t in seq];sg=[parity(t) for t in seq]
    coeff=[sg[0]*sg[1],-sg[2]*sg[3],sg[4]*sg[5]]
    assert coeff==expect
    allowed=[]
    for row in product(*(sorted(d[v]) for v in vs)):
        terms={row[2*i]*row[2*i+1]*coeff[i] for i in range(3)}-{0}
        if len(terms)!=1:allowed.append(row)
    if force is None:
        assert not allowed
    else:
        t,sign=force
        assert allowed and {row[vs.index(t)] for row in allowed}=={sign}
        d[t]={sign}

assert orient(A)==[1,-1,1,1,-1,1,1,-1,1,1]
assert orient(B)==[1,-1,-1,1,1,1,-1,1,-1,1]
d=domains(A)
plucker(d,(0,2),(1,3,4,5),[-1,1,-1],((0,2,3,4),-1))
plucker(d,(0,3),(1,2,5,6),[1,-1,1],((0,2,3,6),-1))
plucker(d,(2,3),(0,4,5,6),[1,-1,1])
print('PASS A convex nonrealizability, including zero nonfacet determinants')
d=domains(B)
plucker(d,(0,1),(2,3,4,5),[1,-1,1],((0,1,2,4),1))
plucker(d,(0,1),(2,4,5,6),[1,-1,1],((0,1,4,6),0))
plucker(d,(0,4),(1,2,3,6),[-1,1,-1])
print('PASS B convex nonrealizability; Alexander dual identity and both relabelings')
