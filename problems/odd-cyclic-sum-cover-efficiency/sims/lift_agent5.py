from fractions import Fraction as F
from itertools import combinations
from math import gcd,lcm,prod,factorial
import random

SEEDS = [(2,53,(1,3,4,5,16,21,30,35,46,47,48,50)),
         (2,56,(0,1,12,15,22,29,32,43,44,48,50,52)),
         (3,5,tuple(range(5))), (4,7,tuple(range(7)))]

def matmul(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]

def matvec(A,b):
    return [sum(a*x for a,x in zip(row,b)) for row in A]

def inv(A):
    n=len(A)
    W=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        p=next(j for j in range(i,n) if W[j][i]); W[i],W[p]=W[p],W[i]
        d=W[i][i]; W[i]=[x/d for x in W[i]]
        for j in range(n):
            if j!=i:
                d=W[j][i]; W[j]=[x-d*y for x,y in zip(W[j],W[i])]
    return [row[n:] for row in W]

def crt(xs,rs):
    P=prod(rs)
    return sum(x*(P//r)*pow(P//r,-1,r) for x,r in zip(xs,rs))%P

def run(h,w,B):
    m=len(B); assert len(set(B))==m
    subsets=list(combinations(range(1,m+1),h))
    tags={sum(B[j-1] for j in I)%w for I in subsets}
    assert tags==set(range(w))
    c=lcm(2,w,factorial(h-1),*range(1,m+1),
          *(prod(b-a for a,b in combinations(I,2)) for I in subsets))
    q=1+3*c; rs=[q+i*c for i in range(h)]
    assert all(gcd(r,w)==1 for r in rs) and all(gcd(r,s)==1 for r,s in combinations(rs,2))
    E=[]
    for I in subsets:
        M=[[j**i for j in I] for i in range(h)]
        D=[[rs[i]*v for v in row] for i,row in enumerate(M)]
        V=matmul(inv(M),D)
        assert all(v.denominator==1 for row in V for v in row)
        assert matmul(M,V)==D
        C=max(sum(abs(v-q*(i==j)) for j,v in enumerate(row)) for i,row in enumerate(V))
        E.append((I,M,V,C))
    C=max(C for I,M,V,C in E)
    rng=random.Random(20261201); trials=0
    for I,M,V,_ in E:
        W=inv(V)
        for xs in ([0]*h,[r-1 for r in rs])+tuple([rng.randrange(r) for r in rs] for _ in range(20)):
            a=crt([x*pow(I[0]**i,-1,r)%r for i,(x,r) in enumerate(zip(xs,rs))],rs)
            z=[a]+[0]*(h-1)
            t=matvec(W,z); b=[x-y for x,y in zip(z,matvec(V,[v.numerator//v.denominator for v in t]))]
            assert all(v.denominator==1 and -C<=v<=q+C for v in b)
            assert all(int(v)%r==x for v,r,x in zip(matvec(M,b),rs,xs))
            trials+=1
    print(f'h={h} w={w} m={m} strict tags={len(tags)} c={c} C={C} subsets={len(E)} exact lifts={trials} coefficient={F(w,m**h)}')

if __name__=='__main__':
    for seed in SEEDS: run(*seed)
