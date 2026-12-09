#!/usr/bin/env python3
"""Exact standard-library certificate, including small-graph sanity checks."""

def mul(f,g):
    h=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g): h[i+j]+=a*b
    return h

def add(*terms):
    h=[0]*max(len(f)+s for f,s,c in terms)
    for f,s,c in terms:
        for i,a in enumerate(f): h[i+s]+=c*a
    return h

def binomial(t):
    h=[1]
    for i in range(1,t+1): h.append(h[-1]*(t-i+1)//i)
    return h

def product(factors):
    """Use S A'=W A for A=product f_i**e_i, f_i(0)=1."""
    factors=[(f,e) for f,e in factors if e]
    assert all(f[0]==1 and e>0 for f,e in factors)
    S=[1]
    for f,e in factors: S=mul(S,f)
    W=[0]
    for i,(f,e) in enumerate(factors):
        z=[e*j*f[j] for j in range(1,len(f))]
        for j,(g,_) in enumerate(factors):
            if i!=j: z=mul(z,g)
        W=add((W,0,1),(z,0,1))
    degree=sum((len(f)-1)*e for f,e in factors)
    A=[1]
    for k in range(1,degree+1):
        rhs=sum(W[j]*A[k-1-j] for j in range(min(k,len(W))))
        rhs-=sum(S[j]*(k-j)*A[k-j] for j in range(1,min(k,len(S))))
        q,r=divmod(rhs,k)
        assert r==0 and q>=0
        A.append(q)
    total=1
    for f,e in factors: total*=sum(f)**e
    assert sum(A)==total and A[-1]>0
    return A

def pq(t):
    P=binomial(t+1); Q=P.copy()
    P[t-1]+=1; P[t]+=1; Q[t]+=1
    return P,Q

def polynomials(a,b,t,s=8,u=9):
    assert min(a,b)>=0 and min(t,s,u)>=2
    P,Q=pq(s); R,U=pq(u)
    L=binomial(t); L[t-1]+=1
    X=product([(P,a),(R,b),(L,1)])
    Y=product([(Q,a),(U,b),(L,1)])
    B=binomial(s*a+u*b)
    shift=a+b+1
    D=add((X,1,1),(Y,0,1),(B,t-1,-1))
    E=add((X,1,1),(X,2,1),(Y,1,1))
    return [0]*shift+D,[0]*shift+E

def graph(a,b,t,s,u):
    adj=[1]
    def attach(v):
        w=len(adj); adj.append((1<<v)|(1<<w)); adj[v]|=1<<w
        return w
    for k,count in [(s,a),(u,b)]:
        for _ in range(count):
            v=attach(0); w=attach(v)
            for _ in range(k): attach(w)
    v=attach(0)
    for _ in range(t): attach(v)
    before=adj.copy(); attach(0)
    return before,adj

def brute(adj):
    n=len(adj); out=[0]*(n+1)
    for S in range(1<<n):
        if all(S&closed for closed in adj): out[S.bit_count()]+=1
    return out

def check(c):
    assert all(v>=0 for v in c) and c[-1]==1
    p=max(c); modes=[i for i,v in enumerate(c) if v==p]
    assert len(modes)==1
    k=modes[0]; l=next(i for i,v in enumerate(c) if v)
    assert all(v>0 for v in c[l:])
    assert all(c[i]<=c[i+1] for i in range(k))
    assert all(c[i]>=c[i+1] for i in range(k,len(c)-1))
    assert all(c[i]**2>c[i-1]*c[i+1] for i in range(l+1,len(c)-1))
    return k,l,len(c)-1

if __name__=='__main__':
    count=0
    for a,b in [(0,0),(1,0),(0,1),(1,1)]:
        for t in (2,3):
            for s,u in [(2,2),(2,3),(3,2)]:
                adj,adjp=graph(a,b,t,s,u)
                D,E=polynomials(a,b,t,s,u)
                assert D==brute(adj) and E==brute(adjp)
                count+=2
    print('small-tree brute checks:',count)
    D,E=polynomials(133,502,6)
    d=check(D); e=check(E)
    assert d==(3752,636,6860) and e==(3754,637,6861)
    print('mode, first positive degree, order:',d,e)
    print('both unimodal and strictly log-concave on positive support; exact gap 2')
