"""Exact omitted-degree polynomial census. No third-party deps."""
from itertools import combinations, product
from math import prod, factorial, comb, gcd

def poly(dist,h):
    r=len(dist)
    arr=[prod(a-j for a in dist) for j in range(r+1)]
    cf=[0]*(r+1)
    for s in range(r+1):
        num=arr[0]
        assert num%factorial(s)==0
        cf[r-s]=num//factorial(s)*prod(range(h,h+s))
        arr=[a-b for a,b in zip(arr,arr[1:])]
    return cf

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def gcdmod(a,b,p):
    a=trim([x%p for x in a]); b=trim([x%p for x in b])
    while b:
        q=pow(b[-1],-1,p)
        while len(a)>=len(b):
            c=a[-1]*q%p; t=len(a)-len(b)
            for i,bi in enumerate(b): a[t+i]=(a[t+i]-c*bi)%p
            trim(a)
        a,b=b,a
    return a

def deriv(a): return [i*a[i] for i in range(1,len(a))]
def highmult(cf,p):
    g=gcdmod(cf,deriv(cf),p)
    if len(g)<2:return False
    return len(gcdmod(g,deriv(deriv(cf)),p))>1

def all_prefixes(d):
    for m in range(d):
        h=d-m
        for r in range(3,m+1):
            for dist in combinations(range(1,m+1),r):
                yield m,dist,poly(dist,h)

def primitive(a):
    g=gcd(*a)
    assert g>0
    return [x//g for x in a]

def check_formula():
    count=0
    for d in range(1,10):
        for k in range(1,d+1):
            for S in combinations(range(d),k):
                M=S[-1]; h=d-M; dist=[M-t for t in range(M) if t not in S]; r=len(dist)
                R=poly(dist,h)
                rhs=[0]*(r+1)
                for j,v in enumerate(R):
                    for l in range(j+1):rhs[r-j+l]+=v*comb(j,l)
                lhs=[0]*(r+1)
                ends=(0,)+tuple(m+1 for m in S)
                base=sum(ends[:-1])
                for e in product(*(range(ends[i],ends[i+1]) for i in range(k))):
                    c=prod(comb(d,j) for j in e)*prod(e[j]-e[i] for j in range(k) for i in range(j))
                    lhs[sum(e)-base]+=c
                assert primitive(lhs)==primitive(rhs),(d,S,lhs,rhs)
                count+=1
    assert count==1013
    print('direct Wronskian block expansions',count,'PASS')

def check_family():
    for e in (-1,1):
        P=lambda n:n*(3*n+e)//2
        for n in range(3,1001):
            a,b,c=P(n),P(n-1),P(n-2);h=b-2
            assert a>b>c>0 and h>0
            q=h*(h+1)*(h+2)
            assert poly([a,b,c],h)==[q,3*q,3*q,q]
    print('pentagonal family 1996 instances PASS')

if __name__=='__main__':
    check_formula();check_family()
    n=0; hits1=[];hits2=[]
    for d in range(1,16):
        for m,dist,cf in all_prefixes(d):
            n+=1
            if highmult(cf,65521):
                hits1.append((d,m,dist,cf))
                if highmult(cf,65519):
                    hits2.append((d,m,dist,cf))
        print('d',d,'prefixes',n,'p1',len(hits1),'p2',len(hits2),flush=True)
    expected=[(15,12,(1,5,12),[60,180,180,60])]
    assert n==63019 and hits1==hits2==expected
    print('unique survivor',hits2,'PASS')
