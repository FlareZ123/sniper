#!/usr/bin/env python3
"""Agent 18 order-32 exact anchor-graph-aware profile certificate.
Run in sims/ with canonical inherited modules. No optimizer or random sampling.
"""
from functools import lru_cache as cache
from fractions import Fraction as Q
from itertools import product, permutations
from math import comb
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_pair_lower, dense_anchor, greedy_anchor

MASKS=tuple(range(1,7))
X=tuple(tuple(j for j,a in enumerate(MASKS) if a>>i&1) for i in range(3))
Y=tuple(MASKS.index(7^(1<<i)) for i in range(3))
UN=tuple(tuple(j for j,a in enumerate(MASKS) if a&(7^(1<<i))) for i in range(3))
I=tuple(MASKS.index(1<<i) for i in range(3))
PS=tuple(tuple(MASKS.index(sum(((a>>j)&1)<<P[j] for j in range(3))) for a in MASKS) for P in permutations(range(3)))
EDGES=((0,1),(0,2),(1,2))
ADJ=tuple(tuple(sum(1<<j for j in range(3) if j!=i and e>>EDGES.index(tuple(sorted((i,j))))&1) for i in range(3)) for e in range(8))
PAIRS=tuple((p,q) for p in range(1,7) for q in range(p+1,7) if not(p&q))
M,b,g,t,A,LG=29,7,4,3,13,(3,1)
def C(n,k):return comb(n,k) if 0<=k<=n else 0
@cache(None)
def comps(u,n):
    if n==1:return ((u,),)
    return tuple((i,)+v for i in range(u+1) for v in comps(u-i,n-1))
def profiles(u):
    for a in comps(u,6):
        if any(sum(a[j] for j in X[i])<1 for i in range(3)):continue
        if any(sum(a[j] for j in X[i])+a[Y[i]]<4 for i in range(3)):continue
        if any(sum(a[j] for j in UN[i])<4 for i in range(3)):continue
        if any(a>tuple(a[p] for p in P) for P in PS):continue
        yield a
def valid_graphs(a):
    xs=[sum(a[j] for j in X[i]) for i in range(3)]
    for D in ADJ:
        if any(xs[i]+D[i].bit_count()<3 for i in range(3)):continue
        if any(a[Y[i]]+int((D[i]&(7^(1<<i)))==(7^(1<<i)))<1 for i in range(3)):continue
        valid=True
        for p,q in PAIRS:
            w=sum(c for c,k in zip(a,MASKS) if (k&p)==p or (k&q)==q)
            z=sum(1 for i in range(3) if not((p|q)>>i&1) and ((D[i]&p)==p or (D[i]&q)==q))
            if w+z+(p|q).bit_count()<b:valid=False;break
        if valid:yield D
@cache(None)
def traces(a,d,D):
    checks=[]
    for p,q in PAIRS:
        for p,q in ((p,q),(q,p)):
            wc=sum(c for c,k in zip(a,MASKS) if k&q==q)
            z=sum(1 for i in range(3) if not((p|q)>>i&1) and (D[i]&q)==q)
            need=b-(p|q).bit_count()-1-wc-z
            if need>0:checks.append((tuple(j for j,k in enumerate(MASKS) if k&p==p and k&q!=q),need))
    degs=[]
    for q in range(1,8):
        js=tuple(j for j,k in enumerate(MASKS) if k&q==q)
        wc=sum(a[j] for j in js)
        z=sum(1 for i in range(3) if not(q>>i&1) and (D[i]&q)==q)
        degs.append((js,b-1-q.bit_count()-wc-z))
    def valid(m):
        if any(sum(m[j] for j in X[i])<1 for i in range(3)):return False
        if any(sum(m[j] for j in js)<need for js,need in checks):return False
        dv=max(d,max(z+sum(m[j] for j in js) for js,z in degs))
        if any(m[Y[i]]==0 and sum(m[j] for j in UN[i])<dv-a[I[i]] for i in range(3)):return False
        return True
    out=[]
    for m in sorted(product(*(range(v+1) for v in a)),key=sum):
        if not valid(m):continue
        if any(all(x<=y for x,y in zip(o,m)) for o in out):continue
        out.append(m)
    return tuple(out)
@cache(None)
def missed(c,r,k):return Q(C(c-r,k),C(c,k))
@cache(None)
def prob(a,R,m):
    z=Q(1)
    for c,r,k in zip(a,R,m):
        if r and k:z*=missed(c,r,k)
        if not z:return z
    return z
