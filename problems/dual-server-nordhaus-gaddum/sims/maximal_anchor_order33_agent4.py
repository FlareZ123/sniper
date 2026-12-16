#!/usr/bin/env python3
"""Maximal anchor-union closure of n=33, b=7.

Pure integer/Fraction enumeration. Run from sims/; imports the canonical
residual-witness recurrence, not a local reimplementation. See the proof
im-results/maximal-anchor-order33-agent4.md.
"""
from functools import lru_cache as cache
from fractions import Fraction as Q
from itertools import product, permutations
from math import comb
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_pair_lower, dense_anchor, greedy_anchor

MASKS = (1, 2, 3, 4, 5, 6)
X = tuple(tuple(j for j,a in enumerate(MASKS) if a>>i&1) for i in range(3))
Y = tuple(MASKS.index(7^(1<<i)) for i in range(3))
UN = tuple(tuple(j for j,a in enumerate(MASKS) if a&(7^(1<<i))) for i in range(3))
I = tuple(MASKS.index(1<<i) for i in range(3))
PS = tuple(tuple(MASKS.index(sum(((a>>j)&1)<<P[j] for j in range(3)))
                 for a in MASKS) for P in permutations(range(3)))
M,b,g,t,A,LG = 30,7,4,3,13,(3,1)

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def compositions(u,n):
    if n==1:
        yield (u,)
        return
    for i in range(u+1):
        for v in compositions(u-i,n-1):
            yield (i,)+v

@cache(None)
def profiles(u):
    out=[]
    for a in compositions(u,6):
        if any(sum(a[j] for j in X[i])<1 for i in range(3)):continue
        if any(sum(a[j] for j in X[i])+a[Y[i]]<4 for i in range(3)):continue
        if any(sum(a[j] for j in UN[i])<4 for i in range(3)):continue
        if any(a>tuple(a[p] for p in P) for P in PS):continue
        out.append(a)
    return tuple(out)

@cache(None)
def traces(a,d):
    xs=[sum(a[j] for j in X[i]) for i in range(3)]
    ys=[a[Y[i]] for i in range(3)]
    def valid(m):
        if any(sum(m[j] for j in X[i])<max(1,3-ys[i]) for i in range(3)):return False
        if any(m[Y[i]]<max(0,3-xs[i]) for i in range(3)):return False
        if any(m[Y[i]]==0 and sum(m[j] for j in UN[i])<d-a[I[i]]
               for i in range(3)):return False
        return True
    out=[]
    for m in product(*(range(v+1) for v in a)):
        if not valid(m):continue
        if any(m[j] and valid(m[:j]+(m[j]-1,)+m[j+1:]) for j in range(6)):continue
        out.append(m)
    return tuple(out)

@cache(None)
def missed(c,r,k):
    return Q(C(c-r,k),C(c,k))

def prob(a,R,m):
    z=Q(1)
    for c,r,k in zip(a,R,m):
        if r and k:z*=missed(c,r,k)
        if not z:return z
    return z

@cache(None)
def front(d,l,r,s,nd,e,cap_sum):
    f=E.failfront(M,b,g,(d,l),t,LG,t,t,r,s,A-nd-r-s,cap_sum,e,e)
    return U.lin2(f)

def strategies(a):
    # D entries: 0 white, 1 red, 2 blue. Color symmetry only.
    for D in product(range(3),repeat=3):
        if next((x for x in D if x),1)!=1:continue
        nd=sum(x!=0 for x in D)
        cross=tuple(any(D[i]==1 and k>>i&1 for i in range(3))
                    and any(D[i]==2 and k>>i&1 for i in range(3)) for k in MASKS)
        if sum(c for c,ok in zip(a,cross) if not ok)+nd>A:continue
        choices=[tuple((r,c-r) for r in range(c+1)) if not ok else
                 tuple((r,s) for r in range(c+1) for s in range(c-r+1))
                 for c,ok in zip(a,cross)]
        for rb in product(*choices):
            R,S=zip(*rb)
            r,s=sum(R),sum(S)
            if r+s+nd>A:continue
            if not (r+D.count(1) and s+D.count(2)):continue
            if not nd and r>s:continue
            if any(D[i]==0 and (not sum(R[j] for j in X[i])
                               or not sum(S[j] for j in X[i])) for i in range(3)):continue
            yield D,R,S

