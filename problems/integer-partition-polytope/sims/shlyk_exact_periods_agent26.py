#!/usr/bin/env python3
"""Independent exact group-hull census and periodicity diagnostic (a<=15)."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd,lcm
from functools import lru_cache
import argparse
from shlyk_high_boundary_agent26 import ordinary_candidates,exact_vertex,exact_support,predecessors,correction


def mod_distinct(z,b):
    R={0}
    for w,q in z:
        base=set(R)
        for p in range(1,q+1):
            shifted={(r+p*w)%b for r in base}
            if shifted & R: return False
            R.update(shifted)
    return True


def group_candidates(a,b):
    weights=[w for w in range(1,a+1) if w!=b]
    def walk(k,R,z):
        if k==len(weights):
            yield tuple(z); return
        w=weights[k]
        yield from walk(k+1,R,z)
        U=set(R)
        for q in range(1,b):
            V={(r+q*w)%b for r in R}
            if U & V: break
            U.update(V)
            z.append((w,q));yield from walk(k+1,U,z);z.pop()
    yield from walk(0,{0},[])


def clip(poly,A,B,C):
    out=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        u=A*p[0]+B*p[1]+C
        v=A*q[0]+B*q[1]+C
        if u>=0:out.append(p)
        if (u>0 and v<0) or (u<0 and v>0):
            t=u/(u-v)
            out.append((p[0]+t*(q[0]-p[0]),p[1]+t*(q[1]-p[1])))
    return out


def area2(poly):
    return abs(sum(p[0]*q[1]-p[1]*q[0] for p,q in zip(poly,poly[1:]+poly[:1])))


@lru_cache(maxsize=None)
def group_vertex(z,b):
    if not z:return True
    if not mod_distinct(z,b):return False
    d=len(z);assert d<=3,(z,b)
    w=tuple(i for i,_ in z);x=tuple(q for _,q in z)
    r=sum(i*q for i,q in z)%b
    bounds=[range(b//gcd(i,b)) for i in w]
    # The group polyhedron is conv of this finite box fiber + positive orthant.
    # Exposing cost normalized to sum=1. Strict feasibility iff its closed
    # feasible set has positive relative volume in the cost simplex.
    if d==1:return True
    if d==2:lo,hi=F(0),F(1)
    else:poly=[(F(0),F(0)),(F(1),F(0)),(F(0),F(1))]
    for y in product(*bounds):
        if y==x or sum(i*q for i,q in zip(w,y))%b!=r:continue
        delta=[q-p for p,q in zip(x,y)]
        C=delta[-1]
        A=delta[0]-C
        if d==2:
            if A==0:
                if C<0:return False
            elif A>0:lo=max(lo,F(-C,A))
            else:hi=min(hi,F(-C,A))
            if hi<=lo:return False
        else:
            poly=clip(poly,A,delta[1]-C,C)
            if len(poly)<3 or area2(poly)==0:return False
    return True


def group_support(z,b):
    return group_vertex(z,b) and not any(group_vertex(tuple(sorted(y.items())),b) for y in predecessors(dict(z)))


def period(values):
    L=len(values)
    for d in range(1,L+1):
        if L%d==0 and all(values[i]==values[i%d] for i in range(L)):
            return d
    raise AssertionError


def replay(A):
    G=[];H=[];tested=0;overlaps=0;checks=0
    for a in range(1,A+1):
        by_b=[]
        for b in range(1,a+1):
            hist=[0]*b
            for z in group_candidates(a,b):
                if b<a and not any(w==a for w,q in z):continue
                tested+=1
                if group_vertex(z,b):hist[sum(w*q for w,q in z)%b]+=1
            by_b.append(hist)
        hs=[0]*a
        for z in group_candidates(a-1,a):
            if group_support(z,a):hs[sum(w*q for w,q in z)%a]+=1
        G.append(by_b);H.append(hs)
        L=lcm(*range(1,a+1))
        vg=[sum(hist[n%b] for b,hist in enumerate(by_b,1)) for n in range(L)]
        sg=[hs[n%a] for n in range(L)]
        if a>=3:
            assert min(vg)==1 and [i for i,v in enumerate(vg) if v==1]==[0]
            assert period(vg)==L and period([v-s for v,s in zip(vg,sg)])==L
        else: assert vg==[1]*L
        if a>=4:
            assert hs[0]==1 and min(hs[1:])>1 and period(hs)==a
        elif a==3:assert hs==[1,2,1]
        else:assert hs==[1]*a
        vtot=[sum(sum(hist[n%b] for b,hist in enumerate(g,1)) for g in G) for n in range(L)]
        stot=[sum(h[n%len(h)] for h in H) for n in range(L)]
        assert min(vtot)==a and min(stot)==a
        assert period(vtot)==(L if a>=3 else 1)
        assert period(stot)==(lcm(*range(3,a+1)) if a>=3 else 1)
        if a>=3:assert [i for i,v in enumerate(vtot) if v==a]==[0]
        if a>=6:assert [i for i,v in enumerate(stot) if v==a]==[0]
        if a in (3,4,5):
            assert all((v==a)==(all(n%j==0 for j in range(4,a+1)) and n%3!=1) for n,v in enumerate(stot))
        if a>=3:
            n0=2*a*a-4*a+1;hi=a*(a+(a-1)//2);lo=min(n0,hi)
            duplicate=Counter()
            for n,x in ordinary_candidates(a,lo):
                assert len(x)<=2
                if not exact_vertex(x):continue
                labels=sum(group_vertex(tuple(sorted((w,q) for w,q in x.items() if w!=b)),b) for b in x)
                assert labels>=1,(a,n,x)
                duplicate[n]+=labels-1;overlaps+=1
            assert duplicate[n0]==1
            for n in range(hi,n0+2):
                assert duplicate[n]==correction(a,n),(a,n,duplicate[n],correction(a,n))
                checks+=1
        print(f'a={a}: G period={period(vg)}, H period={period(hs)}, all-support period={period(stot)}, group cache={group_vertex.cache_info().currsize}',flush=True)
    print(f'PASS: {tested} group-tail candidates; {overlaps} capped ordinary vertices, {checks} overlap checks; exact periods/minima through a={A}')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-a',type=int,default=12)
    replay(ap.parse_args().max_a)
