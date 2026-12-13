#!/usr/bin/env python3
"""General initial-height prefix excursions and B-only continuation counts.
Integer arithmetic, with independent literal bin-transition verification.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb, factorial, prod
import argparse


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


@lru_cache(None)
def R(a,u):
    assert a>=0 and u>=0
    return prod(a+2*j for j in range(u))


@lru_cache(None)
def extension(h,M,v):
    """Append bin of height h, prior complete projection has M deletions."""
    x=R(h+1,v)*R(h+2*M,v)
    y=(1<<v)*factorial(v)
    q,r=divmod(x,y);assert not r
    return q


def vector_count(h,u):
    x=1;M=0
    for a,v in zip(h,u):
        x*=extension(a,M,v)
        M+=a+v
    return x


@lru_cache(None)
def avoidance(N,a,H):
    """a-edge partial matchings on N vertices, no pair among H designated."""
    if N<0 or a<0 or 2*a>N or not 0<=H<=N:return 0
    if not H:return C(N,2*a)*R(1,a)
    return avoidance(N-1,a,H-1)+(N-H)*avoidance(N-2,a-1,H-1)


def excursion_dp(heights,maxu):
    """Return C[u], E[u][H] counting completions/terminal D-run >= H."""
    totals=[1]+[0]*maxu
    E=[[totals[u]]+[0]*u for u in range(maxu+1)]
    mass=0
    for h in heights:
        new=[0]*(maxu+1)
        F=[[0]*(mass+h+u+1) for u in range(maxu+1)]
        for u in range(maxu+1):
            for v in range(u+1):
                U=u-v;M=mass+U;L=h+2*v
                base=totals[U]
                new[u]+=base*extension(h,M,v)
                for H in range(1,min(L,mass+h+u)+1):
                    if base:
                        G=sum(C(M,b)*R(h+1,b)*avoidance(L-1,v-b,H-1)
                              for b in range(min(M,v)+1))
                        F[u][H]+=base*G
                for H in range(L+1,mass+h+u+1):
                    r=H-L
                    if r<len(E[U]):
                        F[u][H]+=E[U][r]*C(M-r,v)*R(h+1,v)
            F[u][0]=new[u]
        mass+=h
        totals,E=new,F
    return totals,E


def literal(heights,maxu):
    """All literal complete excursions, by target vector and last D-run."""
    z=len(heights);H=sum(heights)
    cur={(tuple(heights),(0,)*z,0):1}
    ans=defaultdict(int)
    for _ in range(H+2*maxu+1):
        nxt=defaultdict(int)
        for (h,u,run),w in cur.items():
            active=next((i for i,x in enumerate(h) if x),None)
            if active is None:
                ans[u,run]+=w;continue
            v=list(h);v[active]-=1
            nxt[tuple(v),u,run+1]+=w
            if sum(u)<maxu:
                for j in range(active,z):
                    a=v.copy();a[j]+=2
                    b=list(u);b[j]+=1
                    weight=h[j]+int(j!=active)
                    nxt[tuple(a),tuple(b),0]+=w*weight
        cur=nxt
    assert not cur
    return ans


def literal_b_only(heights,t):
    cur={tuple(heights):1}
    for _ in range(t):
        nxt=defaultdict(int)
        for h,w in cur.items():
            i=next((j for j,x in enumerate(h) if x),None)
            if i is None:continue
            for j in range(i,len(h)):
                a=list(h);a[i]-=1;a[j]+=2
                nxt[tuple(a)]+=w*(h[j]+int(j!=i))
        cur=nxt
    return sum(cur.values())


def run_checks(maxz,maxh,maxu):
    vectors=thresholds=bonly=domination=0
    for z in range(maxz+1):
        for h in product(range(maxh+1),repeat=z):
            if sum(h)>2*maxh:continue
            full=literal(h,maxu)
            count=defaultdict(int);tails=defaultdict(int)
            for (u,H),w in full.items():
                count[u]+=w
                for r in range(H+1):tails[sum(u),r]+=w
            for u in product(range(maxu+1),repeat=z):
                if sum(u)>maxu:continue
                assert count[u]==vector_count(h,u),(h,u,count[u],vector_count(h,u))
                if sum(h)>0 and count[u]:
                    for r in range(sum(u)+1):
                        tail=sum(w for (v,L),w in full.items() if v==u and L>=sum(h)+r)
                        # Shifted perfect-matching avoidance probability.
                        assert tail*C(2*sum(u),r)<=count[u]*(1<<r)*C(sum(u),r),(h,u,r)
                        domination+=1
                vectors+=1
            tot,E=excursion_dp(h,maxu)
            for u in range(maxu+1):
                for H in range(sum(h)+u+1):
                    assert E[u][H]==tails[u,H],(h,u,H,E[u][H],tails[u,H])
                    thresholds+=1
                assert E[u][-1]==literal_b_only(h,u),(h,u,E[u][-1],literal_b_only(h,u))
                bonly+=1
    print(f"PASS {vectors} target vectors, {thresholds} terminal thresholds, {bonly} B-only suffix counts, {domination} shifted matching bounds")


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--bins',type=int,default=4);p.add_argument('--height',type=int,default=3);p.add_argument('--births',type=int,default=4);a=p.parse_args()
    run_checks(a.bins,a.height,a.births)
