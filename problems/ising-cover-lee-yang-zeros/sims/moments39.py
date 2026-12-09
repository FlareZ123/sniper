"""Exact high-field moment comparison, with integer cut polynomials.
Uses u=w/4, so signs agree with q coefficients in w.
"""
import math, random, itertools
from fractions import Fraction as F
from collections import defaultdict
import numpy as np

def cutpoly(n, edges, roots):
    # edge (a,b,num,den), activity cost num/den
    P=[0]*(n+1); Q={x:[0]*(n+1) for x in roots}
    # Gray enumeration: exact integer product of selected num/den
    adj=[[] for _ in range(n)]
    weight=1
    for a,b,p,q in edges:
        adj[a].append((b,p,q));adj[b].append((a,p,q));weight*=q
    old=0; cnt=0
    for i in range(1<<n):
        mask=i^(i>>1)
        if i:
            j=(mask^old).bit_length()-1
            new=(mask>>j)&1; cnt+=2*new-1
            for b,p,q in adj[j]:
                if new!=((mask>>b)&1):
                    assert weight%q==0
                    weight=weight//q*p
                else:
                    assert weight%p==0
                    weight=weight//p*q
        P[cnt]+=weight
        for x in roots:
            if (mask>>x)&1: Q[x][cnt]+=weight
        old=mask
    assert P==P[::-1]
    return P,Q

def gamma_basis(P):
    n=len(P)-1; R=P[:]; C=[]
    for i in range(n//2+1):
        c=R[i];C.append(c)
        for j in range(n-2*i+1): R[i+j]-=c*math.comb(n-2*i,j)
    assert all(x==0 for x in R),R
    return C

def gpolys(P,Q):
    # (1+z)/(1-z) (P-2Q) palindromic
    n=len(P)-1; cum=0; A=[]
    for i in range(n+1):
        old=cum;cum+=P[i]-2*Q[i];A.append(cum+old)
    assert cum==0 and A==A[::-1]
    return gamma_basis(A), gamma_basis(P)

def scaledseries(A,B,K):
    # C[k]=[u^k]g(u) * B[0]^(k+1)
    d=B[0]; D=[d**k for k in range(K+2)];C=[]
    for k in range(K+1):
        c=A[k]*D[k] if k<len(A) else 0
        c-=sum(B[j]*C[k-j]*D[j-1] for j in range(1,min(k+1,len(B))))
        C.append(c)
    return C,D

def series(A,B,K):
    C,D=scaledseries(A,B,K);return [F(c,D[k+1]) for k,c in enumerate(C)]

def lift(n, edges, m, permutations):
    return [(u*m+i,v*m+p[i],b,c) for (u,v,b,c),p in zip(edges,permutations) for i in range(m)]

def component(n, edges, root):
    adj=[[] for _ in range(n)]
    for u,v,*_ in edges:adj[u].append(v);adj[v].append(u)
    reached={root};stack=[root]
    while stack:
        for v in adj[stack.pop()]:
            if v not in reached:reached.add(v);stack.append(v)
    return reached

def minimal_support(n,edges,m,perms,root):
    a,i=divmod(root,m)
    for k in range(1,n+1):
        for rest in itertools.combinations([v for v in range(n) if v!=a],k-1):
            S={a,*rest};ee=[e for e in edges if e[0] in S and e[1] in S]
            if len(component(n,ee,a))!=k:continue
            pp=[p for e,p in zip(edges,perms) if e[0] in S and e[1] in S]
            le=lift(n,ee,m,pp)
            if len(component(n*m,le,root))>k:return k
    return None

def lead_coeff(n,edges,m,perms,root,k):
    a,i=divmod(root,m);total=F(0);bv=[F(1)]*n
    for u,v,b,c in edges:bv[u]*=F(b,c);bv[v]*=F(b,c)
    for rest in itertools.combinations([v for v in range(n) if v!=a],k-1):
        S={a,*rest};ids=[j for j,e in enumerate(edges) if e[0] in S and e[1] in S]
        if len(component(n,[edges[j] for j in ids],a))!=k:continue
        weight=math.prod(bv[v] for v in S)
        for s in range(1<<len(ids)):
            jj=[j for h,j in enumerate(ids) if (s>>h)&1]
            if len(jj)<k:continue
            ee=[edges[j] for j in jj]
            if len(component(n,ee,a))!=k:continue
            le=lift(n,ee,m,[perms[j] for j in jj])
            if len(component(n*m,le,root))>k:
                total+=weight*math.prod(F(c*c-b*b,b*b) for u,v,b,c in ee)
    return 2*total # u=z/(1+z)^2, leading z=u+...

def random_case(rng,n,m,mode):
    edges=[]
    for i in range(1,n):edges.append((rng.randrange(i),i))
    rest=[(i,j) for i in range(n) for j in range(i+1,n) if (i,j) not in edges]
    rng.shuffle(rest);edges+=rest[:rng.randint(1,min(len(rest),n+1))]
    if mode==0: weights=[(1,2)]*len(edges)
    elif mode==1: weights=[rng.choice([(1,100),(99,100),(1,3),(2,3)]) for _ in edges]
    elif mode==2: weights=[rng.choice([(9999,10000),(1,100),(1,2)]) for _ in edges]
    elif mode==3: weights=[(999,1000)]*len(edges)
    else: weights=[rng.choice([(1,10000),(1,100),(9999,10000)]) for _ in edges]
    edges=[(*e,*w) for e,w in zip(edges,weights)]
    perms=[]
    for j in range(len(edges)):
        p=list(range(m));
        if j>=n-1:rng.shuffle(p)
        perms.append(p)
    return edges,perms

def check_first(seed=391220,trials=150):
    rng=random.Random(seed);nc=0
    for trial in range(trials):
        n=rng.randrange(3,8);m=rng.choice([2,3]);
        if n*m>18:m=2
        e,p=random_case(rng,n,m,trial%5);H=lift(n,e,m,p)
        root=rng.randrange(n*m);a=root//m
        P,Q=cutpoly(n,e,[a]);R,S=cutpoly(n*m,H,[root])
        A,B=gpolys(P,Q[a]);C,D=gpolys(R,S[root]);
        K=20;X,DX=scaledseries(A,B,K);Y,DY=scaledseries(C,D,K)
        # B[0]^m == D[0], so compare on the cover denominator
        assert D[0]==B[0]**m
        dif=[Y[k]-X[k]*B[0]**((m-1)*(k+1)) for k in range(K+1)]
        r=minimal_support(n,e,m,p,root)
        if r is None:assert all(x==0 for x in dif)
        else:
            assert all(x==0 for x in dif[:r]) and dif[r]>0
            predicted=lead_coeff(n,e,m,p,root,r)
            assert F(dif[r],DY[r+1])==predicted,(n,m,e,p,root,r,F(dif[r],DY[r+1]),predicted)
            nc+=1
            if min(dif)<0:print('NEGATIVE',trial,n,m,e,p,root,r,[(k,d<0) for k,d in enumerate(dif)],flush=True);return
    print('PASS first discrepancy',trials,nc,'nontrivial',flush=True)

if __name__=='__main__':check_first()
