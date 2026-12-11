"""Exact cost-48/5 reserve and full invariant-face rank for marked 3+5."""
from fractions import Fraction as F
from itertools import permutations, product, combinations
from math import prod
from verify_balanced_35_agent13 import comps, orbit, moment, mixed

DATA = [
((-5,-5,5),(-1,-1,-1,4,4),'111104/92687641875'),
((-5,-4,4),(-1,-1,-1,4,4),'163621/593200908000'),
((-5,-1,5),(-5,-1,-1,4,4),'1056082/92687641875'),
((-5,0,0),(-1,-1,-1,4,4),'772717/82389015000'),
((-4,-4,4),(-4,1,1,1,5),'242873/384482070000'),
((-4,-3,3),(-4,1,1,1,5),'1370881/86508465750'),
((-4,-1,4),(-5,-1,-1,4,4),'40083559/2966004540000'),
((-4,0,0),(-4,1,1,1,5),'102431/30895880625'),
((-2,-1,2),(-2,0,0,1,2),'8756/15257225'),
((-1,-1,1),(0,0,0,0,1),'2762497/15257225'),
((-1,0,0),(-1,0,0,1,1),'63864939/122057800'),
((-1,0,1),(-1,-1,0,1,1),'2357753/30514450'),
((-1,0,1),(-1,0,0,0,1),'5997818/15257225'),
((0,0,0),(-1,-1,0,1,1),'47909907/244115600'),
]

def e(z,k): return sum(prod(v) for v in combinations(z,k))
def basis(x,y):
    s=sum(x); a=e(x,2); b=e(y,2); c=e(y,4); d=e(y,5)
    return [a**3,a*a*s*s,a*a*b,a*s**4,a*s*s*b,a*b*b,a*c,s**6,s**4*b,s*s*b*b,b**3,s*s*c,b*c,s*d]

def rank_mod(rows,p):
    a=[[x%p for x in r] for r in rows]; n=len(a);m=len(a[0]);k=0
    for j in range(m):
        i=next((i for i in range(k,n) if a[i][j]),None)
        if i is None:continue
        a[i],a[k]=a[k],a[i]
        v=pow(a[k][j],-1,p);a[k]=[x*v%p for x in a[k]]
        for i in range(k+1,n):
            v=a[i][j];a[i]=[(x-v*y)%p for x,y in zip(a[i],a[k])]
        k+=1
        if k==n:break
    return k

def main():
    V=orbit((-1,-1,1),(-1,-1,1,1,1))
    assert len(V)==30
    O=[]; cols=[]
    for x,y,w in DATA:
        w=F(w);assert w>0 and sum(x+y)==0 and sum(t**3 for t in x+y)==0
        assert any(a+b==0 for a,b in combinations(x,2))
        O.append((orbit(x,y),w));cols.append(basis(x,y))
    n=0
    for a in comps(6,8):
        if a[:3]!=tuple(sorted(a[:3])) or a[3:]!=tuple(sorted(a[3:])): continue
        assert mixed(V,a)-F(2,45)*moment(V,a)==sum(w*moment(R,a) for R,w in O),a
        n+=1
    assert n==56 and len(O)==14
    r=rank_mod(cols,1009);assert r==14,r
    assert 16/(1+15*F(2,45))==F(48,5)
    print(f'PASS {n} invariant moments, {len(O)} positive orbit weights, full invariant rank {r} mod 1009, cost 48/5')
if __name__=='__main__':main()
