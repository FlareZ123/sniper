from fractions import Fraction as F
from math import comb,prod,factorial,lcm,gcd
from functools import lru_cache
from collections import defaultdict
@lru_cache(None)
def frame(t,r,k=6):
    if t=='A':
        return [prod(range(r+2-2*j,r+2))//factorial(j) if 2*j<=r+1 else 0 for j in range(k+1)]
    if t=='D':
        a=frame('A',r-1,k)
        return [sum(a[i]*2**i*comb(i,j-i) for i in range((j+1)//2,j+1)) for j in range(k+1)]
    t0,r0,roots={6:('A',5,72),7:('D',6,126),8:('E',7,240)}[r]
    a=frame(t0,r0,k-1)
    assert all(roots*a[j-1]%j==0 for j in range(1,k+1))
    return [1]+[roots*a[j-1]//j for j in range(1,k+1)]

def col(t,r):
    a=frame(t,r); c=[0]*7
    for j in range(1,7): c[j]=j*a[j]-sum(c[i]*a[j-i] for i in range(1,j))
    return [r]+c[1:]

P=[col('A',r) for r in range(1,8)]
B=[[F(P[j][i]) for j in range(7)]+[F(i==j) for j in range(7)] for i in range(7)]
for j in range(7):
    k=next(i for i in range(j,7) if B[i][j]); B[j],B[k]=B[k],B[j]
    d=B[j][j]; B[j]=[x/d for x in B[j]]
    for i in range(7):
        if i!=j:
            d=B[i][j]; B[i]=[x-d*y for x,y in zip(B[i],B[j])]
I=[b[7:] for b in B]
def C(t,r): return tuple(sum(x*y for x,y in zip(row,col(t,r))) for row in I)
N=149
T=[('D',r) for r in range(4,N+1)]+[('E',r) for r in (6,7,8)]
V=[C(*t) for t in T];L=lcm(*(x.denominator for v in V for x in v));a=int(V[0][-1]*L)%L
assert L==1018710 and gcd(a,L)==1
G=[int(x*L)*pow(a,-1,L)%L for x in V[0]]
Z=[int(v[-1]*L)%L for v in V]
assert all(all(int(x*L)%L==g*z%L for x,g in zip(v,G)) for z,v in zip(Z,V))
assert all(t[1]*(L//gcd(z,L))>N for t,z in zip(T,Z))
by=defaultdict(list)
for i,t in enumerate(T):
    for k in range(1,N//t[1]+1): by[k*Z[i]%L].append((i,k))
rels=[]
for i,t in enumerate(T):
    for k in range(1,N//t[1]+1):
        z=k*Z[i]%L
        for sig in [-1,1]:
            for j,l in by[-sig*z%L]:
                if i>=j or (sig==1 and k*t[1]+l*T[j][1]>N):continue
                rels.append((i,k,j,sig*l))
assert len(rels)==7
# Verify A pivot integer coordinates at all possible ranks from the actual frame formulas.
for r in range(1,N+1):
    v=C('A',r)
    w=tuple(int(i==r) for i in range(1,8)) if r<=7 else tuple((-1)**(7-i)*comb(r,i)*comb(r-i-1,7-i) for i in range(1,8))
    assert v==w
# Generate C++ constants from exact rational arithmetic; stdin protocol: N, count, then (p,n,7 target coords).
print(N,len(rels))
for i,k,j,l in rels:
    b=tuple(-(k*x+l*y) for x,y in zip(V[i],V[j]));assert all(x.denominator==1 for x in b)
    rp=k*T[i][1]+max(l,0)*T[j][1];rn=max(-l,0)*T[j][1]
    p,n=N-rp,N-rn
    print(p,n,*map(int,b))
    import sys
    print('case',T[i],k,T[j],l,'A budgets',p,n,'target',b,file=sys.stderr)
