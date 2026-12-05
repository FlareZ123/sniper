from collections import Counter
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial, prod
from functools import lru_cache

# P(h,p) as sparse coefficient dictionary.
def add(A,B,s=1):
    C=A.copy()
    for key,v in B.items(): C[key]=C.get(key,0)+s*v
    return {k:v for k,v in C.items() if v}
def mul(A,B):
    C=Counter()
    for (u,v),x in A.items():
        for (i,j),y in B.items(): C[u+i,v+j]+=x*y
    return {k:v for k,v in C.items() if v}
@lru_cache(None)
def power_sum(L,shift):
    if L==0:return {(0,0):2}
    if L==1:return {(1,0):1,**({(0,0):shift} if shift else {})}
    return add(mul(power_sum(1,shift),power_sum(L-1,shift)),mul({(0,1):1},power_sum(L-2,shift)),-1)
def T(u,v,a,b):
    d=a+b-2*v
    if v>min(a,b) or u<d:return F(0)
    return F((-1)**(u-d)*comb(u,d)*comb(d,a-v),u-d+1)
def ps(L,h,p):
    A,B=2,h
    if L==0:return A
    for _ in range(1,L): A,B=B,h*B-p*A
    return B

def polyq(k,l,m,nu):
    if m==0:return F(tuple(sorted(nu))==tuple(sorted((k,l))))
    a,b=k-m,l-m
    P={(0,0):1}
    for L in nu:P=mul(P,add(power_sum(L,1),power_sum(L,0),-1))
    D=comb(a+m-1,m-1)*comb(b+m-1,m-1)*prod(nu)*prod(factorial(c) for c in Counter(nu).values())
    return F(m,D)*sum((c*T(u,v,a,b) for (u,v),c in P.items()),F(0))

@lru_cache(None)
def lagrange(d):
    rows=[]
    for i in range(d+1):
        c=[1]; den=1
        for j in range(d+1):
            if i==j:continue
            e=[0]*(len(c)+1)
            for k,x in enumerate(c):e[k]-=j*x;e[k+1]+=x
            c=e;den*=i-j
        rows.append(tuple(F(x,den) for x in c))
    return tuple(rows)
@lru_cache(None)
def weights(a,b,B,C):
    H,P=lagrange(B),lagrange(C)
    # W_{ij} is the universal functional applied to tensor basis.
    return tuple(tuple(sum((x*y*T(u,v,a,b) for u,x in enumerate(row) for v,y in enumerate(col) if x and y),F(0)) for col in P) for row in H)
def gridq(k,l,m,nu):
    if m==0:return F(tuple(sorted(nu))==tuple(sorted((k,l))))
    a,b=k-m,l-m; B=sum(nu)-len(nu); C=B//2
    D=comb(a+m-1,m-1)*comb(b+m-1,m-1)*prod(nu)*prod(factorial(c) for c in Counter(nu).values())
    return F(m,D)*sum((w*prod(ps(L,i+1,j)-ps(L,i,j) for L in nu) for i,row in enumerate(weights(a,b,B,C)) for j,w in enumerate(row) if w),F(0))

def parts(N,lo=1):
    if N==0:yield ()
    for x in range(lo,N+1):
        for y in parts(N-x,x):yield (x,)+y

def cycles(A,N):
    for q in permutations(A[1:]):
        c=(A[0],)+q;s=list(range(N))
        for x,y in zip(c,c[1:]+c[:1]):s[x]=y
        yield s

def typ(p):
    s=set(range(len(p)));ans=[]
    while s:
        i=min(s);j=i;l=0
        while j in s:s.remove(j);l+=1;j=p[j]
        ans.append(l)
    return tuple(sorted(ans))

def brute(k,l,m):
    N=k+l-m;A=list(range(k));B=list(range(k-m,N));res=Counter()
    for x in cycles(A,N):
        for y in cycles(B,N):res[typ([x[j] for j in y])]+=1
    return res,factorial(k-1)*factorial(l-1)

if __name__=='__main__':
    instances=cases=pairs=0
    for k in range(2,7):
        for l in range(2,k+1):
            for m in range(l+1):
                d,n=brute(k,l,m);pairs+=n;instances+=1
                for nu in parts(k+l-m):
                    q=F(d[nu],n);p=polyq(k,l,m,nu);g=gridq(k,l,m,nu)
                    assert q==p==g,(k,l,m,nu,q,p,g)
                    cases+=1
    print('PASS',instances,'overlap instances;',cases,'partition probabilities;',pairs,'ordered cycle pairs')
    for k,m,nu in [(6,4,(2,)*4),(9,6,(2,)*6),(8,4,(1,11)),(8,4,(2,10)),(8,4,(3,9)),(8,4,(4,8)),(8,4,(5,7)),(8,4,(6,6))]:
        print(k,m,nu,polyq(k,k,m,nu),gridq(k,k,m,nu))
