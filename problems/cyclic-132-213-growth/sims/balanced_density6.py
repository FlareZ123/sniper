#!/usr/bin/env python3
"""Independent exact finite diagnostics for central surgery and balanced density.
The manuscript's interval proof and four-preimage argument cover all n.
"""
from collections import Counter

def comps(n):
    if n==0: yield ()
    else:
        for a in range(1,n+1):
            for q in comps(n-a): yield (a,)+q

def perm(p):
    h=sum(p);z=[]
    for a in p:z.extend(range(h-a,h));h-=a
    return tuple(z)

def cycles(p):
    seen=set();c=0
    for x in range(len(p)):
        if x in seen:continue
        c+=1
        while x not in seen:seen.add(x);x=p[x]
    return c

def split(p):
    n=sum(p);s=0
    for i,a in enumerate(p):
        if 2*(s+a)==n:return None
        if 2*(s+a)>n:return p[:i],a,p[i+1:]
        s+=a
    raise AssertionError(p)

def central(p):
    t=split(p)
    if t is None:return p,0
    L,a,R=t;l,r=sum(L),sum(R)
    if l==r:return None,0
    if l>r:
        q,U=central(p[::-1]);return q[::-1],U
    d=r-l;U=a-d;u=a%d;v=d-u
    assert 0<d<a and v>0
    q=L+((u,) if u else ())+ (v,)+R
    assert sum(q)==sum(p)-U and sum(q)==2*r and split(q) is None
    orig=perm(p);surv=list(range(r))+list(range(l+a,sum(p)))
    inv={x:j for j,x in enumerate(surv)};out=[]
    for x in surv:
        y=orig[x]
        while y not in inv:y=orig[y]
        out.append(inv[y])
    assert tuple(out)==perm(q),(p,q,out,perm(q))
    return q,U

def CR(p):return (2,)+p[-2::-1]+(1,)

def main():
    diagnostic=0;C=Counter();A=Counter();B=Counter();fib=Counter()
    for n in range(2,19):
        for p in comps(n):
            q,U=central(p)
            if q is None:
                if n>1: assert cycles(perm(p))>1
            else:
                assert cycles(perm(p))==cycles(perm(q))
                diagnostic+=1
            if n%2 or cycles(perm(p))!=1:continue
            C[n]+=1
            if p[-1]!=1:continue
            A[n]+=1
            if U==0:
                B[n]+=1;z=CR(p)
                assert sum(z)==n+2 and z[-1]==1 and split(z) is None and cycles(perm(z))==1
            else:
                assert U>0 and U%2==0 and q[-1]==1 and split(q) is None
                fib[q,U]+=1
                assert fib[q,U]<=4
    assert 10*3**6*2<5**6
    for n in sorted(A):
        assert A[n]<=B[n]+4*sum(B[m] for m in range(2,n,2))
        if n>2:assert B[n]>=B[n-2]
        print(n,C[n],A[n],B[n])
    print('central cycle-surgery diagnostics:',diagnostic,'max fixed-gap fiber:',max(fib.values()),'PASS')
if __name__=='__main__':main()
