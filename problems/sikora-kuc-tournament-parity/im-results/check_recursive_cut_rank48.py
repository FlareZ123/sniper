"""Exact small-instance Wick and binary radial checks; numerical recursive bound stress test."""
from itertools import product
from collections import Counter
from fractions import Fraction as F
from math import prod, sqrt
from random import Random

def xor(xs):
    z=0
    for x in xs: z^=x
    return z

def pairs(xs):
    if not xs: yield []; return
    for j in range(1,len(xs)):
        for P in pairs(xs[1:j]+xs[j+1:]): yield [(xs[0],xs[j])]+P

def make_A(n,rng):
    A=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i): A[i][j]=rng.randrange(2); A[j][i]=1-A[i][j]
    return A

def rank(rows):
    piv={}
    for a in rows:
        while a:
            j=a.bit_length()-1
            if j in piv:a^=piv[j]
            else:piv[j]=a;break
    return len(piv)

def direct(A,d,p):
    m=len(A)//2; ans=F(0); N=0
    for P in pairs(list(range(2*m))):
        N+=1
        D=[[xor(A[i][j] for i in x for j in y) if x!=y else 0 for y in P] for x in P]
        for B in product(range(2),repeat=m):
            X=[i for i in range(m) if B[i]];Y=[j for j in range(m) if not B[j]]
            r=rank([sum(D[i][j]<<t for t,j in enumerate(Y)) for i in X])
            ans+=p**len(X)*(1-p)**len(Y)/d**r
    return ans/N

def df(k):return prod(range(1,k,2)) if k%2==0 else 0

def wick(A,d,p):
    n=len(A); ans=F(0)
    for v in product(range(d),repeat=n-1):
        x=(*v,xor(v));a=[xor(x[j] for j in range(n) if A[j][i]) for i in range(n)]
        for B in product(*[(0,1) if u==0 else (0,) for u in x]):
            C=Counter((d+a[i]) if B[i] else x[i] for i in range(n))
            if any(k%2 for k in C.values()):continue
            j=sum(B)//2
            ans+=(p/d)**(n//2-j)*(1-p)**j*prod(df(k) for k in C.values())
    return ans/df(n)

def value(A,gs,hs):
    n=len(A);d=len(gs[0]);ans=0
    H=[[(-1)**((u&v).bit_count()) for v in range(d)] for u in range(d)]
    D=[[sum(H[u][v]*hs[i][v] for v in range(d)) for u in range(d)] for i in range(n)]
    for v in product(range(d),repeat=n-1):
        x=(*v,xor(v));a=[xor(x[j] for j in range(n) if A[j][i]) for i in range(n)]
        ans+=prod(gs[i][x[i]]+(D[i][a[i]] if x[i]==0 else 0) for i in range(n))
    return ans

def majorant(g,h):
    if len(g)==1:return abs(g[0])+abs(h[0])
    e=len(g)//2
    a=majorant(g[:e],[h[i]+h[e+i] for i in range(e)])
    b=majorant(g[:e],[h[i]-h[e+i] for i in range(e)])
    c=sum(abs(x) for x in g[e:])
    return (a+b)/2+sqrt(((a-b)/2)**2+c*c)

def binary_poly(A,gs,hs):
    n=len(A); ans=0
    for B in product(range(2),repeat=n):
        H=[i for i in range(n) if B[i]]; rr,ii=1,0
        for i in H:
            v=hs[i][1];b=gs[i][1]*(-1)**sum(A[i][j] for j in H)
            rr,ii=rr*v-ii*b,rr*b+ii*v
        ans+=rr*prod(gs[i][0]+hs[i][0] for i in range(n) if not B[i])
    return ans

if __name__=='__main__':
    R=Random(480129);W=B=V=0
    for q,n,reps in [(1,2,4),(1,4,8),(2,4,8),(3,4,3),(1,6,3)]:
        d=2**q
        for _ in range(reps):
            A=make_A(n,R)
            for p in (F(1,2),F(1,3),F(1,5),F(0)):
                assert direct(A,d,p)==wick(A,d,p);W+=1
    for n in range(1,9):
        for _ in range(30):
            A=make_A(n,R);gs=[[R.randrange(-3,4) for _ in range(2)] for i in range(n)];hs=[[R.randrange(-3,4) for _ in range(2)] for i in range(n)]
            assert value(A,gs,hs)==binary_poly(A,gs,hs);B+=1
    for d,n,reps in [(2,8,50),(4,5,50),(8,4,50),(16,3,20)]:
        for _ in range(reps):
            A=make_A(n,R);gs=[[R.randrange(-5,6) for _ in range(d)] for i in range(n)];hs=[[R.randrange(-5,6) for _ in range(d)] for i in range(n)]
            M=prod(majorant(g,h) for g,h in zip(gs,hs)); angular=prod(sqrt((d+1)*(sum(a*a for a in g)+sum(a*a for a in h))) for g,h in zip(gs,hs))
            assert abs(value(A,gs,hs))<=M+1e-8*max(1,M)
            assert M<=angular+1e-8*max(1,angular)
            V+=1
    print('PASS exact Wick:',W,'exact binary:',B,'numerical majorant:',V)
