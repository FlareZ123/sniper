#!/usr/bin/env python3
"""Exact regression for repeated-node modular R3.2, using direct matrices.
Requires numpy; use --large for slower n=11,13 prime-field tests.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb
import random, sys
import numpy as np

@lru_cache(None)
def strings(c,p):
    out={(0,1):1}
    for _ in range(c):
        new=Counter()
        for (j,l),m in out.items():
            if l==p:
                new[j,p]+=m
                new[j+1,p]+=m
            else:
                new[j,l+1]+=m
                if l>1:
                    new[j+1,l-1]+=m
        out=dict(new)
    assert sum(l*m for (j,l),m in out.items())==2**c
    return tuple(sorted(out.items()))

def field(p, extension=False):
    if not extension:
        q=p
        A=np.array([[(a+b)%p for b in range(q)] for a in range(q)],dtype=np.int16)
        M=np.array([[(a*b)%p for b in range(q)] for a in range(q)],dtype=np.int16)
    else:
        nr=next(a for a in range(1,p) if pow(a,(p-1)//2,p)==p-1)
        q=p*p
        A=np.array([[((a%p+b%p)%p)+p*((a//p+b//p)%p) for b in range(q)] for a in range(q)],dtype=np.int16)
        M=np.array([[((a%p*(b%p)+nr*(a//p)*(b//p))%p)+p*((a%p*(b//p)+a//p*(b%p))%p) for b in range(q)] for a in range(q)],dtype=np.int16)
    N=A[:,0].copy()
    I=N.copy()
    for a in range(q):
        N[a]=np.flatnonzero(A[a]==0)[0]
        if a:
            I[a]=np.flatnonzero(M[a]==1)[0]
    return q,A,M,N,I

def predicted(t,p,field_data):
    q,A,M,N,I=field_data
    k=(len(t)-3)//2
    c=Counter(t)
    z=c.get(0,0)
    b=len(t)-z
    ker=0
    for a in range(min(k,z)+1):
        d=k-a
        ker+=comb(z,a)*sum(mult for (j,l),mult in strings(b,p) if j+l-1==d)
    extra=0
    vals=sorted(c)
    for choices in product(*(strings(c[a],p) for a in vals)):
        J=sum(j for (j,l),w in choices)
        d=k-J
        if d<0: continue
        active=[(a,l-1) for a,((j,l),w) in zip(vals,choices) if l>1]
        long=[i for i,(a,L) in enumerate(active) if L==p-1]
        x=0
        if not long:
            assert sum(L for a,L in active)==2*d+3
            if d==0 and len(active)==3 and all(L==1 for a,L in active):
                a,b,c0=(a for a,L in active)
                x=int(A[A[a,b],c0]==0 and A[A[M[a,b],M[a,c0]],M[b,c0]]==0)
        elif d>=p-3:
            i=long[0]
            a,L=active[i]
            B=[L for j,(b,L) in enumerate(active) if j!=i]
            C=sum(B)
            if d==p-3:
                x=int(a!=0 and C==0)
            elif a==0:
                x=int(C==1)
            else:
                h=int(B==[1] or B==[1,1])
                x=h+int(C<=p-2)
        w=1
        for _,w0 in choices:w*=w0
        extra+=w*x
    return ker,extra

@lru_cache(None)
def shape(n):
    k=(n-3)//2
    mons=[sum(1<<i for i in c) for c in combinations(range(n),k)]
    rows=[sum(1<<i for i in c) for c in combinations(range(n),k+3)]
    triples=[sum(1<<i for i in c) for c in combinations(range(n),3)]
    lookup={t:j for j,t in enumerate(triples)}
    inds=np.full((len(rows),len(mons)),len(triples),dtype=np.int32)
    col={m:j for j,m in enumerate(mons)}
    for i,r in enumerate(rows):
        for tr,j in lookup.items():
            if r&tr==tr: inds[i,col[r^tr]]=j
    return mons,triples,inds

def exact(t,p,fd,extension=False):
    q,A,M,N,I=fd
    mons,triples,inds=shape(len(t))
    v1=[];v2=[]
    for tr in triples:
        a,b,c=(t[i] for i in range(len(t)) if tr>>i&1)
        v1.append(A[A[a,b],c]);v2.append(A[A[M[a,b],M[a,c]],M[b,c]])
    # Both actual matrices have a common nonzero factor 2.
    v1.append(0);v2.append(0)
    mat=np.vstack([np.asarray(v1,dtype=np.int16)[inds],np.asarray(v2,dtype=np.int16)[inds]])
    r=0
    for j in range(mat.shape[1]):
        nz=np.flatnonzero(mat[r:,j])
        if not nz.size:continue
        i=r+int(nz[0]);mat[[r,i]]=mat[[i,r]]
        mat[r,j:]=M[mat[r,j:],I[mat[r,j]]]
        if extension:
            mat[r+1:,j:]=A[mat[r+1:,j:],N[M[mat[r+1:,j,None],mat[r,j:]]]]
        else:
            mat[r+1:,j:]=(mat[r+1:,j:]-mat[r+1:,j,None]*mat[r,j:])%p
        r+=1
    return len(mons)-r

def run():
    rng=random.Random(12122026)
    total=exceptional=0
    for p in (3,5,7,11):
        for ext in (False,True):
            fd=field(p,ext);q,A,M,N,I=fd
            maxn=min(2*p-1,9 if p<=5 or '--large' not in sys.argv else 11)
            for n in range(3,maxn+1,2):
                if not ext and p<=5:
                    profiles=list(combinations_with_replacement(range(q),n))
                else:
                    profiles=[tuple([a]*n) for a in range(min(q,3))]
                    for i in range(60 if n<=9 else 8):
                        vals=rng.sample(range(q),rng.randint(1,min(n,q,6)))
                        profiles.append(tuple(sorted(rng.choices(vals,k=n))))
                    for a in range(1,min(q,5)):
                        for b in range(min(q,3)):
                            for j in range(n+1):
                                profiles.append(tuple(sorted([a]*j+[b]*(n-j))))
                    # Force the short-string cube-root exception when present.
                    omega=next((x for x in range(2,q) if M[M[x,x],x]==1),None)
                    if omega is not None:
                        for a in range(1,min(5,q)):
                            tri=[a,int(M[a,omega]),int(M[M[a,omega],omega])]
                            for b in range(min(q,4)):
                                profiles.append(tuple(sorted(tri+[b]*(n-3))))
                    profiles=sorted(set(profiles))
                    if n>=11: profiles=profiles[::8]
                cnt=exc=0
                for t in profiles:
                    ker,x=predicted(t,p,fd);v=exact(t,p,fd,ext)
                    assert v==ker+x,(p,ext,t,ker,x,v)
                    cnt+=1;exc+=x>0
                total+=cnt;exceptional+=exc
                print(f'p={p}, extension={ext}, n={n}: {cnt} profiles, {exc} extra',flush=True)
    if '--large' in sys.argv:
        p=7;fd=field(p)
        for n in (13,):
            for t in ([1]*n,[1]*11+[2]*2,[0]*12+[1],[1]*6+[2]*6+[4],[1]*7+[2]*4+[4]*2,[1]*9+[2]*3+[4]):
                ker,x=predicted(t,p,fd);v=exact(t,p,fd)
                assert v==ker+x,(t,ker,x,v)
                total+=1;exceptional+=x>0
                print(f'p=7 n=13 {Counter(t)}: ker={ker}, extra={x}',flush=True)
    print(f'PASS {total} exact multiplication matrices, {exceptional} profiles with extra kernel')
if __name__=='__main__': run()
