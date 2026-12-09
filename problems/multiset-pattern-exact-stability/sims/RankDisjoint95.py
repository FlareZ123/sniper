"""Literal checks for rank-disjoint vincular homogeneous-block formulas."""
from collections import Counter
from itertools import groupby, product
from math import comb

def words(cs):
    if not sum(cs):
        yield (); return
    for r,c in enumerate(cs):
        if c:
            ds=list(cs); ds[r]-=1
            yield from ((r,)+w for w in words(tuple(ds)))

def count_runs(w, pi, q):
    d=[1]+[0]*len(pi)
    for r,g in groupby(w):
        z=max(0,len(list(g))-q+1)
        for j in range(len(pi)-1,-1,-1):
            if pi[j]==r: d[j+1]+=z*d[j]
    return d[-1]

def hist(cs, pi, q):
    return Counter(count_runs(w,pi,q) for w in words(tuple(cs)))

def f(t,q): return max(t-q+1,0)
def coeff_G(j,n): return comb(n+j-1,j-1) if n>=0 else 0

def predicted(h,q,i,M):
    ans=coeff_G(h+2,M-(q+i-1))
    if i%2==0: ans-=coeff_G(h+2,M-(q+i//2-1))
    for u in range(M+1):
        for v in range(M-u+1):
            a,b=f(u,q),f(v,q)
            ans+=((a+2*b==i)-(a+b==i))*coeff_G(h+1,M-u-v)
    return ans

checks=0
for q,h,Ms in [(2,1,range(1,8)),(2,2,range(1,5)),(3,1,range(1,5))]:
    for M in Ms:
        a=(2*q,M)+(q,)*h
        b=(2*q,q,M)+(q,)*(h-1)
        A=hist(a,tuple(range(h+2)),q); B=hist(b,tuple(range(h+2)),q)
        for i in range(1,max(max(A),max(B))+2):
            assert A[i]-B[i]==predicted(h,q,i,M),(q,h,M,i,A[i]-B[i],predicted(h,q,i,M))
            checks+=1
print('positive m>=3 exact signed coefficients:',checks)

def hist_binary(cs,q):
    d=Counter()
    for w in words(tuple(cs)):
        seen=[0]*3;n=0
        for r,g in groupby(w):
            z=max(0,len(list(g))-q+1)
            n+=z*sum(seen[:r]);seen[r]+=z
        d[n]+=1
    return d

checks=0
for q in (2,3):
    M=3*q+3
    A=hist_binary((M,q,q),q);B=hist_binary((q,M,q),q)
    for i in range(1,4):
        assert A[i]-B[i]==(q*(q-1) if i==1 else q-1),(q,M,i,A[i],B[i])
        checks+=1
    assert A[0]==B[0]
print('binary exact signed differences:',checks)

def mul(A,B,cap):
    out=Counter()
    for a,c in A.items():
        for b,d in B.items():
            v=tuple(x+y for x,y in zip(a,b))
            if all(x<=y for x,y in zip(v,cap)):out[v]+=c*d
    return {v:c for v,c in out.items() if c}
def add(A,B):
    out=Counter(A);out.update(B)
    return {v:c for v,c in out.items() if c}
def mono(n,r,k,c=1):return {tuple(k if t==r else 0 for t in range(n)):c}
def series_test(pi,q,cap):
    n=len(cap);zero=(0,)*n;one={zero:1}
    U={};V=[]
    for r in range(n):
        V_r={}
        for j in range(0,cap[r]+1,q):
            if j+1<=cap[r]:U=add(U,mono(n,r,j+1))
            if j+q<=cap[r]:
                U=add(U,mono(n,r,j+q,-1));V_r=add(V_r,mono(n,r,j+q))
            if j+q+1<=cap[r]:V_r=add(V_r,mono(n,r,j+q+1,-1))
        V.append(V_r)
    S=one;powU=one
    for _ in range(sum(cap)):
        powU=mul(powU,U,cap);S=add(S,powU)
    Y=[mul(S,x,cap) for x in V]
    powers=[]
    for r in range(n):
        pw=[one]
        for j in range(cap[r]//q):pw.append(mul(pw[-1],Y[r],cap))
        powers.append(pw)
    P={}
    for a in product(*(range(c//q+1) for c in cap)):
        cnt=sum(count_runs(w,pi,1)==0 for w in words(a))
        if not cnt:continue
        M={zero:cnt}
        for r,j in enumerate(a):M=mul(M,powers[r][j],cap)
        P=add(P,M)
    out=mul(S,P,cap)
    count=0
    for a in product(*(range(c+1) for c in cap)):
        actual=sum(count_runs(w,pi,q)==0 for w in words(a))
        assert out.get(a,0)==actual,(pi,q,a,out.get(a,0),actual)
        count+=1
    return count
checks=0
for pi,q,cap in [((0,1),2,(3,3,3)),((0,1,2),2,(3,3,3)),((1,0,2),2,(3,3,3)),((1,3,0,2),2,(2,2,2,2)),((0,1),3,(4,4))]:
    checks+=series_test(pi,q,cap)
print('avoidance substitution coefficient checks:',checks)
