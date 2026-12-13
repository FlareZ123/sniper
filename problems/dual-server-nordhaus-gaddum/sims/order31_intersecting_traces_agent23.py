#!/usr/bin/env python3
"""Exact order-31 partial certificate; run in sims/ with canonical modules."""
from fractions import Fraction as Q
from functools import lru_cache as cache
from itertools import product
from math import prod
import anchor_graph_order32_agent18 as P
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U

M,b,g,t,A,LG=28,7,4,3,12,(3,1)

@cache(None)
def lextraces(a,d,D):
    checks=[]
    for p,q in P.PAIRS:
        for p,q in ((p,q),(q,p)):
            wc=sum(c for c,k in zip(a,P.MASKS) if k&q==q)
            z=sum(1 for i in range(3) if not((p|q)>>i&1) and (D[i]&q)==q)
            need=b-(p|q).bit_count()-1-wc-z
            if need>0:
                checks.append((tuple(j for j,k in enumerate(P.MASKS) if k&p==p and k&q!=q),need))
    degs=[]
    for q in range(1,8):
        js=tuple(j for j,k in enumerate(P.MASKS) if k&q==q)
        wc=sum(a[j] for j in js)
        z=sum(1 for i in range(3) if not(q>>i&1) and (D[i]&q)==q)
        degs.append((js,b-1-q.bit_count()-wc-z))
    out=[]
    for m in product(*(range(v+1) for v in a)):
        if any(sum(m[j] for j in P.X[i])<1 for i in range(3)):continue
        if any(sum(m[j] for j in js)<need for js,need in checks):continue
        dv=max(d,max(z+sum(m[j] for j in js) for js,z in degs))
        if any(m[P.Y[i]]==0 and sum(m[j] for j in P.UN[i])<
               dv-a[P.I[i]]+int(bool(D[i]))+
               int(dv>sum(a[j] for j in P.X[i])+D[i].bit_count())
               for i in range(3)):continue
        out.append((m,max(0,dv-sum(m))))
    ret=[]
    for m,h in sorted(out,key=lambda a:sum(a[0])+a[1]):
        if any(k<=h and all(x<=y for x,y in zip(o,m)) for o,k in ret):continue
        ret.append((m,h))
    return tuple(ret)

@cache(None)
def allsplit(a):
    rows={}
    for R in product(*(range(c+1) for c in a)):
        S=tuple(c-r for c,r in zip(a,R));r=sum(R)
        if r>sum(S):continue
        if not all(sum(R[j] for j in P.X[i]) and sum(S[j] for j in P.X[i]) for i in range(3)):continue
        w=prod(P.C(c,r0) for c,r0 in zip(a,R))
        rows.setdefault(r,[]).append((R,S,w))
    return rows

def score(e,d,l,r,s,K,pr,pb,cap_sum):
    capx=e if any(pr) else 0
    capy=e if any(pb) else 0
    f=E.failfront(M,b,g,(d,l),t,LG,t,t,r,s,K,cap_sum,capx,capy)
    for al,be in U.lin2(f):
        z=e*max(al*x+be*y for x,y in zip(pr,pb))
        if z<1:return z
    return None

def solve(a,D,d,l,lex=True):
    e=M-sum(a);u=sum(a)
    ts=tuple(m for m,h in lextraces(a,d,D)) if lex else P.traces(a,d,D)
    if not ts:return Q(0)
    if lex and u<=A:
        for r,rows in allsplit(a).items():
            s=u-r;z=sum(w for R,S,w in rows)
            pr=tuple(sum(w*P.prob(a,R,m) for R,S,w in rows)/z for m in ts)
            pb=tuple(sum(w*P.prob(a,S,m) for R,S,w in rows)/z for m in ts)
            ans=score(e,d,l,r,s,A-u,pr,pb,e)
            if ans is not None:return ans
    for Dc,R,S in P.strategies(a,D):
        r,s=sum(R),sum(S);nd=sum(x!=0 for x in Dc)
        K=A-nd-r-s
        if K<0:continue
        both=tuple(x+y for x,y in zip(R,S))
        pr=tuple(P.prob(a,R,m) for m in ts);pb=tuple(P.prob(a,S,m) for m in ts)
        cs=e if all(not P.prob(a,both,m) for m in ts) else 2*e
        ans=score(e,d,l,r,s,K,pr,pb,cs)
        if ans is not None:return ans
    return None

def mono(d,l,u):
    y=M-u
    for h in range(A-t-l):
        y=E.advance(M-l-h,y,b,l,h,(d,l),g,t,t,LG)
    return y==0

def check_range(d,l,umax,lex):
    counts={4:7,5:37,6:123,7:268,8:534,9:962,10:1595,11:2521}
    for u in range(4,umax+1):
        n=0;worst=Q(0)
        for a in P.profiles(u):
            for D in P.valid_graphs(a):
                ans=solve(a,D,d,l,lex)
                assert ans is not None and ans<1,(d,l,u,a,D,ans)
                n+=1;worst=max(worst,ans)
        assert n==counts[u],(d,l,u,n)
        print("PASS PROFILE",d,l,u,n,"worst",worst,flush=True)
        lextraces.cache_clear();allsplit.cache_clear();P.prob.cache_clear()
        E.clear()

