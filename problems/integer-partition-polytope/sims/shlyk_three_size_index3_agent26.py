#!/usr/bin/env python3
"""Exact three-support C3 classification and extremal-total diagnostic."""
from functools import lru_cache
from itertools import combinations
from math import gcd
import argparse
from shlyk_high_boundary_agent26 import exact_vertex

@lru_cache(None)
def fundamental(a,b,c):
    for m in range(1,min(b//gcd(a,b),c//gcd(a,c))+1):
        target=m*a
        solutions=[]
        for p in range(target//b+1):
            q,r=divmod(target-b*p,c)
            if not r:solutions.append((p,q))
        if solutions:return m,tuple(solutions)
    raise AssertionError('pure two-size multiple must exist')


def box(w):
    g=gcd(*w);a,b,c=(v//g for v in w)
    p,A=fundamental(a,b,c);q,B=fundamental(b,a,c);r,C=fundamental(c,a,b)
    if any(len(z)!=1 or min(z[0])==0 for z in (A,B,C)):return None
    ab,ac=A[0];ba,bc=B[0];ca,cb=C[0]
    if (ba+ca,ab+cb,ac+bc)!=(p,q,r):return None
    if (q*r-bc*cb,p*r-ac*ca,p*q-ab*ba)!=(a,b,c):return None
    return ((max(ba,ca),max(ab,cb),max(ac,bc)),(p-1,q-1,r-1))


def capped_collision_free(w,cap):
    def walk(i,R,x):
        if i==len(w):yield tuple(x);return
        U=R
        for q in range(1,cap+1):
            V=R<<(q*w[i])
            if U&V:break
            U|=V
            yield from walk(i+1,U,x+[q])
    yield from walk(0,1,[])


def inside(x,B):
    return B is not None and all(l<=v<=h for v,l,h in zip(x,*B))


def predicted(a):
    if a in (1,2,3,4,6):return 0
    if a%2:return a*(a-2)
    if a%6==2:return a*(2*a-1)//3
    if a%6==4:return (2*a*a-2*a-3)//3
    if a%12==6:return a*a//2+a-1
    if a%24==12:return a*a//2+a//2-1
    if a==24:return 312
    if a%24==0:return a*a//2+3*a//4-3
    raise AssertionError(a)


def replay(exact_max,extremal_max):
    tested=positive=boxes=0
    for a in range(3,extremal_max+1):
        best=0;ext=[]
        for i,j in combinations(range(1,a),2):
            w=(i,j,a);B=box(w)
            if B:
                boxes+=1
                n=sum(v*c for v,c in zip(w,B[1]))
                assert n<=a*(a-2),(w,B,n)
                if n>best:best=n;ext=[(w,B[1])]
                elif n==best:ext.append((w,B[1]))
            if a<=exact_max:
                for x in capped_collision_free(w,a-1):
                    truth=not exact_vertex(dict(zip(w,x)))
                    assert truth==inside(x,B),(w,x,B,truth)
                    tested+=1;positive+=truth
                if B:
                    from itertools import product
                    for x in product(*(range(l,h+1) for l,h in zip(*B))):
                        assert x in set(capped_collision_free(w,max(x))), (w,x)
        formula=predicted(a)
        if formula is not None:
            assert best==formula,(a,best,formula)
            if a%2 and a>=5:assert ext==[((a-2,a-1,a),((a-1)//2,1,(a-3)//2))],(a,ext)
        print(f'a={a}: max={best}; extremizers={ext[:2]}',flush=True)
    print(f'PASS: {tested} independent integer hull comparisons; {positive} C3; {boxes} nonempty boxes through a={extremal_max}')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--exact-max',type=int,default=18);ap.add_argument('--extremal-max',type=int,default=132)
    args=ap.parse_args();replay(args.exact_max,args.extremal_max)
