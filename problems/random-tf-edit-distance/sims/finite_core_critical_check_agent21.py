"""Independent exact checks for Agent 21's uniform vanishing-mean law."""
from fractions import Fraction
from itertools import permutations, product
from math import factorial, comb

def book(r):
    return r+2, {tuple(sorted(e)) for e in [(0,1)]+[(j,v) for j in (0,1) for v in range(2,r+2)]}

def witness(r,s,h):
    edges={(0,2),(0,3),(1,2),(1,3)}
    if h: edges.add((2,3))
    for v in range(4,4+r+s):
        edges.add((1,v)); edges.add((2 if v<4+r else 3,v))
    return r+s+4,edges

def aut(v,edges):
    groups={}
    for u in range(v): groups.setdefault(sum(u in e for e in edges),[]).append(u)
    groups=list(groups.values())
    count=0
    for pp in product(*(permutations(g) for g in groups)):
        f=dict(zip(sum(groups,[]),sum(map(list,pp),[])))
        count += {tuple(sorted((f[u],f[w]))) for u,w in edges}==edges
    return count

def density(v,edges):
    best=Fraction(0); equal=[]
    for mask in range(1,1<<v):
        vv=mask.bit_count(); ee=sum((mask>>u&1) and (mask>>w&1) for u,w in edges)
        q=Fraction(ee,vv)
        if q>best: best=q; equal=[mask]
        elif q==best: equal.append(mask)
    return best,equal

for k, types, d, expected in [
    (2,[(0,0,1)],Fraction(5,4),[4,4]),
    (3,[(1,0,1)],Fraction(7,5),[12,2]),
    (4,[(1,3,0),(2,2,0),(2,0,1),(1,1,1)],Fraction(3,2),[48,6,8,2,6])
]:
    cases=[(f'B{k}',book(k))]+[(f'W{r,s,h}',witness(r,s,h)) for r,s,h in types]
    for (name,(v,e)),order in zip(cases,expected):
        assert density(v,e)==(d,[(1<<v)-1])
        assert aut(v,e)==order
        print(name,v,len(e),order)
for k in range(5,15):
    r0=Fraction(3*k+4,4); d=Fraction(2*k+4,k+4)
    for r in range(1,k//2+1):
        s=k-r; v,e=witness(r,s,0); best,eq=density(v,e)
        assert (best==d)==(s<=r0)
        if s<r0: assert eq==[(1<<v)-1]
        if s==r0: assert len(eq)==2
    print('k',k,'all private splits checked')
for k in range(5,1000):
    R=(3*k+3)//4
    reg_num=sum(comb(k,r) for r in range(max(0,k-R),min(R,k)+1))
    strict=sum(Fraction(1,factorial(r)*factorial(k-r)*(1+(2*r==k)))
               for r in range(1,k//2+1) if 4*(k-r)<3*k+4)
    assert strict==Fraction(reg_num,2*factorial(k))
print('critical allocation coefficients verified for k=5..999')
