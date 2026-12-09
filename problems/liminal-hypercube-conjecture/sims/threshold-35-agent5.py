#!/usr/bin/env python3
"""Exact finite extension of the Agent 5 early-game tree to n=35..67.
Run with Python 3.10+ without -O. No third-party dependencies.
The unbounded range n>=68 is covered by effective-threshold-agent5.md.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
from math import comb
from pathlib import Path
import runpy

base=runpy.run_path(str(Path(__file__).with_name("review-agent5-threshold.py")))
pop,layer,witness_data,goodcore,safepat,solve_exact,verify=(
    base[k] for k in ("pop","layer","witness_data","goodcore","safepat","solve_exact","verify"))

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def Bn(n):return 1+n+comb(n,2)

@lru_cache(None)
def dims(n,c):
    B=Bn(n);N=n-c
    vals=[]
    for r in range(6,N+1):
        for s in range(3,r+1):
            M=N-(s-3)-r
            if M<0:continue
            if C(r,s)<B+M:continue
            if any(C(N-(j-3),j)<B for j in range(3,s)):continue
            T=N-r+5
            if T>=n-4:continue
            vals.append((r,s,M,T))
        if vals:break
    return tuple(vals)

@lru_cache(None)
def options(m,S,c,max_a):
    Cc=(1<<c)-1;D,balls=witness_data(c)
    W0=sum(1<<i for i,d in enumerate(D) if all(pop(a)-j<2-pop(d)+2*pop(a&d) for j,a in enumerate(S,2)))
    def robust(w):
        p=pop(w)
        return p>=3 and all(pop(w&b)<=p-2 for b in balls)
    Ps=[(p,W0&safepat(D,p,0)) for p in layer(c,2) if goodcore(p,0,S)]
    pats=[(e,l,W0&safepat(D,Cc^l,e)) for e in range(3)
          for ell in range(0 if e else 1,min(c,max_a-e)+1) for l in layer(c,ell) if goodcore(Cc^l,e,S)]
    result=[]
    for p,w in Ps:
        if not robust(w):continue
        valid=[(e,l,ww&w) for e,l,ww in pats if (e or p&l) and robust(ww&w)]
        if valid:result.append((p,tuple(valid)))
    return tuple(result)

@lru_cache(None)
def latecapacity(n,c,r,a):
    N=n-c;qmin=4-a;qmax=c+r-6-a
    if not qmin<=qmax<=N:return None
    caps=[C(N,q)-C(qmax+1,q+1)+1 for q in range(qmin,qmax+1)]
    if any(v<Bn(n) for v in caps[1:]):return None
    return max(0,caps[0])

def simple(n,m,S):
    B=Bn(n)
    for c in range(m,m+3):
        if not dims(n,c):continue
        r,s,M,T=dims(n,c)[0]
        D,balls=witness_data(c)
        @lru_cache(None)
        def robust(w):
            p=pop(w)
            return p>=3 and all(pop(w&b)<=p-2 for b in balls)
        for p,valid in options(m,S,c,2):
            for e,l,w in valid:
                a=e+pop(l)
                cap=latecapacity(n,c,r,a)
                if cap is None:continue
                if cap>=B:return (c,r,s,p,(e,l),(),w)
                supp=[(ee,ll,ww,C(n-c,4-ee-pop(ll))) for ee,ll,ww in valid
                      if ee>e or (ee==e and ll&~l)]
                supp.sort(key=lambda t:(-t[3],-pop(t[2]),t[0],t[1]))
                def search(i,w,rem):
                    if rem<=0:return (),w
                    if sum(x[3] for x in supp[i:])<rem:return None
                    for j in range(i,len(supp)):
                        ee,ll,ww,cc=supp[j]
                        nw=w&ww
                        if not robust(nw):continue
                        if cc>=rem:return ((ee,ll),),nw
                        x=search(j+1,nw,rem-cc)
                        if x:return ((ee,ll),)+x[0],x[1]
                    return None
                x=search(0,w,B-cap)
                if x:
                    extras,w=x
                    return (c,r,s,p,(e,l),extras,w)
    return None

@lru_cache(None)
def prep_cap(n,c,r,a):
    N=n-c;qmax=c+r-6-a;B=Bn(n)
    return 3<=qmax<=N and all(C(N,q)-C(qmax+1,q+1)+1>=B for q in range(3,qmax+1))

def preparatory(n,m,S):
    B=Bn(n)
    for c in range(m,m+3):
        if not dims(n,c):continue
        r,s,M,T=dims(n,c)[0];N=n-c
        D,balls=witness_data(c)
        @lru_cache(None)
        def robust(w):
            p=pop(w)
            return p>=3 and all(pop(w&b)<=p-2 for b in balls)
        for p,valid in options(m,S,c,5):
            finals=[(e,l,w) for e,l,w in valid if e+pop(l)==2]
            for ep,lp,wp in valid:
                a=ep+pop(lp)
                if not 3<=a<=5 or not prep_cap(n,c,r,a):continue
                need=max((B+C(a+1,q+1)-1+C(N,q)-1)//C(N,q) for q in range(2,a+1))
                vs=[(e,l,w&wp) for e,l,w in finals if 2*pop(l&~lp)>ep-e and robust(w&wp)]
                for ids in combinations(range(len(vs)),need):
                    w=wp
                    for i in ids:w&=vs[i][2]
                    if robust(w):
                        return (c,r,s,p,(ep,lp),tuple(vs[i][:2] for i in ids),w)
    return None

def verify_plan(n,m,S,plan,prep):
    """Literal distances and independent per-round integer sums, not the
    search's safety, robust-ball, or hockey-stick capacity routines."""
    B=Bn(n)
    c,r,s,p,(ep,lp),extras,w=plan
    patterns=((ep,lp),)+extras
    assert m<=c<=m+2 and c<=11
    N=n-c;M=N-(s-3)-r;T=N-r+5
    assert M>=0 and 3<=s<=r
    assert C(r,s)>=B+M
    assert all(C(N-j+3,j)>=B for j in range(3,s))
    D,_=witness_data(c)
    W=tuple(d for i,d in enumerate(D) if w>>i&1)
    assert len(W)>=3
    assert all(sum(pop(a^d)>1 for d in W)>=2 for a in range(1<<(c+1)) if pop(a)<=3)
    U=(1<<n)-1;Cc=(1<<c)-1
    assert all(pop((U^d)^a)>n-2-j for d in W for j,a in enumerate(S,2))
    def check(p,e,t):
        z=t+e-pop(p)
        assert 0<=z<=N
        A=p|(((1<<z)-1)<<c)
        assert all(pop(A^a)>t-j for j,a in enumerate(S,2))
        assert all(pop(A^(U^d))>n-2-t for d in W)
    assert pop(p)==2 and p<Cc
    check(p,0,5)
    assert len(patterns)==len(set(patterns))
    for e,l in patterns:
        assert 0<=e<=2 and 0<=l<=Cc and (e or p&l)
    a=ep+pop(lp)
    if prep:
        assert 3<=a<=5 and extras
        first=n-a-2
        assert first>T+1
        for t in range(T+1,first):
            q=n-t-a
            assert 3<=q<=N
            assert C(N,q)-sum(C(n-j-a,q) for j in range(T+1,t))>=B
            check(Cc^lp,ep,t)
        for e,l in extras:
            assert e+pop(l)==2 and 2*pop(l&~lp)>ep-e
        for e,l in extras:
            for ee,ll in extras:
                if (e,l)!=(ee,ll):
                    assert 2*pop(l&~ll)>ee-e
        for t in range(first,n-3):
            q=n-t-2
            assert 2<=q<=N
            assert len(extras)*C(N,q)-sum(C(n-j-2,q) for j in range(first,t))>=B
            for e,l in extras:check(Cc^l,e,t)
    else:
        assert 1<=a<=2
        for ee,ll in extras:
            assert 1<=ee+pop(ll)<=2 and 2*pop(ll&~lp)>ep-ee
            # This also ensures newness from previous primary families:
            assert ee>=ep and (ee>ep or ll!=lp)
            check(Cc^ll,ee,n-4)
        for t in range(T+1,n-3):
            q=n-t-a
            assert 2<=q<=N
            cap=max(0,C(N,q)-sum(C(n-j-a,q) for j in range(T+1,t)))
            if t==n-4:cap+=sum(C(N,4-ee-pop(ll)) for ee,ll in extras)
            assert cap>=B
            check(Cc^lp,ep,t)

