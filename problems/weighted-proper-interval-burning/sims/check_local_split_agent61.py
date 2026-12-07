#!/usr/bin/env python3
"""Exact diagnostics for local split rounding and connected-path gadgets."""
from fractions import Fraction as Q
from itertools import product
import random


def demand(w):
    return min(max(sum(w[1:s+1]), sum(w[s:-1])) for s in range(len(w)))


def partition_demands(w, mask):
    cuts = [0] + [j for j in range(1, len(w)) if mask >> (j-1) & 1] + [len(w)]
    return [demand(w[l:r]) for l, r in zip(cuts, cuts[1:])]


def nn_perms(k):
    orders = [(0, 1, 2), (2, 0, 1), (1, 2, 0)]
    return [list(sum(d*3**(k-j-1) for j,d in enumerate(word)) for word in product(order, repeat=k))
            for order in orders]


def profiles(triples, x, r):
    return sum(z*((a>=r)+(b>=r)-(c>=r)) for (a,b,c),z in zip(triples,x))


def nullvec(A, n):
    A = [[Q(x) for x in row] for row in A]
    pivots = []
    for j in range(n):
        p = next((p for p in range(len(pivots),len(A)) if A[p][j]),None)
        if p is None: continue
        i = len(pivots); A[i],A[p] = A[p],A[i]
        v = A[i][j]; A[i] = [x/v for x in A[i]]
        for p in range(len(A)):
            if p != i and A[p][j]:
                v = A[p][j]; A[p] = [x-v*y for x,y in zip(A[p],A[i])]
        pivots.append(j)
    f = next(j for j in range(n) if j not in pivots)
    d = [Q(0)]*n; d[f] = Q(1)
    for i,j in enumerate(pivots): d[j] = -A[i][f]
    return d


def binary_round(triples, x):
    x = list(x); initial = x[:]; phases = 0
    while True:
        live = [i for i,z in enumerate(x) if 0<z<1]
        if len(live)<=1: break
        old = x[:]
        events = sorted([(r,i,sgn) for i in live for r,sgn in zip(triples[i],(1,1,-1))],reverse=True)
        groups = [events[j:j+6] for j in range(0,len(events),6)]
        rows = [{i:sum(s for _,j,s in group if j==i) for i in live} for group in groups]
        while len(live)>len(rows):
            d = nullvec([[row[i] for i in live] for row in rows],len(live))
            t = min((1-x[i])/v if v>0 else -x[i]/v for i,v in zip(live,d) if v)
            for i,v in zip(live,d): x[i] += t*v
            live = [i for i in live if 0<x[i]<1]
        assert len(live)<=(sum(0<z<1 for z in old)+1)//2
        for r in range(max(c for _,_,c in triples)+2):
            assert abs(profiles(triples,[a-b for a,b in zip(x,old)],r))<3
        phases += 1
    for i in live: x[i]=Q(0)
    for r in range(max(c for _,_,c in triples)+2):
        assert abs(profiles(triples,[a-b for a,b in zip(x,initial)],r))<3*phases+1
    return x,phases


def common_min_round(triples,x):
    y=[0]*len(x)
    classes=sorted({a for a,_,_ in triples})
    for a in classes:
        ids=[i for i,(v,_,_) in enumerate(triples) if v==a]
        for r in range(max(triples[i][2] for i in ids)+1):
            elig=[i for i in ids if triples[i][1]<r<=triples[i][2]]
            need=sum(x[i] for i in elig)//1
            while sum(y[i] for i in elig)<need:
                i=max((i for i in elig if not y[i]),key=lambda i:triples[i][2]);y[i]=1
        assert sum(y[i] for i in ids)<=sum(x[i] for i in ids)
    for r in range(max(c for _,_,c in triples)+2):
        assert profiles(triples,[a-b for a,b in zip(y,x)],r)<len(classes)
    return y


