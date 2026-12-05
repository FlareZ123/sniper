#!/usr/bin/env python3
"""Finite diagnostics for the analytic arbitrary-girth ZT construction.

This does not enumerate the enormous universal high-girth attachment. It checks
small rank-transfer instances, their literal URM signatures, and girth switches.
No external dependencies.
"""
from itertools import product, combinations
from collections import deque
import random


def mul(A,B,q,w):
    return tuple(sum(A[i*w+k]*B[k*w+j] for k in range(w))%q
                 for i in range(w) for j in range(w))


def rank(A,q,m,n):
    A=[list(A[i*n:(i+1)*n]) for i in range(m)]; r=0
    for j in range(n):
        p=next((i for i in range(r,m) if A[i][j]),None)
        if p is None:continue
        A[r],A[p]=A[p],A[r]; z=pow(A[r][j],-1,q)
        A[r]=[z*x%q for x in A[r]]
        for i in range(r+1,m):
            c=A[i][j]; A[i]=[(a-c*b)%q for a,b in zip(A[i],A[r])]
        r+=1
    return r


def graph(w,perms):
    p=len(perms);n=w*p;A=[set() for _ in range(2*n)]
    def add(a,b):
        assert b not in A[a];A[a].add(b);A[b].add(a)
    for t,P in enumerate(perms):
        assert sorted(P)==list(range(w)) and all(i!=j for i,j in enumerate(P))
        for i,j in enumerate(P):
            r=n+t*w+i
            for c in (t*w+i,t*w+j,((t+1)%p)*w+i):add(r,c)
    assert all(len(s)==3 for s in A)
    return A


def short_cycle(A,limit):
    """Return an actual shortest simple cycle of length < limit, or None."""
    best=None
    for root in range(len(A)):
        d={root:0};par={root:-1};todo=deque([root])
        while todo:
            u=todo.popleft()
            if 2*d[u]>=limit:continue
            for v in A[u]:
                if v not in d:d[v]=d[u]+1;par[v]=u;todo.append(v)
                elif par[u]!=v and par[v]!=u:
                    p=[u];q=[v]
                    while d[p[-1]]>d[q[-1]]:p.append(par[p[-1]])
                    while d[q[-1]]>d[p[-1]]:q.append(par[q[-1]])
                    while p[-1]!=q[-1]:p.append(par[p[-1]]);q.append(par[q[-1]])
                    cyc=p+q[-2::-1]
                    if len(cyc)<limit:
                        best=cyc;limit=len(cyc)
                        if limit==4:return best
    return best


def near(A,roots,dist):
    d={v:0 for v in roots};todo=deque(roots)
    while todo:
        u=todo.popleft()
        if d[u]>=dist:continue
        for v in A[u]:
            if v not in d:d[v]=d[u]+1;todo.append(v)
    return set(d)


def switched(w,p,g,seed):
    rng=random.Random(seed);P=[[(i+1)%w for i in range(w)] for _ in range(p)]
    n=w*p;A=graph(w,P);count=0
    while True:
        cyc=short_cycle(A,g)
        if cyc is None:break
        options=[]
        for x,y in zip(cyc,cyc[1:]+cyc[:1]):
            if x<n:x,y=y,x
            t,i=divmod(x-n,w)
            if t and y==t*w+P[t][i]:options.append((t,i,x,y))
        assert options,(g,cyc)
        rng.shuffle(options);done=False
        for t,i,x,y in options:
            forbidden=near(A,[x,y],g-1)
            js=[j for j in range(w) if n+t*w+j not in forbidden and t*w+P[t][j] not in forbidden]
            if not js:continue
            j=rng.choice(js);u=n+t*w+j;v=t*w+P[t][j]
            for a,b in [(x,y),(u,v)]:A[a].remove(b);A[b].remove(a)
            for a,b in [(x,v),(u,y)]:assert b not in A[a];A[a].add(b);A[b].add(a)
            P[t][i],P[t][j]=P[t][j],P[t][i];done=True;break
        if not done:raise RuntimeError('diagnostic width too small for far switch')
        count+=1
        assert count<100000
    assert A==graph(w,P)
    print('girth switch PASS',g,w,p,count,'switches',flush=True)
    return P


