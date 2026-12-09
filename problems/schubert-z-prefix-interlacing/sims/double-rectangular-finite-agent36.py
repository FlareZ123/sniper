#!/usr/bin/env python3
"""Double-rectangle coefficient replay and exact finite-symbol/pair tests."""
import math
import random


def rising(k,c):
    return math.prod(range(k,k+c))


def p(n,c,A,B,k):
    v=math.factorial(c)*sum(math.comb(n+j,j)*rising(k,j)*rising(k+j+2,c-j)
                            for j in range(c+1))
    C=B*(B+1)//2+A*B
    q=(A+B)*(n+c-1)*(2*k+c)+B*(n-2*k)*(2*k+c)+C*(-k*k+(2*n-3)*k+c*(n-2))
    return v+rising(n+1,c-2)*rising(k,c)*q


def sym(m,f):
    v=[f(k) for k in range(m+1)]
    out=[]
    for j in range(m+1):
        out.append(math.comb(m,j)*v[0])
        v=[b-a for a,b in zip(v,v[1:])]
    while len(out)>1 and not out[-1]:
        out.pop()
    return out


def rem(a,b):
    # Positive scaling at every pseudo-division step preserves remainder sign.
    a=list(a); b=list(b)
    while a and len(a)>=len(b):
        d=len(a)-len(b);q=a[-1];lead=b[-1];sgn=1 if lead>0 else -1
        a=[v*abs(lead) for v in a]
        for j,v in enumerate(b):
            a[d+j]-=sgn*q*v
        while a and not a[-1]:
            a.pop()
        if a:
            g=math.gcd(*a);a=[v//g for v in a]
    return a


def interlace(a,b):
    if a[-1]<0:a=[-v for v in a]
    if b[-1]<0:b=[-v for v in b]
    while b:
        if a[-1]<=0 or b[-1]<=0 or len(b)!=len(a)-1:return False
        a,b=b,[-v for v in rem(a,b)]
    return len(a)==1


def rr(a):
    if a[-1]<0:a=[-v for v in a]
    if len(a)==1:return True
    return interlace(a,[j*a[j] for j in range(1,len(a))])


def direct(n,c,A,B):
    widths=[c+A+B,c+B]+[c]*(n-3)
    d={(0,0,widths[0]+1):1}
    for i in range(1,n+1):
        e={}
        for (h,k,col),v in d.items():
            for j,l in [(h,k),(h+1,k),(h-1,k+1)]:
                if j<0 or j>n-i:continue
                e[j,l,col]=e.get((j,l,col),0)+v
                if i<n and j>0:
                    for q in range(1,min(col-1,widths[i-1])+1):
                        e[j,l,q]=e.get((j,l,q),0)+v
        d=e
    return [sum(v for (h,k,col),v in d.items() if h==0 and k==j)
            for j in range(n//2+1)]


def formula(n,c,A,B):
    out=[]
    for k in range(n//2+1):
        num=math.factorial(n)*p(n,c,A,B,k)
        den=math.factorial(c)*math.factorial(n-2*k)*math.factorial(k)*math.factorial(k+c+1)
        assert num%den==0
        out.append(num//den)
    return out


def bs(m,f):
    return [math.comb(m,k)*f(k) for k in range(m+1)]


def div1(a):
    if len(a)<2:return None
    b=[a[0]]
    for x in a[1:-1]:b.append(x-b[-1])
    return b if b[-1]==a[-1] else None


def cancel(E,O):
    while (e:=div1(E)) is not None and (o:=div1(O)) is not None:
        E,O=e,o
    return E,O


def pair(n,c,A,B):
    if n%2==0:
        m=n//2
        E=bs(m,lambda k:(n+1-2*k)*p(n,c,A,B,k))
        O=bs(m,lambda k:p(n+1,c,A,B,k))
        E,O=cancel(E,O)
        R=rem(E,O)
        return len(R)==len(O)-1 and R[-1]>0 and interlace(O,R)
    m=(n+1)//2
    E=bs(m,lambda k:p(n+1,c,A,B,k))
    O=bs(m-1,lambda k:p(n,c,A,B,k))
    E,O=cancel(E,O)
    return interlace(E,O)


if __name__=='__main__':
    checks=0
    for n in range(3,16):
        for c in range(2,7):
            for A,B in [(0,0),(1,0),(0,1),(2,3)]:
                x=direct(n,c,A,B);y=formula(n,c,A,B)
                assert x==y,(n,c,A,B,x,y)
                checks+=len(x)
    print('Exact DP coefficient checks:',checks)
    rng=random.Random(36)
    for _ in range(1000):
        c=rng.randrange(2,31);n=rng.randrange(3,121)
        A=rng.choice([0,1,10,100,10**6]);B=rng.choice([1,2,10,100,10**6])
        assert rr(sym(n//2,lambda k:p(n,c,A,B,k))), (n,c,A,B)
    print('Exact supplementary finite-symbol checks: 1000 PASS')
    rng=random.Random(36)
    for _ in range(1000):
        c=rng.randrange(2,31);n=rng.randrange(3,121)
        A=rng.choice([0,1,10,100,10**6]);B=rng.choice([1,2,10,100,10**6])
        assert pair(n,c,A,B),(n,c,A,B)
    print('Exploratory finite-pair checks: 1000 PASS (not an all-parameter proof)')
