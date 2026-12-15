#!/usr/bin/env python3
"""Integer-only replay for two-shore subset moments and biclique budgets.
Certificate: case count; each case r,q,M,k,aa,bb, four residue coefficients;
for each prefix length j=1..23-r-q, moment count then a,b,s,t,lambda.
M=-1 means no biclique budget; otherwise M bounds the number of K_{aa,bb} copies.
k is the largest tracked subset size on the r-vertex shore.
"""
from math import comb
from pathlib import Path
import sys


def C(n,k):return comb(n,k) if 0<=k<=n else 0


X=[(1,0,0,0)]
for _ in range(28):
    a,b,c,d=X[-1];X.append((-d,a,b-3*d,c))


def chains(cap,j):
    def go(s):
        if len(s)==j+1:yield s
        else:
            for k in range(min(s[-1],cap-len(s))+1):yield from go(s+(k,))
    return list(go((cap,)))


def opt(s,w,initial):
    old=[w[0][d] if d in initial else None for d in range(s[0]+1)]
    for t in range(1,len(s)):
        new=[None]*(s[t]+1)
        for d in range(s[t]+1):
            v=w[t][d]
            if v is not None:
                prev=[x for x in old[d:d+s[t-1]-s[t]+1] if x is not None]
                if prev:new[d]=max(prev)+v
        old=new
    return max((x for x in old if x is not None),default=None)


def envelope(maxg,M,cost,reward):
    f=[0]*(M+1)
    for m in range(1,M+1):
        f[m]=max([f[m-1]]+[f[m-C(g,cost)]+C(g,reward)
                            for g in range(cost,maxg+1) if C(g,cost)<=m])
    return f[M]


def upgrades(options,counts,cap):
    f=[0]*(cap+1)
    for opts,m in zip(options,counts):
        if not opts:continue
        for _ in range(min(m,cap)):
            f=[max([f[c]]+[f[c-cost]+gain for cost,gain in opts if cost<=c])
               for c in range(cap+1)]
    return f[cap]


def evaluate(r,q,M,k,aa0,bb0,ell,j,moments):
    h=23-r-q
    x=[sum(a*b for a,b in zip(v,ell)) for v in X]
    y=[[sum(C(d,i)*x[a+i] for i in range(d+1)) for d in range(14)] for a in range(15)]
    weights=[C(h,t) for t in range(j+1)]
    A,B=chains(q,j),chains(r,j)
    row=[(a,p) for a in range(1,q+1) for p in range(min(j,q-a)+1)]
    col=[(b,u) for b in range(1,k+1) for u in range(min(j,r-b)+1)]
    def table(a,p,left):
        W=[]
        for t in range(j+1):
            w=[]
            for d in range((r if left else q)+1):
                if a+d>r or (t<=p and a+d>r-t):w.append(None);continue
                if M>=0 and (C(a,aa0)*C(d,bb0) if left else C(a,bb0)*C(d,aa0))>M:w.append(None);continue
                v=weights[t]*y[a+t][d] if left and t<=p else 0
                for aa,bb,s,u,m in moments:
                    if left and aa==a and s<=p and u==t:v+=m*C(d,bb)
                    if not left and bb==a and u<=p and s==t:v-=m*C(d,aa)
                w.append(v)
            W.append(w)
        return W
    def sides(own,opp,pairs,left):
        # On Q the cost is C(d,bb0) when a>=aa0; transpose on K.
        localcost,owncost=(bb0,aa0) if left else (aa0,bb0)
        budget={a:envelope(own[0][0],M,owncost,a) for a in range(owncost,(q if left else k)+1)} if M>=0 else {}
        Ws=[table(a,p,left) for a,p in pairs]
        bases=[];extra=[]
        for s in opp:
            base=[];ex=[]
            for (a,p),w in zip(pairs,Ws):
                initial=range(localcost) if a in budget else range(s[0]+1)
                v=opt(s,w,initial);assert v is not None
                base.append(v);opts=[]
                if a in budget:
                    for d in range(localcost,s[0]+1):
                        if C(d,localcost)>budget[a] or w[0][d] is None:continue
                        z=opt(s,w,{d})
                        if z is not None and z>v:opts.append((C(d,localcost),z-v))
                ex.append(opts)
            bases.append(base);extra.append(ex)
        mult=[[C(s[p],a)-(C(s[p+1],a) if p<j else 0) for a,p in pairs] for s in own]
        groups={a:[i for i,(aa,p) in enumerate(pairs) if aa==a] for a in budget if budget[a]}
        values=[]
        for b in range(len(opp)):
            cache={};vals=[]
            for a in range(len(own)):
                v=sum(m*z for m,z in zip(mult[a],bases[b]))
                for size,ix in groups.items():
                    cap=budget[size];counts=tuple(min(mult[a][i],cap) for i in ix);key=(size,counts)
                    if key not in cache:cache[key]=upgrades([extra[b][i] for i in ix],counts,cap)
                    v+=cache[key]
                vals.append(v)
            values.append(vals)
        return values
    ra=sides(A,B,row,True);cb=sides(B,A,col,False)
    pb=[sum(weights[t]*y[t][s[t]] for t in range(j+1)) for s in B]
    return len(A)*len(B),max(pb[b]+ra[b][a]+cb[a][b] for b in range(len(B)) for a in range(len(A)))


def main(path):
    z=iter(map(int,Path(path).read_text().split()));n=next(z);assert 1<=n<=100
    for _ in range(n):
        r,q,M,k,aa,bb=[next(z) for i in range(6)];assert r in (12,13) and q in (7,8) and -1<=M<=100 and 1<=k<=r and 1<=aa<=q and 1<=bb<=r
        ell=[next(z) for i in range(4)]
        for j in range(1,24-r-q):
            m=next(z);assert 0<=m<=10000
            L=[tuple(next(z) for i in range(5)) for _ in range(m)]
            assert all(1<=a<=q and 1<=b<=k and 0<=s<=j and 0<=t<=j for a,b,s,t,w in L)
            N,v=evaluate(r,q,M,k,aa,bb,ell,j,L)
            print(f'r={r} q={q} K{aa}{bb} budget={M} k={k} j={j} chains={N} max={v}',flush=True)
            assert v<0
    assert next(z,None) is None
    print('PASS')

if __name__=='__main__':main(sys.argv[1])