def leaves(n,m,S,tree):
    if len(S)==3:
        yield m,S
        return
    G,ch=tree
    assert sum(C(n-m,q) for p,q in G)>=Bn(n)
    for a,z in ch:
        yield from leaves(n,max(m,a.bit_length()),S+(a,),z)

def main():
    roots=[]
    for f,expected in enumerate((102,214,861)):
        F=(1<<f)-1
        tree=solve_exact(F,3,(),())
        assert tree is not None
        stats=Counter()
        verify(F,3,(),(),tree,True,stats)
        assert stats[5]==expected
        roots.append(tree)
    total=0
    for n in range(35,68):
        counts=Counter()
        checked={}
        for tree in roots:
            for m,S in leaves(n,3,(),tree):
                if (m,S) not in checked:
                    plan=simple(n,m,S)
                    prep=plan is None
                    if prep:plan=preparatory(n,m,S)
                    assert plan is not None,(n,m,S)
                    verify_plan(n,m,S,plan,prep)
                    checked[m,S]=prep
                counts["preparatory" if checked[m,S] else "simple"]+=1
        assert sum(counts.values())==1177
        total+=1177
        print(n,dict(counts))
    assert total==38841
    print("PASS: 38841 dimension/terminal-history pairs, n=35..67.")

if __name__=="__main__":main()
