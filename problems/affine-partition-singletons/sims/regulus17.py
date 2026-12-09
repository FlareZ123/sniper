#!/usr/bin/env python3
"""Literal F17 classical chart and retained-core checks; no external libraries."""
from itertools import product
from collections import Counter
P=17; D=3

def pid(v):
    x,y,z=v
    return (x*P+y)*P+z

def make_line(a,b):
    return frozenset(pid(tuple((x+t*y)%P for x,y in zip(a,b))) for t in range(P))

def all_lines():
    for i in range(3):
        for tail in product(range(P), repeat=2-i):
            v=(0,)*i+(1,)+tail
            for u in product(range(P),repeat=2):
                a=u[:i]+(0,)+u[i:]
                yield v,make_line(a,v)

def construct():
    # Affine chart x0+y0=1 in K^2, K=F17(beta), beta^2=3.
    # Coordinates are (x0,x1,y1).
    C=[]
    for a,b in product(range(1,P),repeat=2):
        k=pow(D*b%P,-1,P)
        C.append(make_line((0,k,a*k%P),(1,-(1+a)*k%P,(b-a*(1+a)*k)%P)))
    B=[make_line((0,0,t),(1,t,-t%P)) for t in range(1,P)]
    return C+B+[make_line((1,0,0),(0,0,1)),make_line((0,0,0),(0,1,0))],C

def quadrics(x):
    a,r=divmod(x,P*P); b,c=divmod(r,P)
    return (a*c-b*(1-a))%P==0, (a*(1-a)-D*b*c)%P==0

def main():
    S,C=construct(); assert len(S)==274 and len(C)==256
    own=[-1]*(P**3)
    for i,L in enumerate(S):
        assert len(L)==P
        for x in L:
            assert own[x]==-1
            own[x]=i
    T={x for x in range(P**3) if own[x]>=256 or own[x]<0}
    H={x for x in range(P**3) if own[x]<0}
    assert len(T)==561 and len(H)==255
    assert T=={x for x in range(P**3) if any(quadrics(x))}
    assert H=={pid((a,b,c)) for a,b,c in product(range(P),repeat=3)
               if a not in (0,1) and ((b==c==0) or (D*b*c-a*(1-a))%P==0)}
    selected=set(S); dirs=set(); nr=0; residual=0; dist=Counter()
    for v,L in all_lines():
        nr+=1
        assert not L<=H
        if L in selected: dirs.add(v)
        if L<=T:
            residual+=1
            assert all(quadrics(x)[0] for x in L) or all(quadrics(x)[1] for x in L)
        elif L not in selected:
            k=sum(x in T for x in L)
            assert k<=4
            ids={own[x] for x in L if 0<=own[x]<256}
            assert len(ids)==P-k
            dist[k]+=1
    assert nr==88723 and residual==68 and len(dirs)==274
    assert max(dist)==4 and min(dist)==0
    print('PASS 274 lines, 255 holes, 274 distinct directions, all 88723 lines; 68 residual lines; external T intersections:',sorted(dist.items()))
if __name__=='__main__': main()
