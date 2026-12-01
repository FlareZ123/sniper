#!/usr/bin/env python3
"""Exact replay of paired cyclic decomposition for horizontal width-three packing.
No external libraries. Shapes a,c are positive integer outer capacities, b a
positive integer middle gamma shape. The combinatorial identity extends to b>0.
"""
from collections import defaultdict
from itertools import product
from math import comb

def words(n,a):
    def go(t,s,p):
        if t==n:
            yield tuple(p);return
        for k in range(s+1):yield from go(t+1,s-k,p+[k])
    yield from go(0,a*(n-1),[])

def weight(l,m,b):
    return comb(l+m,l)*comb(b+l+m-1,b-1)

def good(l,m,k,a,c):
    n=len(l); L=M=0
    for t in range(n):
        M+=m[(k+t)%n];L+=l[(k-1-t)%n]
        if M>c*t or L>a*t:return False
    return True

def direct(R,a,b,c):
    f={(b,c):1}; A=[1]
    for r in range(R):
        g=defaultdict(int)
        for (x,y),w in f.items():
            for i in range(x+1):
                for j in range(y+1):
                    g[b+x-i+j,c+y-j]+=w*comb(i+a-1,a-1)*comb(j+b-1,b-1)
        f=g;A.append(sum(f.values()))
    return [1]+A

def cyclic(B):
    C=[1];I=[0]
    for n in range(1,len(B)):
        C.append(n*B[n]-sum(C[k]*B[n-k] for k in range(1,n)))
        I.append(B[n]-sum(I[k]*B[n-k] for k in range(1,n)))
    return C,I

def replay(n,a,b,c):
    B=I=C=0; cnt=0
    for l,m in product(words(n,a),words(n,c)):
        cuts=[k for k in range(n) if good(l,m,k,a,c)]
        if not cuts:continue
        cnt+=1; w=1
        for x,y in zip(l,m):w*=weight(x,y,b)
        C+=w
        if 0 not in cuts:continue
        B+=w
        if len(cuts)==1:I+=w
        bounds=cuts+[n]
        for s,t in zip(bounds,bounds[1:]):
            assert good(l[s:t],m[s:t],0,a,c)
            assert not any(good(l[s:t],m[s:t],k,a,c) for k in range(1,t-s))
    return B,I,C,cnt

def killed_exact(n,a,b,c):
    if n==1:return 1
    U=a*(n-2)+1;V=c*(n-2)+1
    f={(x,1):sum(weight(l,0,b) for l in range(x+a)) for x in range(1,U+1)}
    for _ in range(n-2):
        g=defaultdict(int)
        for (x,y),w in f.items():
            for i in range(max(1,x-a),U+1):
                l=i-x+a
                for j in range(1,min(V,y+c)+1):
                    m=y+c-j
                    g[i,j]+=w*weight(l,m,b)
        f=g
    return sum(f.get((1,y),0)*sum(weight(0,m,b) for m in range(y+c)) for y in range(1,V+1))

def differences(X,p,q):
    D=[x*q**n for n,x in enumerate(X)]; checks=0
    while D:
        assert min(D)>=0
        checks+=len(D)
        D=[p*D[i]-D[i+1] for i in range(len(D)-1)]
    return checks

if __name__=='__main__':
    checks=words_checked=0
    for a,b,c,N in [(1,1,1,5),(1,2,1,5),(1,3,1,5),(2,1,1,4),(1,2,2,4),(2,2,2,4),(3,2,1,4)]:
        B=direct(N-1,a,b,c);C,I=cyclic(B)
        for n in range(1,N+1):
            x,y,z,k=replay(n,a,b,c);assert (x,y,z)==(B[n],I[n],C[n])
            checks+=1;words_checked+=k
    print('PASS cyclic comparisons',checks,'cyclic good words',words_checked)
    kernels=0
    for a,b,c in [(1,1,1),(1,3,1),(2,1,1),(1,2,3),(2,2,2)]:
        B=direct(5,a,b,c)
        for n in range(1,7):
            assert killed_exact(n,a,b,c)==B[n]
            kernels+=1
    print('PASS killed-kernel comparisons',kernels)
    tests=0
    for a,b,c in [(1,1,1),(1,2,1),(1,3,1),(1,4,1),(2,1,1),(2,2,1),(2,1,2),(2,2,2),(3,2,1)]:
        B=direct(12,a,b,c);C,I=cyclic(B);d=a+b+c;p=d**d;q=a**a*b**b*c**c
        tests+=differences(C,p,q)+differences(I[1:],p,q)
    print('PASS bounded compact tests',tests)