def solve(a,d,l):
    e=M-sum(a)
    ts=traces(a,d)
    if not ts:
        assert e>0
        return Q(0)  # No possible exterior vertex.
    for D,R,S in strategies(a):
        r,s=sum(R),sum(S)
        nd=sum(x!=0 for x in D)
        both=tuple(x+y for x,y in zip(R,S))
        cap_sum=e if all(not prob(a,both,m) for m in ts) else 2*e
        f=front(d,l,r,s,nd,e,cap_sum)
        if not f:continue
        if (Q(0),Q(0)) in f:return Q(0)
        p=tuple(prob(a,R,m) for m in ts)
        q=tuple(prob(a,S,m) for m in ts)
        for alpha,beta in f:
            z=e*max(alpha*x+beta*y for x,y in zip(p,q))
            if z<1:return z
    return None

def mono_path(d,l,u):
    y=M-u
    out=[y]
    for h in range(A-t-l):
        y=E.advance(M-l-h,y,b,l,h,(d,l),g,t,t,LG)
        out.append(y)
    assert y==0
    return out

def verify_new_rows():
    for d,l,u in ((4,2,9),(5,2,9),(6,2,9),(7,2,9),(9,3,8),(8,3,14)):
        print("MONO",d,l,u,mono_path(d,l,u),flush=True)
    # u=13, l=3, d=8, T subset W: missing incidence >=7.
    assert 6*17+7>4*27
    y=12
    path=[y]
    for h in range(1,7):
        y=E.advance(27-h,y,7,3,h,(8,3),4,3,3,LG)
        path.append(y)
    assert y==0
    print("SPLIT_ENDPOINT",path,E.cost(30,7,4,(8,3),3,LG,0,3,2,1,5,6),flush=True)
    assert E.cost(30,7,4,(8,3),3,LG,0,3,2,1,5,6)<=7
    # Zero pair-bin case: two-vertex monochromatic seed.
    y=28
    for V in range(28,20,-1):
        y-= (7*y+V-1)//V
    assert y==0
    assert 44*Q(C(6,4),C(13,4))<1
    assert 25*Q(1,10)<3
    total=0
    for d,l,us,expected in [(4,2,range(4,9),274),(9,3,range(4,8),127),
                            (8,3,range(4,13),1925)]:
        n=0
        for u in us:
            pp=[a for a in profiles(u) if (d,u)!=(8,12) or all(a[j] for j in Y)]
            zs=[]
            for a in pp:
                z=solve(a,d,l)
                assert z is not None and z<1,(d,l,u,a,z)
                zs.append(z)
            n+=len(pp)
            print("PROFILES",d,l,u,len(pp),"worst",max(zs,default=0),flush=True)
        assert n==expected,(d,l,n,expected)
        total+=n
    assert total==2326
    print("PASS maximal-union rows; exact profiles",total,flush=True)

def inherited_reduction():
    n,b,A=33,7,13
    s=global_pair_lower(n,b,A)
    assert s>=1
    rows=[]
    for t in range(1,b+1):
        if B.gb3(n,0,t,b,A) or B.gb3(n-t,t,b-t,b-t,A):continue
        if U.interleave(n,b,(max(s+1,t-1),max(s,t-2)),A,t) is not None:continue
        if E.global_spec(n,b,A,s,t) or E.residual_spec(n,b,A,s,t):continue
        assert t==3
        M=n-t;g=b-t;q=max(1,g-2);ss=max(s,t-2)
        d0=E.improved_degree(n,b,A,ss,t)
        assert d0>=3
        c=max(0,d0-t+1)
        for l in range(q,M-1):
            if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):break
            if g>=4 and (B.disjoint(M,t,l,A) or q>=3 and B.pair_repair2(M,t,0,q,l,A)):continue
            dd=max(l+1,d0-(t-1))
            if U.interleave(M,g,(dd,l),A-t,g) is not None or (g>=4 and U.monochrome(M,g,g,l,(dd,l),A-t)):continue
            for d in range(dd,M):
                if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
                if dense_anchor(M,t,g,c,ss,d,A) or greedy_anchor(M,t,g,c,ss,d,l,A):continue
                if E.spectrum(M,g,g,A-t,(d,l)) or E.ext_spectrum(M,b,t,A,(d,l),(d0,ss)) or E.small_union(M,b,t,A,(d,l),(d0,ss)):continue
                rows.append((d,l))
            E.clear()
    allowed={(4,2),(5,2),(6,2),(7,2),(8,3),(9,3)}
    assert set(rows)<=allowed,rows
    print("INHERITED residual rows",rows,flush=True)
    for b in (8,9,10):
        assert E.test(33,b,max(b-1,96//b)),b
        print("INHERITED PASS",33,b,flush=True)
        E.clear()

if __name__=="__main__":
    inherited_reduction()
    verify_new_rows()
    print("PASS n=33, b>=7; conditional uniform cutoff 33",flush=True)