def instance(k):
    n=3**k; B=9*n+1; r0=2*n+1
    p1,p2,p3=nn_perms(k)
    pos=lambda p:{i:j+1 for j,i in enumerate(p)}
    A,C,D=map(pos,(p1,p2,list(reversed(p3))))
    triples=[(A[i],n+C[i],8*n+D[i]) for i in range(n)]
    event=[0]*(B+1)
    for t in triples:
        for d in t:event[d]+=1
    q=[0]*(B+1); total=0
    for r in range(B-1,-1,-1):
        total+=event[r];q[r]=(total+1)//2
    fillers=[r for r in range(B) for _ in range(1+q[r+1]-q[r])]
    N=6*n+sum(1 if d==0 else 3 for d in fillers)
    assert N==(57*n-1)//2
    H=N
    var=[(H,a,3*n,c-a-3*n,b,H) for a,b,c in triples]
    fixed=[(H,) if d==0 else (H,d,H) for d in fillers]
    assert len(fillers)==B-(3*n+1)//2
    assert all(max(w)<=N for w in var+fixed)
    assert sum(2 for _ in var)+sum(1+(d>=r0) for d in fillers)==2*B-r0-1
    F=[0]*(B+1)
    for d in fillers:F[d]+=1
    for r in range(B-1,-1,-1):F[r]+=F[r+1]
    for r in range(B+1):assert F[r]+q[r]==B-r
    return triples,var,fixed,fillers,B,r0,N


def test_instance(k,rng):
    triples,var,fixed,fillers,B,r0,N=instance(k); n=len(var); masks=0
    for (a,b,c),w in zip(triples,var):
        assert demand(w)==c and partition_demands(w,4)==[a,b]
        for mask in range(32):
            ds=partition_demands(w,mask);q=len(ds);h=sum(d>=r0 for d in ds)
            assert q+h>=2 and (q+h==2)==(mask in (0,4))
            if mask not in (0,4): assert q>=2
            masks+=1
    for d,w in zip(fillers,fixed):
        assert demand(w)==d
        for mask in range(1<<(len(w)-1)):
            ds=partition_demands(w,mask);q=len(ds);h=sum(v>=r0 for v in ds)
            assert q+h>=1+(d>=r0) and (q+h==1+(d>=r0))==(mask==0)
            masks+=1
    for w,z in zip(var+fixed,(var+fixed)[1:]):assert demand((w[-1],z[0]))==N
    perms=nn_perms(k)
    choices=product((0,1),repeat=n) if n<=9 else ([rng.randrange(2) for _ in range(n)] for _ in range(200))
    tested=0
    for x in choices:
        chi=[2*z-1 for z in x];s=sum(chi); mins=[]
        for p in perms:
            v=0;m=0
            for i in p:v+=chi[i];m=min(m,v)
            mins.append(m)
        assert sum(mins)<=(-k+s-2 if s<0 else -k+2*s-2)
        # Exact doubled discrepancy at all event prefixes; no float.
        z=[Q(t,2) for t in chi]
        for r in [0,r0,1,n+1,2*n+1,8*n+1,B]:
            delta=profiles(triples,z,r)
            if r==0:assert 2*delta==s
            if r==r0:assert 2*delta==-s
        tested+=1
    return masks,tested


def main():
    rng=random.Random(610147);masks=colors=phases=0
    for k in range(1,6):
        a,b=test_instance(k,rng);masks+=a;colors+=b
    for t in range(120):
        triples=[tuple(sorted(rng.randrange(24) for _ in range(3))) for _ in range(1+rng.randrange(25))]
        x=[Q(rng.randrange(1,19),19) for _ in triples]
        _,p=binary_round(triples,x);phases+=p
        common_min_round(triples,x)
    print(f'PASS {masks} literal gadget partitions, {colors} NN colorings, 120 exact binary/class roundings, {phases} pivot phases')


if __name__=='__main__':main()
