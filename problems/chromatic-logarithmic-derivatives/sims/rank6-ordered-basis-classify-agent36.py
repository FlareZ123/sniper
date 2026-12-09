#!/usr/bin/env python3
"""Rank-six ordered-cycle basis: classify all length profiles at sharp order 112.
This program uses exact rational moments and integer DP upper bounds only.
"""
from fractions import Fraction as Q
from functools import lru_cache
from time import monotonic

R=6; TOTAL=110; MAXCAP=TOTAL-R+1; SCALE=1<<40; ZHI=Q(55,56)

@lru_cache(maxsize=16384)
def moments(z):
    a,b=z.numerator,z.denominator
    w=1;s0=1;s1=s2=0;out=[None]
    for c in range(1,MAXCAP+1):
        w*=a;s0=b*s0+w;s1=b*s1+c*w;s2=b*s2+c*(c+1)*w
        mu=Q(s1,s0);out.append((mu,Q(s2,s0)-mu*mu))
    return out

def ceilq(x):return -((-x.numerator)//x.denominator)

def value(caps,z):
    W=moments(z);return sum(W[c][1] for c in caps)-TOTAL-1-1/(1-z)**2

def all_candidates(cost,threshold):
    """All sorted cap profiles of sum TOTAL with upper sum >= threshold."""
    # Upper bound from unconstrained (unsorted) compositions.  Every sorted
    # suffix is included; the final traversal still checks its exact sum.
    dp=[[None]*(TOTAL+1) for _ in range(R+1)];dp[0][0]=0
    for k in range(1,R+1):
        for s in range(k,TOTAL+1):
            v=[dp[k-1][s-c]+cost[c] for c in range(1,min(MAXCAP,s-k+1)+1) if dp[k-1][s-c] is not None]
            if v:dp[k][s]=max(v)
    def generate(k,s,l,prefix,val):
        bound=dp[k][s]
        if bound is None or val+bound<threshold or s<k*l:return
        if k==0:
            if s==0:yield prefix
            return
        if k==1:
            if l<=s<=MAXCAP and val+cost[s]>=threshold:yield prefix+(s,)
            return
        for c in range(l,min(MAXCAP,s//k)+1):
            yield from generate(k-1,s-c,c,prefix+(c,),val+cost[c])
    return generate(R,TOTAL,1,(),0)

def conv(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out

def polynomial_classify(p):
    """Return an exact positive witness, or prove strict negativity on [0,1]."""
    from math import comb, factorial
    h=[1]
    for c in p:h=conv(h,[1]*(c+1))
    D=[j*a for j,a in enumerate(h)];K=[j*(j+1)*a for j,a in enumerate(h)]
    H2=conv(h,h);D2=conv(D,D);HK=conv(h,K)
    f=[u-v-(TOTAL+1)*w for u,v,w in zip(HK,D2,H2)]
    f=conv(f,[1,-2,1]);f=[x-y for x,y in zip(f,H2+[0,0])]
    n=len(f)-1
    # n! times degree-n Bernstein coefficients of f on [0,1].
    fact=[factorial(i) for i in range(n+1)]
    C=[sum(f[j]*fact[i]//fact[i-j]*fact[n-j] for j in range(i+1)) for i in range(n+1)]
    todo=[(Q(0),Q(1),C,0)];nodes=0
    while todo:
        a,b,C,depth=todo.pop();nodes+=1
        if max(C)<0:continue
        m=(a+b)/2
        # Midpoint de Casteljau, common integer scale 2^n in both children.
        t=C[:];L=[t[0]<<n];R=[t[-1]<<n]
        for k in range(1,n+1):
            t=[t[j]+t[j+1] for j in range(len(t)-1)]
            L.append(t[0]<<(n-k));R.append(t[-1]<<(n-k))
        if t[0]>0:
            v=value(p,m);assert v>0;return (m,v),nodes
        assert depth<60,('polynomial unresolved',p,a,b)
        todo.extend(((a,m,L,depth+1),(m,b,R[::-1],depth+1)))
    return None,nodes

def main():
    start=monotonic();assert Q(TOTAL**2,4)<1/(1-ZHI)**2
    todo=[(Q(0),ZHI,0)];nodes=leaves=maxdepth=0; known={}; negative=set(); poly_nodes=0; totalcand=0; maxcand=0
    while todo:
        a,b,dep=todo.pop();nodes+=1;maxdepth=max(maxdepth,dep)
        if nodes%100==0: print("progress",nodes,"known",len(known),"pending",len(todo),"depth",dep,flush=True)
        A,B=moments(a),moments(b)
        cost=[None]+[ceilq(SCALE*(max(A[c][1],B[c][1])+(B[c][0]-A[c][0])**2/4-c)) for c in range(1,MAXCAP+1)]
        threshold=ceilq(SCALE*(1+1/(1-a)**2))
        cand=all_candidates(cost,threshold)
        first=next(cand,None)
        if first is None:
            leaves+=1;continue
        # Broad cells with candidates are split before enumerating many profiles.
        if b-a>Q(1,2048):
            assert dep<60
            m=(a+b)/2;todo.extend(((a,m,dep+1),(m,b,dep+1)));continue
        cs=[first]+list(cand);totalcand+=len(cs);maxcand=max(maxcand,len(cs))
        unknown=[]
        for p in cs:
            if p in known or p in negative:continue
            v=value(p,Q(8,9))
            if v>0:known[p]=(Q(8,9),v);continue
            m=(a+b)/2;v=value(p,m)
            if v>0:known[p]=(m,v);continue
            result,pn=polynomial_classify(p);poly_nodes+=pn
            if result is None:negative.add(p)
            else:known[p]=result
        if not unknown:
            leaves+=1;continue
        assert dep<60,('unresolved',a,b,unknown)
        m=(a+b)/2;todo.extend(((a,m,dep+1),(m,b,dep+1)))
    assert nodes==2*leaves-1
    print('PASS classification: nodes',nodes,'leaves',leaves,'depth',maxdepth,'exact endpoints',moments.cache_info().misses,'candidate evaluations',totalcand,'max candidates per cell',maxcand,'profiles',len(known),'globally negative candidates',len(negative),'Bernstein nodes',poly_nodes,flush=True)
    for p,(z,v) in sorted(known.items()):print(p,'z',z,'scaled curvature',v,flush=True)
    print('seconds',round(monotonic()-start,3))
if __name__=='__main__':main()
