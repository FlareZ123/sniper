#!/usr/bin/env python3
"""Exact standard-library regressions for sign evaluations and color padding."""
from collections import Counter
from itertools import combinations_with_replacement, product
from functools import reduce
from math import gcd, comb

def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return tuple(c)
def join(a,b):
    c=add(a,b);return (c[0]-1,)+c[1:]
def conv(P,Q,op):
    R=Counter()
    for a,x in P.items():
        for b,y in Q.items():R[op(a,b)]+=x*y
    return R
def check(P,n,eta,covered):
    a=max(map(len,P))-1
    S=T=0
    for p,m in P.items():
        k=p[1] if len(p)>1 else 0
        val=sum((-1)**i*x for i,x in enumerate(p))
        top=p[a] if len(p)>a else 0
        S+=m*(-1 if (k+val-1)%2 else 1)
        T+=m*(-1 if (k+top)%2 else 1)
    assert sum(P.values())==2**n
    assert S==2**eta,(n,S,eta)
    assert (T!=0)==covered,(n,T,covered)
    if T:assert abs(T)&(abs(T)-1)==0
    return a
def census(N=9):
    leaf=(Counter({(1,):1,(1,1):1}),1,1,True)
    connected={1:[(leaf,leaf)]};count=1;zero=0
    for n in range(2,N+1):
        vals=[(m,A,B) for m in range(1,n) for A,B in connected[m]]
        def rec(rem,i,children):
            if rem==0:
                yield children;return
            for j in range(i,len(vals)):
                m,A,B=vals[j]
                if m>rem:break
                yield from rec(rem-m,j,children+[(A,B)])
        connected[n]=[]
        for ch in rec(n,0,[]):
            assert len(ch)>=2
            A=[x for x,y in ch];B=[y for x,y in ch]
            P=reduce(lambda x,y:conv(x,y,mul),(x[0] for x in A))
            Q=reduce(lambda x,y:conv(x,y,join),(x[0] for x in B))
            eP=sum(x[1] for x in A)-len(A)+1;eQ=sum(x[1] for x in B)
            cP=all(x[3] for x in A);cQ=all(x[3] and x[2]==max(y[2] for y in B) for x in B)
            aP=check(P,n,eP,cP);aQ=check(Q,n,eQ,cQ)
            assert aP==sum(x[2] for x in A) and aQ==max(x[2] for x in B)
            connected[n].append(((Q,eQ,aQ,cQ),(P,eP,aP,cP)))
            count+=2;zero+=(not cP)+(not cQ)
        print('order',n,'types',2*len(connected[n]),flush=True)
    print('cograph sign census:',count,'types;',zero,'top-parity zeros')
def comps(k,r):
    if r==1:
        yield (k,);return
    for x in range(k+1):
        for y in comps(k-x,r-1):yield (x,)+y
def subs(a):
    z=1
    for x in a:z|=z<<x
    return z
def color_check():
    cnt=0
    for r in range(2,5):
        k=2**r-2
        opts=list(comps(k,r))
        for a in combinations_with_replacement(range(1,8),r):
            n=sum(a)+k;inter=(1<<(n+1))-1
            for x in opts:
                inter &= subs([i+j for i,j in zip(a,x)])
                if inter==(1|(1<<n)):break
            assert inter==(1|(1<<n)),(a,k,inter)
            cnt+=1
    print('isolate-coloring allocations:',cnt,'base size profiles')
def content_check():
    cnt=0
    for r in range(1,8):
        y=(1,)+tuple(comb(r,j) for j in range(1,r+1))
        for a,b in product(range(2,12),repeat=2):
            I=(1,a+b,a*b)
            p=mul((0,)+y[1:],I)
            assert reduce(gcd,p)==1
            cnt+=1
    print('primitive lateral differences:',cnt)
if __name__=='__main__':
    census();color_check();content_check()
