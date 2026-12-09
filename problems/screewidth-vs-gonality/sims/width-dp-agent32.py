#!/usr/bin/env python3
"""Independent exact marked-bag-tree DP for G(k,b,M) with M>(b+1)k.
Enumerates arbitrary rooted tree-cut decompositions, not just stars.
No external dependencies. Python 3.10+.
"""
from functools import lru_cache
from itertools import product

def width_dp(k,b):
    B=b+1
    pairs=tuple((p,q) for p in range(k+1) for q in range(b+1) if p+q)
    def crossing(a,c):
        p,q=a; u,v=c
        return p*u+p*v+q*u
    @lru_cache(None)
    def parts(p,q,lo=0):
        if p==q==0:
            return ((),)
        out=[]
        for z in range(lo,len(pairs)):
            a,c=pairs[z]
            if a<=p and c<=q:
                for tail in parts(p-a,q-c,z):
                    out.append(((a,c),)+tail)
        return tuple(out)
    @lru_cache(None)
    def solve(p,q):
        out=(k-p,b-q)
        link=crossing((p,q),out)
        best=B*p+q+link
        for a,c in product(range(p+1),range(q+1)):
            for kids in parts(p-a,q-c):
                if a+c==0 and len(kids)<2: continue
                node=B*a+c
                for i,x in enumerate(kids):
                    node+=crossing(x,out)
                    node+=sum(crossing(x,y) for y in kids[:i])
                v=max(node,link)
                if v>=best: continue
                for x in kids:
                    v=max(v,solve(*x))
                    if v>=best: break
                best=min(best,v)
        return best
    return solve(k,b)

def candidate(k,b):
    B=b+1;s=k+b
    ans=B*k
    for p in range(1,k//2+1):
        l=p*(s-p)
        for q in range(b+1):
            ans=min(ans,max(B*p+q,B*(k-p)+b-q,l+(k-2*p)*q))
        for r in range(p+1,k+1):
            j,t=divmod(r,p)
            ans=min(ans,max(B*(k-r)+b+j*(j-1)//2*p*p+j*p*t,l))
    return ans

def fast_candidate(k,b):
    B=b+1;s=k+b;ans=B*k
    for p in range(1,k//2+1):
        l=p*(s-p)
        if 2*p==k:
            ans=min(ans,max(B*p+(b+1)//2,l))
        else:
            q0=(B*(k-p)+b-l)//(k-2*p+1)
            for q in (q0,q0+1):
                q=max(0,min(b,q))
                ans=min(ans,max(B*(k-p)+b-q,l+(k-2*p)*q))
        r=max(p+1,min(k,p*((B+p-1)//p)))
        j,t=divmod(r,p)
        ans=min(ans,max(B*(k-r)+b+j*(j-1)//2*p*p+j*p*t,l))
    return ans

def U(s):
    m,u=divmod(s,6)
    if u<=2:return 5*m*m+(u+4)*m+u-1
    return 5*m*m+(2*u+2)*m+u*u//4

if __name__=='__main__':
    count=0
    for k in range(3,10):
        for b in range(1,7):
            a=width_dp(k,b);c=candidate(k,b)
            assert a==c,(k,b,a,c)
            print(k,b,a,flush=True)
            count+=1
    for m in range(1,11):
        assert candidate(4*m,2*m)==5*m*m+3*m
    for s in range(4,101):
        m,u=divmod(s,6);b0=2*m+(u-2)//2
        widths=[]
        for b in range(1,s-2):
            v=candidate(s-b,b)
            assert fast_candidate(s-b,b)==v,(s,b)
            widths.append(v)
        assert max(widths)==U(s)==fast_candidate(s-b0,b0),(s,max(widths),U(s))
    print('PASS: independent rooted-tree DP comparisons:',count,'; special line: 10; exact fixed-s maxima: 97; fast evaluations: 4753')
