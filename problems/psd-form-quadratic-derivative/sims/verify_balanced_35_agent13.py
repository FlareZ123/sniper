"""Exact standard-library certificate for the 30-ray marked 3+5 orbit."""
from fractions import Fraction as F
from itertools import permutations, product
from math import prod

DATA = [
((-3,-2,2),(0,0,0,0,3),'1850096/22207780125'),
((-3,-1,1),(-3,0,0,3,3),'1206944/4441556025'),
((-3,-1,3),(-3,0,0,1,3),'236888/493506225'),
((-3,0,0),(-2,0,0,2,3),'473776/2467531125'),
((-3,0,3),(-3,-2,0,2,3),'7413632/66623340375'),
((-3,0,3),(-3,-1,0,1,3),'4380536/13324668075'),
((-2,0,2),(-3,0,0,0,3),'198512/1480518675'),
((-1,-1,1),(-1,0,0,1,1),'5043352/493506225'),
((-1,-1,1),(0,0,0,0,1),'457348424/2467531125'),
((-1,0,0),(-1,0,0,1,1),'901027456/2467531125'),
((-1,0,1),(-1,-1,0,1,1),'196266136/2467531125'),
((0,0,0),(-1,-1,0,1,1),'32839192/164502075'),
]

def comps(k,n):
    if n==1:
        yield (k,)
    else:
        for i in range(k+1):
            for b in comps(k-i,n-1): yield (i,)+b

def orbit(x,y):
    return [u+v for u,v in product(set(permutations(x)),set(permutations(y)))]

def moment(points,a):
    return F(sum(prod(x**k for x,k in zip(v,a)) for v in points),len(points))

def mixed(points,a):
    s=F(0)
    for i in range(8):
        for j in range(8):
            k=a[i]*(a[j]-(i==j))
            if not k: continue
            b=list(a); b[i]-=1; b[j]-=1
            c=[0]*8; c[i]+=1; c[j]+=1
            s+=k*moment(points,b)*moment(points,c)/30
    return s

def main():
    V=orbit((-1,-1,1),(-1,-1,1,1,1))
    assert len(V)==30
    O=[]
    for x,y,w in DATA:
        w=F(w); assert w>0 and sum(x+y)==0 and sum(t**3 for t in x+y)==0
        O.append((orbit(x,y),w))
    n=0
    for a in comps(6,8):
        if a[:3]!=tuple(sorted(a[:3])) or a[3:]!=tuple(sorted(a[3:])): continue
        assert mixed(V,a)-moment(V,a)/25==sum(w*moment(R,a) for R,w in O),a
        n+=1
    assert n==56,n
    print(f'PASS: {n} invariant moments, {len(O)} positive orbit weights, exact reserve cost 10')
if __name__=='__main__': main()
