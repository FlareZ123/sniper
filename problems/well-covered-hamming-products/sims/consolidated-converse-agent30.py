#!/usr/bin/env python3
"""Exact finite certificates for the consolidated arbitrary-alphabet Hamming converse."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import isqrt

@lru_cache(None)
def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))
@lru_cache(None)
def power(p,n):
    b=p
    while b<n:b*=p
    return b

def prime_intervals():
    N=500000
    s=bytearray(b'\x01')*(N+1)
    s[:2]=b'\x00\x00'
    for p in range(2,isqrt(N)+1):
        if s[p]:s[p*p::p]=b'\x00'*((N-p*p)//p+1)
    P=[p for p in range(37,N+1) if s[p]]
    assert P[0]==37
    C=[(p,q) for p,q in zip(P,P[1:]) if p<=396738]
    assert C[-1][1]>396738 and len(C)==33597
    assert all(20*q<=23*p for p,q in C)

def rank_certificate(A,D):
    S=D-A+1;m=S+1
    if 2*S>=3*A:return False
    for l in range(D,max(A,3*S//2,m-1),-1):
        if prime(l):
            h=l-m
            if h>=0 and (h+2)*l*A<=1+2**(h+1)*D:return True
    return False

def quotient_bound(A,D):
    n=(D-A+11)//4 if A>=16 else (D-A+7)//3
    for l in range(D//2,max(A-1,n-1),-1):
        if prime(l):
            h=l-n
            if (h+2)*l*A<=1+2**h*D:return True
    return False

@lru_cache(None)
def partitions(s,lo,hi):
    if s==0:return ((),)
    return tuple((v,)+r for v in range(lo,min(hi,s)+1)
                 for r in partitions(s-v,v,hi))

QPS=((2,2),(3,3),(4,2),(5,5),(7,7),(8,2),(9,3),(11,11),(13,13))
def groups(a,q):
    b=a[:-1].count(2);rest=[v for v in a[:-1] if v!=2]
    k=q.bit_length()-1
    if any(v>q for v in rest):return
    def rec(rem,i,cur):
        if i==1:
            yield sorted(cur+[2]*rem+rest);return
        for j in range(rem//i+1):
            yield from rec(rem-j*i,i-1,cur+[2**i]*j)
    yield from rec(b,k,[])

def systematic(a,D):
    A=a[-1];Q=D+1
    for q,p in QPS:
        if not a[-2]<=q<=A:continue
        for G in groups(a,q):
            g=len(G);B=power(p,max(q,g))
            while B<=Q:
                if all(B*v<=1+2**(B-g+i-1)*D for i,v in enumerate(G,1)):
                    return True
                B*=p
    return False

def grouped(a):
    A=a[-1];G=[]
    for v in range(2,A+1):
        c=a[:-1].count(v);k=1
        while v**(k+1)<=A:k+=1
        G.extend([v**k]*(c//k))
        if c%k:G.append(v**(c%k))
    return tuple(sorted(G))+(A,)

def sysfast(a,D):
    A=a[-1];G=grouped(a)
    for T in (a,G):
        for q,p in QPS:
            if T[-2]<=q<=A:
                B=power(p,max(q,len(T)-1))
                while B<=D+1:
                    if all(B*v<=1+2**(B-len(T)+i)*D for i,v in enumerate(T[:-1],1)):
                        return True
                    B*=p
    return False

def quotient(a,D):
    m,A=len(a),a[-1]
    return any(prime(l) and all((l-m+i+1)*l*v<=1+2**(l-m+i-1)*D
               for i,v in enumerate(a,1)) for l in range(max(A,m),D//2+1))

def moment_palette(a,D,l):
    m=len(a)
    return all((l-m+i+1)*l*v<=1+2**(l-m+i)*D for i,v in enumerate(a,1))

def moment_find(a,D):
    m,A=len(a),a[-1];cs=[]
    for k,target in ((2,A),(3,2*A)):
        for ix in combinations(range(m),k):
            for ds in product(*(range(1,a[i]) for i in ix)):
                if sum(ds)==target:cs.append((ix,ds))
    for l in range(D,max(A,m-1),-1):
        if not prime(l) or not moment_palette(a,D,l):continue
        order=list(reversed(range(m)));step={i:k for k,i in enumerate(order)}
        by=[[] for _ in a]
        for ix,ds in cs:
            last=max(ix,key=step.get);k=ix.index(last)
            by[last].append((pow(ds[k],-1,l),[(i,d) for i,d in zip(ix,ds) if i!=last]))
        u=[-1]*m;nodes=0
        def dfs(k,used):
            nonlocal nodes
            nodes+=1
            if nodes>5000:return False
            if k==m:return True
            i=order[k];bad=used.copy()
            for inv,terms in by[i]:bad.add(-inv*sum(u[j]*d for j,d in terms)%l)
            for v in sorted(set(range(l))-bad):
                u[i]=v
                if dfs(k+1,used|{v}):return True
            return False
        if dfs(0,set()):
            assert all(0<=v<l for v in u) and len(set(u))==m
            assert prime(l) and l>A and l<=D and moment_palette(a,D,l)
            assert all(sum(u[i]*d for i,d in zip(ix,ds))%l for ix,ds in cs)
            return len(cs)
    return None

def larger(a,D,M):
    m,A,Q=len(a),a[-1],D+1
    for p in (2,3,5,7,11,13,17,19,23,29,31):
        C=power(p,A);B=power(p,max(C,m))
        if B<=2*D and M*min(Q,B)>C*B:return True
    return False
def simple_syndrome(a,D):
    A=a[-1];m=len(a);P=power(2,A)
    for p in (2,3,5,7):
        M=power(p,max(p*A,2*P))
        if sum(v%p==0 for v in a)>=(M-1)//(p-1) and power(p,max(m,M))<=2*D:
            assert larger(a,D,M)
            return True
    return False
def uncompressed(a,D):
    m,A,Q=len(a),a[-1],D+1
    for p in (2,3,5,7):
        M=power(p,A)
        while M<=2*D:
            E=power(p,max(m,M));L=(M-1)//(p-1)
            if E<=Q and sum(v%p==0 for v in a)>=L and larger(a,D,M):return True
            M*=p
    return False

def ternary():
    # Two remaining small prefixes; explicit first/second tag vectors.
    tags={
      (2,2,2,3,3):((4,5,3,0,1,2,3,0,1,2,3,4,2,4,5,3,0,1,1,2,0,4,5,6),
                   (3,4,6,1,3,0,0,1,2,2,4,3,2,5,1,0,2,4,4,3,5,5,0,1)),
      (2,2,2,2,3):((0,3,1,0,4,1,2,3,5,2,3,1,0,4,5,0),
                   (3,1,2,0,0,3,4,2,4,2,3,1,1,4,0,3))}
    count=0;direct=0;residual=set()
    for b in range(7):
        for c in range(1,4):
            a=(2,)*b+(3,)*c;D=b+2*c
            if len(a)<3 or D<5:continue
            count+=1
            if systematic(a,D):direct+=1;continue
            residual.add(a);T=tags[a]
            W=[w+((-sum(w))%3,) for w in product(*(range(v) for v in a[:-1]))]
            assert len(W)==len(T[0])==len(T[1])<=1+4*D
            for k,t in enumerate(T,1):
                assert min(t)>=0 and max(t)<1+2**(k-1)*D
                W=[w+(x,) for w,x in zip(W,t)]
                assert all(sum(x!=y for x,y in zip(u,v))>=k+2 for u,v in combinations(W,2))
    assert (count,direct)==(17,15) and residual==set(tags)

def region(A):
    # A=5..7, D<=110, at most 14 even and 12 multiples of 3.
    for b in range(15):
        for d in range(15-b):
            for f in range(15-b-d if A>=6 else 1):
                for c in range(max(0,13-f)):
                    D0=b+2*c+3*d+5*f
                    for e in range((110-D0)//4+1):
                        D1=D0+4*e
                        for h in range((110-D1)//6+1 if A==7 else 1):
                            counts=(b,c,d,e,f,h)
                            if counts[A-2]==0:continue
                            D=D1+6*h
                            if D<2*A-1 or sum(counts)<3:continue
                            a=tuple(v for v,k in zip(range(2,8),counts) for _ in range(k))
                            assert a[-1]==A and sum(v-1 for v in a)==D and D<=110
                            yield a,D

def small_alphabets():
    ternary()
    expected={
      5:({'compressed':22273,'systematic':7704,'quotient':252,'uncompressed':69,'grouped moment':57,'moment':1},3645),
      6:({'quotient':71782,'systematic':17108,'uncompressed':433,'grouped moment':179},10268),
      7:({'systematic':557683,'compressed':141726,'quotient':20600,'uncompressed':377,'grouped moment':85},5892)}
    for A in (5,6,7):
        C=Counter();checks=0
        for a,D in region(A):
            G=grouped(a)
            if simple_syndrome(a,D):C['compressed']+=1
            elif sysfast(a,D) or systematic(a,D) or systematic(G,D):C['systematic']+=1
            elif quotient(G,D) or quotient(a,D):C['quotient']+=1
            elif uncompressed(a,D):C['uncompressed']+=1
            else:
                v=moment_find(G,D)
                if v is not None:C['grouped moment']+=1;checks+=v
                else:
                    v=moment_find(a,D)
                    if v is None:raise AssertionError((A,D,a,G))
                    C['moment']+=1;checks+=v
        assert C==Counter(expected[A][0]) and checks==expected[A][1]
        print('A=',A,'counts',dict(C),'moment checks',checks,flush=True)

def large_alphabets():
    large=[(A,D) for A in range(16,37) for D in range(2*A-1,111)]
    assert len(large)==1260
    assert all(rank_certificate(A,D) or quotient_bound(A,D) for A,D in large)
    residual={A:[D for D in range(2*A-1,93)
                  if not(rank_certificate(A,D) or quotient_bound(A,D))]
              for A in range(9,16)}
    assert residual=={9:[21,23,24,25,29,30,31,32,33],
                      10:[22,24,25,27,28,30,31,32,33],
                      11:[28,29,30,31,32,33],12:[29,30,31,32,33],
                      13:[32,33],14:[],15:[]}
    total=Counter();methods=Counter()
    for A,Ds in [(8,range(15,30))]+list(residual.items()):
        for D in Ds:
            for part in partitions(D-A+1,1,A-1):
                if len(part)<2:continue
                a=tuple(v+1 for v in part)+(A,);G=grouped(a)
                total[len(part)>=4]+=1
                if systematic(a,D) or systematic(G,D):methods['systematic']+=1
                elif quotient(a,D) or quotient(G,D):methods['quotient']+=1
                else:raise AssertionError((A,D,a,G))
    assert total==Counter({True:19320,False:439})
    assert methods==Counter({'systematic':19045,'quotient':714})
    print('A>=8 residuals',sum(total.values()),dict(methods),flush=True)

if __name__=='__main__':
    prime_intervals();small_alphabets();large_alphabets()
    print('All certificates pass.',flush=True)
