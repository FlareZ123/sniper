#!/usr/bin/env python3
"""Independent exact checks for weighted tree-fort dissymmetry and the critical bracket.
Uses state multiplicities, not explicit rooted-isomorphism enumeration. Stdlib only.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb
import itertools

N=16
P=Q(13248,10000)
SCALE=10**22

def states(N):
    # Maintain child-multiset summaries by total child size. A state may
    # represent many distinct rooted types. For a group of m types, k copies
    # have binomial(m+k-1,k) realizations as a multiset of types.
    forest=[Counter() for _ in range(N)]
    # (product C, exactly one B term, sum A, pair product A, sum D)
    forest[0][(1,0,0,0,0)]=1
    by=[None]
    for n in range(1,N+1):
        cur=Counter()
        for (b,s,c,p,d),m in forest[n-1].items():
            cur[b+s,b,c,d+p]+=m
        by.append(cur)
        print('n',n,'types',sum(cur.values()),'state groups',len(cur),flush=True)
        if n>=N: break
        for (a,b,c,d),m in cur.items():
            for i in range(N-1,n-1,-1):
                dest=forest[i]
                for k in range(1,i//n+1):
                    mul=comb(m+k-1,k)
                    cprod=c**k
                    sprod=k*b*c**(k-1)
                    asum=k*a
                    pairs=comb(k,2)*a*a
                    dsum=k*d
                    for (bb,ss,cc,pp,dd),mult in forest[i-k*n].items():
                        dest[bb*cprod,ss*cprod+bb*sprod,cc+asum,pp+pairs+cc*asum,dd+dsum]+=mul*mult
    return by

def outward_add(interval,lo,hi):
    interval[0]+=(SCALE*lo).numerator//(SCALE*lo).denominator
    xx=SCALE*hi
    interval[1]+=-((-xx.numerator)//xx.denominator)

def scaled(t): return Q(t[0],SCALE),Q(t[1],SCALE)

def exp_iv(v):
    assert 0<=v<=2
    term=Q(1); s=term
    for k in range(1,37):
        term*=v/k;s+=term
    return s,s+term*v/37/(1-v/38)

def log_iv(v):
    assert 0<=v<1
    term=v*v;s=Q(0)
    for k in range(2,29):
        s+=term/k;term*=v
    return s,s+term/(29*(1-v))

def tail_bounds(z,by,alpha=3,weighted=True):
    N=len(by)-1
    L=[0,0]; E=[0,0]; F=[0,0]; H=[0,0]
    for n,cur in enumerate(by[1:],1):
        w=z**n; tot=sum(cur.values())
        lo,hi=log_iv(w);outward_add(L,tot*lo,tot*hi)
        if not weighted:continue
        ccount=Counter(); bsum=Counter(); asum=0
        for (a,b,c,d),m in cur.items():
            ccount[c]+=m;bsum[c]+=m*b;asum+=m*a
        for c,m in ccount.items():
            if c==0:continue
            v=c*w;lo,hi=log_iv(v);outward_add(E,m*lo,m*hi)
            term=bsum[c]*w*v/(1-v);outward_add(F,term,term)
        term=asum*w*w/(1-w);outward_add(H,term,term)
    l0,l1=scaled(L)
    q=alpha*z*z
    assert q<1
    l1+=q**(N+1)/(2*(1-q)*(1-z**(N+1)))
    if not weighted:return l0,l1
    e0,e1=scaled(E);f0,f1=scaled(F);h0,h1=scaled(H)
    q=alpha*P*P*z*z; qh=alpha*P*z*z
    assert q<1 and qh<1
    rem=q**(N+1)/((1-q)*(1-(P*z)**(N+1)))
    e1+=rem/2;f1+=rem;h1+=qh**(N+1)/((1-qh)*(1-z**(N+1)))
    return (l0,l1),(e0,e1),(f0,f1),(h0,h1)

def rooted_interval(z,L):
    def bisect(L):
        low,high=Q(0),Q(1)
        assert z*exp_iv(1+L)[1]<1
        for _ in range(42):
            mid=(low+high)/2; el,eh=exp_iv(mid+L)
            if mid<z*el:low=mid
            elif mid>z*eh:high=mid
            else:break
        return low,high
    return bisect(L[0])[0],bisect(L[1])[1]

def critical_y(R,q):
    low,high=Q(0),Q(2)
    assert R*high*(q+2*high)>1
    for _ in range(42):
        mid=(low+high)/2
        if R*mid*(q+2*mid)<1:low=mid
        else:high=mid
    return low,high

def certify(by):
    z=Q(1,3); assert z*exp_iv(1+tail_bounds(z,by,4,False)[1])[1]<1
    rho0,rho1=Q(3383,10000),Q(3384,10000)
    assert rho0*exp_iv(1+tail_bounds(rho0,by,3,False)[1])[1]<1
    assert rho1*exp_iv(1+tail_bounds(rho1,by,3,False)[0])[0]>1
    for z,lower in [(Q(3089,10000),True),(Q(3091,10000),False)]:
        L,E,F,H=tail_bounds(z,by)
        R0,R1=rooted_interval(z,L); q0,q1=1+F[0],1+F[1]
        G0,G1=E[0]+R0*H[0],E[1]+R1*H[1]
        y0,y1=critical_y(R1,q1)[0],critical_y(R0,q0)[1]
        if lower:
            y=(y0+y1)/2
            gap=y-z*exp_iv(G1+R1*(q1*y+y*y))[1]
        else:
            gap=z*exp_iv(G0+R0*(q0*y0+y0*y0))[0]-y1
        assert gap>0
        print('critical bracket certified',float(z),'strict gap >=',float(gap),flush=True)
    print('PASS exact critical brackets',flush=True)

def convolution(a,b):
    n=len(a)-1
    return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(n+1)]

def unrooted(by):
    N=len(by)-1
    R=[0]+[sum(cur.values()) for cur in by[1:]]
    A=[0]+[sum(m*a for (a,b,c,d),m in cur.items()) for cur in by[1:]]
    B=[0]+[sum(m*b for (a,b,c,d),m in cur.items()) for cur in by[1:]]
    C=[0]+[sum(m*c for (a,b,c,d),m in cur.items()) for cur in by[1:]]
    D=[0]+[sum(m*d for (a,b,c,d),m in cur.items()) for cur in by[1:]]
    rd=convolution(R,D);bb=convolution(B,B);ac=convolution(A,C);rr=convolution(R,R)
    U=[0]*(N+1);S=[0]*(N+1)
    for n in range(1,N+1):
        delta=sum(m*(2*d+b*b+2*a*c) for (a,b,c,d),m in by[n//2].items()) if n%2==0 else 0
        val=2*(A[n]+D[n])-2*rd[n]-bb[n]-2*ac[n]+delta
        unt=2*R[n]-rr[n]+(R[n//2] if n%2==0 else 0)
        assert val%2==unt%2==0
        S[n]=val//2;U[n]=unt//2
    print('unrooted types',U[1:]);print('unrooted fort sum',S[1:]);return U,S

def literal_small(U,S):
    import heapq
    def build(seq,n):
        deg=[1]*n;adj=[set() for _ in range(n)]
        for x in seq:deg[x]+=1
        heap=[i for i in range(n) if deg[i]==1];heapq.heapify(heap)
        for x in seq:
            u=heapq.heappop(heap);adj[u].add(x);adj[x].add(u);deg[x]-=1
            if deg[x]==1:heapq.heappush(heap,x)
        if n>1:
            u,v=heap;adj[u].add(v);adj[v].add(u)
        return adj
    def key(adj):
        def root(i,p):return '('+''.join(sorted(root(j,i) for j in adj[i] if j!=p))+')'
        return min(root(i,-1) for i in range(len(adj)))
    def fort(adj):
        n=len(adj);nb=[sum(1<<j for j in a) for a in adj];mins=[]
        for m in sorted(range(1,1<<n),key=int.bit_count):
            if any(m&k==k for k in mins):continue
            if all(m>>i&1 or (m&nb[i]).bit_count()!=1 for i in range(n)):mins.append(m)
        return len(mins)
    for n in range(1,8):
        seen={}
        for seq in itertools.product(range(n),repeat=max(0,n-2)):
            adj=build(seq,n);k=key(adj)
            if k not in seen:seen[k]=fort(adj)
        assert len(seen)==U[n] and sum(seen.values())==S[n],(n,len(seen),sum(seen.values()),U[n],S[n])
    print('PASS literal Prüfer/canonical tree and minimal-fort checks n<=7',flush=True)

if __name__=='__main__':
    by=states(N);U,S=unrooted(by);literal_small(U,S);certify(by)
