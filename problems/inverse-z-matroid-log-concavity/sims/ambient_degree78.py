"""Exact degree/locality, blocking-set LC and deficiency-one mixture checks."""
from ambient_reconstruction78 import G,K,P,u,ambient
from tangent_free78 import tails
from fractions import Fraction as F
from collections import defaultdict
from math import prod
import random,sys

def direct_details(q,R,E):
    _,spaces=ambient(q,R);ranks={};spans={}
    for d,T in spaces:
        A=E&T
        if A not in ranks:ranks[A]=d;spans[A]=T
    if ranks[E]!=R:return None
    L=sorted((r,A) for A,r in ranks.items());mu=[];Q=[];Y=[]
    for j,(r,A) in enumerate(L):
        below=[k for k,(_,B) in enumerate(L[:j]) if B&A==B]
        col={k:-sum(mu[l].get(k,0) for l in below if l>=k) for k in below};col[j]=1;mu.append(col)
        if r==0:Q.append((1,));Y.append((1,));continue
        high=[0]*(r+1)
        for k in below:
            shift=r-L[k][0]
            for i,v in enumerate(Q[k]):high[i+shift]+=(-1)**shift*col[k]*v
        Y.append(tuple(high[max(i,r-i)] for i in range(r+1)))
        Q.append(tuple(Y[-1][i]-high[i] for i in range((r+1)//2)))
        assert Q[-1][0]==(-1)**r*col[0]
    return spaces,ranks,spans,{A:Q[j] for j,(_,A) in enumerate(L)},Y[-1]

def check(q,n,E):
    res=direct_details(q,n,E)
    if res is None:return None
    spaces,ranks,spans,Q,y=res;ec=[0]*(n+1);source=defaultdict(int);D=[0]*(n//2+1)
    df=max((d-ranks[E&T] for d,T in spaces if E&T),default=0)
    for d,T in spaces:
        A=E&T;r=ranks[A]
        if not A:ec[d]+=1
        for j,c in enumerate(Q[A]):
            h=r-j
            if h<=d//2:source[d,h]+=(-1)**r*c
        if df<=1 and A and d%2==0 and r==d-1:
            s=d//2;H=spans[A]
            top=sum(int(k==s-1)-int(k==s) for k,S in spaces if k in (s-1,s) and S&H==S and S&E==0)
            assert Q[A][s-1]==top
            D[s]+=top
    m=max(i for i,v in enumerate(ec) if v)
    assert all(v==0 for v in Q[E][m+1:])
    assert all(not c or b-h<=m for (b,h),c in source.items())
    z=[(1-F(1,q**i))*(1-F(1,q**(n-i))) for i in range(n//2+1)]
    f=[F(a,b) for a,b in zip(y,P(n,q))];dd=f[:len(z)]
    for k in range(1,len(z)):
        dd=[(dd[i+1]-dd[i])/(z[i+k]-z[i]) for i in range(len(dd)-1)]
        if k>m:assert not any(dd)
    if m<=1:
        t=sum(d==2 and ranks[E&T]==1 for d,T in spaces)
        assert y==tuple(P(n,q)[i]+ec[1]*K(n,1,i,q)-(t*P(n-2,q)[i-1] if 1<=i<n else 0) for i in range(n+1))
        assert all(2*f[i]>=f[i-1]+f[i+1] for i in range(1,n))
        assert all(y[i]**2>y[i-1]*y[i+1] for i in range(1,n))
    if df<=1:
        e=[F(v,G(n,k,q)) for k,v in enumerate(ec)];d=[F(0)]+[e[k-1]-e[k] for k in range(1,n+1)]
        L=[F(0)]*(n+1)
        for s in range(1,n//2+1):
            L[s]=D[s]*F(q)**(-2*s*n+3*s*s)*prod((1-F(1,q**l))**2 for l in range(1,s))/prod(1-F(q**l,q**n) for l in range(2*s))
        C=[F(0)]+[d[b]-(1-F(1,q**b))*(1-F(1,q**(n-b)))*L[b]-q**(b-1)*(1-F(1,q**(b-1)))**2*L[b-1] for b in range(1,n//2+1)]
        assert all(v>=0 for v in C)
        assert all(f[i]==sum(C[b]*tails(n,b,i,q) for b in range(1,len(C))) for i in range(1,n))
        assert all(f[i]>=f[i-1] for i in range(2,n//2+1))
    return m,df

if __name__=='__main__':
    rng=random.Random(78121503);N=B=D=0
    for q,n in ((2,3),(2,4),(3,3),(2,5),(3,4)):
        if len(sys.argv)>1 and f'{q},{n}' not in sys.argv[1:]:continue
        pts,_=ambient(q,n);m=len(pts)
        samples=range(1<<m) if m<=15 else [sum((rng.random()<p)<<i for i in range(m)) for p in (.2,.35,.5,.65,.8,.9,.98) for _ in range(25)]
        stats=defaultdict(int)
        for E in samples:
            ans=check(q,n,E)
            if ans is None:continue
            N+=1;B+=int(ans[0]<=1);D+=int(ans[1]<=1);stats[ans]+=1
        print(q,n,sorted(stats.items()),flush=True)
    print('degree/locality',N,'blocking LC',B,'deficiency-one mixture',D,'PASS')
