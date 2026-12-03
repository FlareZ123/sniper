from fractions import Fraction as F
from math import factorial, prod, comb
from functools import lru_cache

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
@lru_cache(None)
def coord(t,r):
    return tuple(sum(x*y for x,y in zip(row,col(t,r))) for row in I)

L=1018710
mult=(309085,391524,981785,682570,483735,336560,1)
def types(N):
    return sorted([('D',r) for r in range(4,N+1)]+[('E',r) for r in (6,7,8) if r<=N],key=lambda t:(t[1],t[0]))

if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 100
    assert 4<=N<=150
    for r in range(1,151):
        assert all(x.denominator==1 for x in coord('A',r))
    for t in types(150):
        c=coord(*t); assert all((L*x).denominator==1 for x in c)
        v=[int(L*x)%L for x in c]
        assert all((x-m*v[-1])%L==0 for x,m in zip(v,mult))
    T=types(N)
    print(N,L,len(T))
    for t,r in T: print(r,int(L*coord(t,r)[-1])%L)
