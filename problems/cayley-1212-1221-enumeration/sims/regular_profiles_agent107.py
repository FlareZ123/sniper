#!/usr/bin/env python3
"""Exact connected good-forest transfer for saturated regular 1221 words.

A state (e,q) has b=(len(q)+1)//2 maximal spans in a connected chain.
q counts equal gaps in successive private/overlap segments.  All covered
endpoint/marker event gaps are filled (hereditary under max deletion).
No actual rank orders inside a component need be retained.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb
import argparse


def bcount(q):
    return (len(q)+1)//2


@lru_cache(None)
def compositions(n,h):
    if h==0:
        return ((),) if n==0 else ()
    if n<h:
        return ()
    if h==1:
        return ((n,),)
    return tuple((x,)+v for x in range(1,n-h+2) for v in compositions(n-x,h-1))


@lru_cache(None)
def layouts(bs,m):
    """All structural insertion plans, independent of equal-gap counts.

    The plan output is the sequence of old Q variables, endpoint split
    variables, and constants, grouped by the new maximal endpoints.
    Codes for an output contribution: (old Q index, adjustment), or
    (-1, constant), or (-2, j) / (-3,j) for endpoint splitting.
    In the latter cases j identifies the old Q segment; a rank x is
    chosen among its slots, contributing x-1 on left and q[j]-x right.
    """
    h=len(bs)
    if not h:return ()
    S=[('E',0)]
    F={}; L={}; priv={}; qidx=0; base=0
    for ci,b in enumerate(bs):
        def ep(t,r):
            (F if t=='F' else L)[r]=len(S)
            S.append((t,r))
        def q(rs):
            nonlocal qidx
            if len(rs)==1:priv[rs[0]]=qidx
            S.append(('Q',qidx,rs));qidx+=1
        ep('F',base)
        q((base,))
        for r in range(base+1,base+b):
            ep('F',r);q((r-1,r));ep('L',r-1);q((r,))
        ep('L',base+b-1)
        base+=b;S.append(('E',ci+1))
    new=base
    epos=[i for i,t in enumerate(S) if t[0]=='E']
    first=[0]+[i for i in range(1,epos[1]) if S[i][0]=='Q']
    last=[i for i in range(epos[-2]+1,epos[-1]) if S[i][0]=='Q']+[epos[-1]]
    plans=[]
    for i,j in product(first,last):
        if i>=j:continue
        qi=S[i][0]=='Q';qj=S[j][0]=='Q';a=int(qi)+int(qj)
        if qi and qj and set(S[i][2])&set(S[j][2]):continue
        swallowed={r for r in F if i<F[r] and L[r]<j}
        d=len(swallowed);marks=tuple(sorted(priv[r] for r in swallowed))
        es=[p for p in epos if i<=p<=j]
        assert len(es)==h+1-a
        if m-d-a<len(es):continue
        # New maximal roots, and structural connectivity/private gaps.
        events=[]
        for p,t in enumerate(S):
            if p==i:events.append(('F',new))
            if t[0] in ('F','L') and t[1] not in swallowed:events.append(t)
            if p==j:events.append(('L',new))
        opens=[r for t,r in events if t=='F'];closes=[r for t,r in events if t=='L']
        if opens!=closes:continue
        active=set();private=set();valid=True
        for k,(t,r) in enumerate(events):
            if t=='F':active.add(r)
            else:active.remove(r)
            if k<len(events)-1:
                if not 1<=len(active)<=2:valid=False;break
                if len(active)==1:private.update(active)
        if not valid or private!=set(opens):continue
        # Generate each positive allocation of free copies to E gaps.
        for alloc in compositions(m-d-a,len(es)):
            amap=dict(zip(es,alloc))
            out=[];cur=None
            def endpoint():
                nonlocal cur
                if cur is not None:out.append(tuple(cur))
                cur=[]
            def term(t):
                if cur is None:raise AssertionError(t)
                cur.append(t)
            for p,t in enumerate(S):
                typ=t[0]
                if typ=='Q':
                    q=t[1]
                    if p in (i,j):
                        term((-2,q));endpoint();term((-3,q))
                    else:term((q,-int(q in marks)))
                elif typ=='E':
                    if p==i:endpoint()
                    if p in amap and amap[p]>1:term((-1,amap[p]-1))
                    if p==j:endpoint()
                elif t[1] not in swallowed:endpoint()
            assert cur==[] and len(out)==2*len(opens)-1
            split=tuple(S[p][1] for p in (i,j) if S[p][0]=='Q')
            plans.append((a,marks,split,tuple(out)))
    return tuple(plans)


def transitions(m,children,E):
    """Yield (new e, new q profile, multiplicity) for a child tuple."""
    olde=sum(e for e,q in children)
    bs=tuple(bcount(q) for e,q in children)
    oldq=tuple(x for e,q in children for x in q)
    for a,marks,split,out in layouts(bs,m):
        e=olde+a
        if e>E:continue
        mult=1
        for j in marks:mult*=oldq[j]
        if not mult:continue
        for r in product(*(range(1,oldq[j]+1) for j in split)):
            rs=dict(zip(split,r))
            def calc(terms):
                total=0
                for i,j in terms:
                    if i>=0:total+=oldq[i]+j
                    elif i==-1:total+=j
                    elif i==-2:total+=rs[j]-1
                    else:total+=oldq[j]-rs[j]
                return total
            q=tuple(map(calc,out))
            assert min(q)>=0 and bcount(q)<=e+1
            yield (e,q),mult


def profile_dp(m,K,E,verbose=False):
    """Exact coefficients through K, all endpoint counts <= E."""
    C=[{} for _ in range(K+1)]
    C[1]={(0,(m-1,)):1}
    for n in range(2,K+1):
        D=defaultdict(int)
        # Split the n-1 labels into an ordered tuple of <=floor((m+1)/2) components.
        for h in range(1,min((m+1)//2,n-1)+1):
            for sizes in compositions(n-1,h):
                # multinomial for ordered standardized component label sets
                weight=1;r=n-1
                for s in sizes:weight*=comb(r,s);r-=s
                def extend(i,st,w,e):
                    if i==h:
                        for (ee,q),v in transitions(m,st,E):
                            assert sum(q)==(m-4)*n+2*bcount(q)+1-ee
                            D[ee,q]+=w*v
                        return
                    for (ee,q),v in C[sizes[i]].items():
                        if e+ee<=E:extend(i+1,st+((ee,q),),w*v,e+ee)
                extend(0,(),weight,0)
        C[n]=dict(D)
        if verbose:print(m,n,len(C[n]),[C[n].get((e,((m-4)*n+3-e,)),0) for e in range(E+1)],flush=True)
    return C


def literal_stats(w):
    """Independent exact profile using all original spans and runs."""
    pos={}
    for i,a in enumerate(w):pos.setdefault(a,[]).append(i)
    n=len(pos);m=len(w)//n
    if any(len(p)!=m for p in pos.values()):return None
    if any(sum(p[0]<i<p[-1] for i in q)>1 for a,p in pos.items() for b,q in pos.items() if a<b):return None
    f={a:p[0] for a,p in pos.items()};l={a:p[-1] for a,p in pos.items()}
    def constrained(i,a):return any(b<a and f[b]<i<l[b] for b in pos)
    e=sum(constrained(i,a) for a in pos for i in (f[a],l[a]))
    M=sum(constrained(i,a) for a in pos for i in pos[a][1:-1])
    roots=sorted((a for a in pos if not any(f[b]<f[a] and l[a]<l[b] for b in pos)),key=f.get)
    b=len(roots)
    ends=sorted(i for a in roots for i in (f[a],l[a]))
    if M!=n-b:return None
    for i in range(ends[0],ends[-1]):
        active=sum(f[a]<=i<l[a] for a in roots)
        if not 1<=active<=2:return None
    if not all(any(f[a]<=i<l[a] and sum(f[x]<=i<l[x] for x in roots)==1 for i in range(f[a],l[a])) for a in roots):return None
    F=sum((i==0 or a!=w[i-1]) and not constrained(i,a) for i,a in enumerate(w))
    if F!=3*n-b-1:return None
    assert all(not constrained(i,a) or (0<i<len(w)-1 and w[i-1]==w[i+1]<a) for i,a in enumerate(w))
    q=tuple(sum(w[i]==w[i+1] for i in range(x,y)) for x,y in zip(ends,ends[1:]))
    return e,q


def literal_clean(m,K,E):
    """Full-word max-insertion enumeration (small k only), including forests."""
    from itertools import combinations_with_replacement
    from collections import Counter
    W=[()];out=[{}]
    for n in range(1,K+1):
        nextW=[];C=Counter()
        for w in W:
            pos={}
            for i,a in enumerate(w):pos.setdefault(a,[]).append(i)
            act=[{a for a,p in pos.items() if p[0]<g<=p[-1]} for g in range(len(w)+1)]
            elig=[g for g,A in enumerate(act) if not A or (0<g<len(w) and w[g-1]==w[g])]
            for gs in combinations_with_replacement(elig,m):
                seen=set();ok=True
                for g in gs:
                    if seen&act[g]:ok=False;break
                    seen|=act[g]
                if not ok:continue
                cnt=Counter(gs)
                v=tuple(x for g in range(len(w)+1) for x in (n,)*cnt[g]+((w[g],) if g<len(w) else ()))
                # For diagnostics retain all clean avoiding words with e<=E.
                # Strong good-forest/filled tests are applied only in literal_stats.
                zpos={}
                for i,a in enumerate(v):zpos.setdefault(a,[]).append(i)
                e=sum(any(b<a and p[0]<i<p[-1] for b,p in zpos.items()) for a,q in zpos.items() for i in (q[0],q[-1]))
                if e>E:continue
                nextW.append(v)
                stat=literal_stats(v)
                if stat is not None:C[stat]+=1
        W=nextW;out.append(dict(C));print('literal clean',m,n,len(W),len(C),flush=True)
    return out


def tests():
    from regular_strata_agent107 import literal,homogeneous,one,positive_binom
    from math import prod
    count=0
    for m in (4,5):
        K=4;E=2*(K-1)
        C=profile_dp(m,K,E)
        L=literal_clean(m,3,E)
        for n in range(1,4):assert C[n]==L[n],(m,n,C[n],L[n])
        for n in range(1,K+1):
            for e in range(E+1):
                ss=literal(n,e)
                z=sum(prod(positive_binom(m-c-1,f-1) if f else int(m==c) for f,c in zip(F,Cc)) for F,Cc in ss)
                assert C[n].get((e,((m-4)*n+3-e,)),0)==z,(m,n,e,z,C[n])
                count+=1
    for m in (4,5,6,7,8):
        K=9;C=profile_dp(m,K,1)
        B=homogeneous(m,K);O=one(m,K)
        for n in range(1,K+1):
            assert C[n].get((0,((m-4)*n+3,)),0)==B[n]
            assert C[n].get((1,((m-4)*n+2,)),0)==O[n]
            count+=2
    print('PASS',count,'literal/closed recurrence comparisons; six complete literal profile layers')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');p.add_argument('-m',type=int,default=5);p.add_argument('-k',type=int,default=10);p.add_argument('-e',type=int,default=3);a=p.parse_args()
    if a.test:tests()
    else:profile_dp(a.m,a.k,a.e,True)
