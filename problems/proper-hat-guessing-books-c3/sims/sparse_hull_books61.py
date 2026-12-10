#!/usr/bin/env python3
# Exact arbitrary-precision sparse envelope certificate for proper book constants.
from functools import lru_cache
import sys
@lru_cache(None)
def block(d,n):
    assert d>=2 and n>=1
    lo,hi=1,2
    while hi**d<=n:lo,hi=hi,hi*2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**d<=n:lo=m
        else:hi=m
    b=lo;v=b**d;t=0
    while t+1<d and v//b*(b+1)<=n:v=v//b*(b+1);t+=1
    return v,v//b,t*(v//(b+1))+(d-t)*(v//b)
@lru_cache(None)
def f(d,n):
    assert n>=0 and d>=1
    if n==0:return 0
    if d==1:return 1
    v,u,p=block(d,n)
    return p+f(d-1,n-v)
def g(d,n):return n-f(d,n)
@lru_cache(None)
def hull(d,A,B):
    # Exact upper envelope of integer g_d; full closed blocks need only endpoints.
    assert 0<=A<=B
    if A==B:return ((A,g(d,A)),)
    if d==1:return ((A,g(d,A)),(B,g(d,B)))
    pts=[]
    if A==0:pts.append((0,0));A=1
    x=A
    while x<=B:
        v,u,p=block(d,x);y=min(B,v+u)
        if x==v and y==v+u:pts.extend([(x,g(d,x)),(y,g(d,y))])
        else:pts.extend((v+t,v-p+z) for t,z in hull(d-1,x-v,y-v))
        if y==B:break
        x=y
    h=[]
    for x,y in pts:
        if h and h[-1][0]==x:
            assert h[-1][1]==y;continue
        while len(h)>1 and (h[-1][1]-h[-2][1])*(x-h[-1][0])<=(y-h[-1][1])*(h[-1][0]-h[-2][0]):h.pop()
        h.append((x,y))
    return tuple(h)
def line_bound(h,r,E0,E1):
    best=None
    lines=[(0,max(y for x,y in h),1,0)]
    lines.extend((x,y,X-x,Y-y) for (x,y),(X,Y) in zip(h,h[1:]))
    for x,y,d,n in lines:
        v=r*y*d+n*((E1 if n>=0 else E0)-r*x)
        if best is None or v*best[2]<best[4]*d:best=(x,y,d,n,v)
    return best
def exclusion(d,A,B,line,budget):
    if A>B:return True
    x,y,den,num,_=line
    return all((y-z)*den+num*(t-x)>budget for t,z in hull(d,A,B))
def cert(k):
    L=1+sum(j**j for j in range(1,k));K=k**(k-1);T=k*K+L;N=T+k*k-2*k;d=k-1
    D=K//(2*k*k); lo=K-D;hi=K+D;small=L+L//8
    S=K//(k**3);H=L//5
    assert lo>K-k**(k-3) and lo>K-k**(k-2)
    assert (k-1)*hi+2*small<T and (k+1)*lo>N
    nodes=pruned=accepted=0;minM=K;maxM=K
    def go(a,A,B):
        nonlocal nodes,pruned,accepted,minM,maxM
        if A>B:return
        nodes+=1;r=a-1
        E0=max(r*L,T-B);E1=min(r*B,N-A)
        if E0>E1:pruned+=1;return
        line=line_bound(hull(d,L,B),r,E0,E1)
        x,y,den,num,up=line
        budget=up-den*(f(d,A)+1)
        if budget<0:pruned+=1;return
        if a==k+1 and lo<=A<=B<=hi and budget<=den*S and k*(B+budget//den)-T+small<=H:
            if exclusion(d,small+1,min(B,lo-1),line,budget) and exclusion(d,hi+1,B,line,budget):
                accepted+=1;minM=min(minM,A);maxM=max(maxM,B);return
        if A==B:
            raise AssertionError(('unclosed maximum',k,a,A,budget//den,'bounds',lo,hi,small,S,H))
        m=(A+B)//2;go(a,A,m);go(a,m+1,B)
    for a in range(k+1,N//L+1):
        go(a,max(L,(T+a-1)//a),N-(a-1)*L)
    cap=(small+H)//k;cut=L//(2*k)
    assert k*(cut-1)+cap<L and cap<lo and cut>=1
    cutnodes=0;minex=None
    def check(a,b,c,e):
        nonlocal cutnodes,minex
        cutnodes+=1
        low=f(d,a-e)+f(d-1,c)-f(d,b)
        if low>S:minex=low if minex is None else min(minex,low);return
        if a==b and c==e:raise AssertionError(('cut fails',k,a,c,low,S))
        if b-a>=e-c:
            m=(a+b)//2;check(a,m,c,e);check(m+1,b,c,e)
        else:
            m=(c+e)//2;check(a,b,c,m);check(a,b,m+1,e)
    check(lo,hi,cut,cap)
    print('PASS',k,'C',T+k*k,'M',minM,maxM,'nodes',nodes,'pruned',pruned,'accepted',accepted,'cutnodes',cutnodes,'minex',minex,'S',S,'H',H,flush=True)
    return T+k*k
if __name__=='__main__':
    for k in map(int,sys.argv[1:] or ['6','7','8','9','10']):
        cert(k)
        block.cache_clear();f.cache_clear();hull.cache_clear()