def strategies(a,D):
    for Dc in product(range(3),repeat=3):
        if next((x for x in Dc if x),1)!=1:continue
        nd=sum(x!=0 for x in Dc)
        Rmask=sum(1<<i for i in range(3) if Dc[i]==1)
        Bmask=sum(1<<i for i in range(3) if Dc[i]==2)
        cross=tuple(bool(k&Rmask) and bool(k&Bmask) for k in MASKS)
        if sum(c for c,ok in zip(a,cross) if not ok)+nd>A:continue
        choices=[tuple((r,c-r) for r in range(c+1)) if not ok else tuple((r,s) for r in range(c+1) for s in range(c-r+1)) for c,ok in zip(a,cross)]
        for rb in product(*choices):
            R,S=zip(*rb);r,s=sum(R),sum(S)
            if r+s+nd>A or not(r or Rmask) or not(s or Bmask):continue
            if not nd and r>s:continue
            if any(Dc[i]==0 and ((not D[i]&Rmask and not sum(R[j] for j in X[i])) or (not D[i]&Bmask and not sum(S[j] for j in X[i]))) for i in range(3)):continue
            yield Dc,R,S
def solve(a,D):
    e=M-sum(a);ts=traces(a,4,D)
    if not ts:
        assert e>0
        return Q(0)
    for Dc,R,S in strategies(a,D):
        r,s=sum(R),sum(S);nd=sum(x!=0 for x in Dc)
        both=tuple(x+y for x,y in zip(R,S))
        pr=tuple(prob(a,R,m) for m in ts);pb=tuple(prob(a,S,m) for m in ts)
        capx=e if any(pr) else 0;capy=e if any(pb) else 0
        cap_sum=e if all(not prob(a,both,m) for m in ts) else 2*e
        f=E.failfront(M,b,g,(4,2),t,LG,t,t,r,s,A-nd-r-s,cap_sum,capx,capy)
        for al,be in U.lin2(f):
            z=e*max(al*x+be*y for x,y in zip(pr,pb))
            if z<1:return z
    return None
def inherited_reduction():
    n=32;s=global_pair_lower(n,b,A);assert s>=1
    rows=[]
    for tt in range(1,b+1):
        if B.gb3(n,0,tt,b,A) or B.gb3(n-tt,tt,b-tt,b-tt,A):continue
        if U.interleave(n,b,(max(s+1,tt-1),max(s,tt-2)),A,tt) is not None:continue
        if E.global_spec(n,b,A,s,tt) or E.residual_spec(n,b,A,s,tt):continue
        assert tt==3
        ss=max(s,tt-2);d0=E.improved_degree(n,b,A,ss,tt);assert d0>=3
        c=max(0,d0-tt+1)
        for l in range(2,M-1):
            if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):break
            if B.disjoint(M,t,l,A):continue
            dd=max(l+1,d0-(t-1))
            if U.interleave(M,g,(dd,l),A-t,g) is not None or U.monochrome(M,g,g,l,(dd,l),A-t):continue
            for d in range(dd,M):
                if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
                if dense_anchor(M,t,g,c,ss,d,A) or greedy_anchor(M,t,g,c,ss,d,l,A):continue
                if E.spectrum(M,g,g,A-t,(d,l)) or E.ext_spectrum(M,b,t,A,(d,l),(d0,ss)) or E.small_union(M,b,t,A,(d,l),(d0,ss)):continue
                rows.append((d,l))
            E.clear()
    assert set(rows)<={(4,2),(5,2),(6,2)},rows
    print("INHERITED residual rows",rows,flush=True)
    for bb in (8,9,10):
        assert E.test(n,bb,max(bb-1,93//bb)),bb
        E.clear()
    print("INHERITED b=8,9,10 PASS",flush=True)
def new_certificate():
    y=21;path=[y]
    for h in range(8):
        y=E.advance(27-h,y,7,2,h,(4,2),4,3,3,LG);path.append(y)
    assert y==0,path
    print("MONO u>=8",path,flush=True)
    for u,count in ((4,7),(5,37),(6,123),(7,268)):
        zs=[]
        for a in profiles(u):
            for D in valid_graphs(a):
                z=solve(a,D);assert z is not None and z<1,(u,a,D,z)
                zs.append(z)
        assert len(zs)==count,(u,len(zs))
        print("PROFILE",u,len(zs),"worst",max(zs),flush=True)
    print("PASS n=32 b>=7; conditional uniform cutoff 32",flush=True)
if __name__=="__main__":
    inherited_reduction()
    new_certificate()
