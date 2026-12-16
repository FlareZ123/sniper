from fractions import Fraction as F
from math import factorial, prod, comb, lcm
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
T=sorted([('D',r) for r in range(4,49)]+[('E',r) for r in (6,7,8)],key=lambda t:(t[1],t[0]))
C=[tuple(sum(x*y for x,y in zip(row,col(*t))) for row in I) for t in T]
L=lcm(*(x.denominator for c in C for x in c))
V=[tuple(int(x*L)%L for x in c) for c in C]
seen={}; best=49; witness=None; count=0

def gen(b,i0=0,st=(),v=(0,)*7):
    if b==0:
        yield st,v; return
    for i in range(i0,len(T)):
        r=T[i][1]
        if r>b: break
        yield from gen(b-r,i,st+(i,),tuple((x+y)%L for x,y in zip(v,V[i])))

for m in range(49):
    for st,v in gen(m):
        count+=1
        if v in seen:
            m0,st0=seen[v]
            if m+m0<best: best=m+m0; witness=(tuple(T[i] for i in st),tuple(T[i] for i in st0))
        else: seen[v]=(m,st)
print('denominator',L,'multisets',count,'residues',len(seen),'minimum combined rank',best,'witness',witness)
assert best==48