# Explicit rational mixtures for the two non-individually-certified u=11 cases.
# All W vertices selected, so S=a-R. Entries: Dc,R,alpha,beta,probability.
MIX={
((0,0,2,1,4,4),(0,0,0)):[
((0,0,0),(0,0,0,0,3,2),'1/2','1/2','24/271'),
((0,0,0),(0,0,0,0,4,1),'1/2','1/2','44/271'),
((0,0,0),(0,0,1,0,0,4),'1/2','0','22/271'),
((0,0,0),(0,0,1,0,4,0),'1/2','0','22/271'),
((0,0,0),(0,0,2,0,2,1),'1/2','1/2','24/271'),
((0,0,0),(0,0,2,0,3,0),'1/2','0','44/271'),
((0,0,0),(0,0,2,1,1,1),'1/2','1/2','80/271'),
((0,1,0),(0,0,2,0,0,4),'0','1','11/542'),
((1,0,0),(0,0,2,0,4,0),'0','1','11/542')],
((1,1,3,2,2,2),(0,0,0)):[
((0,0,0),(0,0,0,1,2,1),'1/2','0','1/35'),
((0,0,0),(0,0,0,1,2,2),'1/2','1/2','1/35'),
((0,0,0),(0,0,0,2,1,2),'1/2','0','2/35'),
((0,0,0),(0,0,0,2,2,1),'1/2','0','1/35'),
((0,0,0),(0,0,1,1,1,2),'1/2','1/2','6/35'),
((0,0,0),(0,0,1,1,2,0),'1/2','0','2/35'),
((0,0,0),(0,0,1,2,0,2),'1/2','1/2','2/35'),
((0,0,0),(0,0,2,1,0,2),'1/2','1/2','4/35'),
((0,0,0),(0,0,3,0,0,2),'1/2','1/2','1/35'),
((0,0,0),(0,0,3,0,2,0),'1/2','1/2','1/35'),
((0,0,0),(0,0,3,1,0,1),'1/2','1/2','2/35'),
((0,0,0),(0,1,0,0,1,2),'1/2','1/2','1/35'),
((0,0,0),(0,1,0,1,1,2),'1/2','1/2','1/35'),
((0,0,0),(0,1,1,1,0,2),'1/2','0','6/35'),
((0,0,0),(0,1,2,0,0,2),'1/2','0','2/35'),
((0,0,0),(0,1,2,0,2,0),'1/2','1/2','1/35'),
((0,0,0),(1,0,2,0,0,2),'1/2','1/2','1/35')]
}
REFINED={
((0,0,0,4,3,4),(4,4,3)):(0,0,0,0,1,3),
((0,0,0,5,3,3),(4,4,3)):(0,0,0,1,1,2)
}
def exact_mixture(a,D,ts,rows):
    e=M-sum(a);scores=[Q(0)]*len(ts);total=Q(0)
    strategies=set(P.strategies(a,D))
    for Dc,R,al,be,w in rows:
        al,be,w=Q(al),Q(be),Q(w)
        assert al>=0 and be>=0 and w>=0
        total+=w;S=tuple(c-r for c,r in zip(a,R))
        assert (Dc,R,S) in strategies
        r,s=sum(R),sum(S);K=A-r-s-sum(x!=0 for x in Dc)
        assert K>=0
        pr=tuple(P.prob(a,R,m) for m in ts);pb=tuple(P.prob(a,S,m) for m in ts)
        # All W selected, each actual exterior trace nonempty.
        f=E.failfront(M,b,g,(6,2),t,LG,t,t,r,s,K,e,e if any(pr) else 0,e if any(pb) else 0)
        assert all(al*x+be*y>=1 for x,y in f)
        for k,(x,y) in enumerate(zip(pr,pb)):scores[k]+=e*w*(al*x+be*y)
    assert total==1 and max(scores)<1
    return max(scores)

def complete_six():
    n=0;counts=[0,0,0];worst=Q(0)
    for a in P.profiles(11):
        for D in P.valid_graphs(a):
            n+=1;key=(a,D)
            ans=solve(a,D,6,2,True)
            if ans is not None:
                counts[0]+=1
            elif key in MIX:
                ts=tuple(m for m,h in lextraces(a,6,D))
                ans=exact_mixture(a,D,ts,MIX[key])
                counts[1]+=1
                print("PASS MIX",key,ans,flush=True)
            elif key in REFINED:
                ts=tuple({m for m,h in lextraces(a,7,D)}|
                         {m for m,h in lextraces(a,6,D) if h==0 and sum(m)>=6})
                R=REFINED[key]
                ans=exact_mixture(a,D,ts,[((0,0,0),R,'1/2','1/2','1')])
                counts[2]+=1
                print("PASS REFINED",key,ans,flush=True)
            else:
                raise AssertionError(("unresolved u=11",a,D))
            assert ans<1
            worst=max(worst,ans)
    assert n==2521 and sum(counts)==2521
    print("PASS SIX u=11",counts,"worst",worst,flush=True)
    E.clear();lextraces.cache_clear();allsplit.cache_clear();P.prob.cache_clear()

def main():
    for d,r,s,k,cap in ((4,2,2,5,8),(5,2,3,4,6),(5,3,2,4,4)):
        assert E.cost(M,b,g,(d,2),t,LG,t,t,r,s,0,cap)<=k
        print("PASS INTERSECTING",d,r,s,k,cap,flush=True)
    check_range(4,2,7,False)
    for d,l,umax,u0 in ((6,2,10,12),(7,2,9,10),(8,3,11,15)):
        assert mono(d,l,u0)
        check_range(d,l,umax,True)
    complete_six()
    print("PASS order-31 partial rows: d=4,5,6,7 all; d=8 u<=11 or u>=15",flush=True)

if __name__=="__main__":main()