def closure(rows,s,disabled=-1):
    while True:
        old=s
        for i,row in enumerate(rows):
            if i==disabled:continue
            w=row&~s
            if w and w&(w-1)==0:s|=w
        if old==s:return s


def urm(rows,n,free=0,disabled=-1):
    F=(1<<n)-1
    for k in range(n+1):
        for z in combinations([i for i in range(n)if not free>>i&1],k):
            if closure(rows,free|sum(1<<i for i in z),disabled)==F:
                return n-free.bit_count()-k


def small_transfer_test():
    # Width two, F5: exact finite reachability of rank-one and invertible
    # transfer matrices with nonzero two-input entries. This small example
    # checks the rank-signature argument, not the high-girth asymptotic scale.
    w=2;q=5;I=(1,0,0,1);steps=list(product(range(1,q),repeat=4))
    reach={I:()}; target_A0=(0,2,0,4); target_A1=(2,1,1,0)
    # Hole stage A0 uses [[1,1],[1,2]], transfer A0^-1 diag(0,1).
    # A1 uses [[0,1],[1,2]], transfer A1^-1; both deletions use
    # P with row 0 zero and row 1 (0,1/2).
    A=(1,1,1,2);A1=(0,1,1,2);D=(0,0,0,1)
    inv=lambda X:next(Y for Y in product(range(q),repeat=4) if mul(X,Y,q,w)==I)
    target_A0=mul(inv(A),D,q,w);target_A1=inv(A1);target_11=(0,0,0,3)
    targets=(target_A0,target_A1,target_11)
    for length in range(1,8):
        new={}
        for P,path in reach.items():
            for B in steps:
                C=mul(B,P,q,w)
                if C not in new:new[C]=path+(B,)
        reach=new
        if all(T in reach for T in targets):break
    assert all(T in reach for T in targets)
    assert mul(A,target_A0,q,w)==D and mul(A1,target_A1,q,w)==I
    assert target_11[0]==target_11[1]==0 and 2*target_11[3]%q==1
    p=length+1;n=w*p
    # Same graph and same number of layers in every matrix certificate.
    Agraph=graph(w,[(1,0)]*p)
    R=[sum(1<<v for v in Agraph[n+i]) for i in range(n)]
    K=n-w
    sig=[]
    for a,b,expected in [(0,w*(p-1),(K,K,K,K)),(w*(p-1),w*(p-1),(K,K,K,K-1))]:
        J=R[:];J[b]^=1<<a
        actual=tuple(urm(J,n,f,d) for f,d in [(0,-1),(1<<a,-1),(0,b),(1<<a,b)])
        assert actual==expected,(p,actual,expected)
        sig.append(actual)
    # Independent literal matrix-rank checks on the graph of all layers.
    for kind,T,stage,a,b,delete_both in [('A0',target_A0,A,0,w*(p-1),False),('A1',target_A1,A1,w*(p-1),w*(p-1),False),('A1both',target_11,A,w*(p-1),w*(p-1),True)]:
        mats=reach[T]+(stage,);M=[[0]*n for _ in range(n)]
        for t,B in enumerate(mats):
            for i,j in product(range(w),repeat=2):M[t*w+i][t*w+j]=B[i*w+j]
            for i in range(w):M[t*w+i][((t+1)%p)*w+i]=-1%q
        M[b][a]=0
        if delete_both:M=[[v for j,v in enumerate(row)if j!=a]for i,row in enumerate(M)if i!=b]
        flat=tuple(v for row in M for v in row)
        assert rank(flat,q,len(M),len(M[0]))==K-int(delete_both),(kind,M)
    print('literal rank/URM PASS width',w,'field',q,'layers',p,'signatures',sig,flush=True)


def composition_test():
    for i,j in product(range(2),repeat=2):
        scores=[x+y-i*x-j*y for x,y in product(range(2),repeat=2)]
        assert max(scores)==2-i-j
        if not i and not j:assert scores.count(2)==1 and scores[-1]==2
    print('composition table PASS',flush=True)

if __name__=='__main__':
    small_transfer_test();composition_test()
    switched(32,6,6,6206)
    switched(64,8,8,6208)
