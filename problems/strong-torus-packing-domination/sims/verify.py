from itertools import product
from random import Random

def ceildiv(x,y): return (x+y-1)//y

def balanced(d,m,n):
    L=2*d+1
    a,b=ceildiv(m,L),ceildiv(n,L)
    if n*a<m*b:
        return {(y,x) for x,y in balanced(d,n,m)}
    K=ceildiv(n*a,L)
    return {(i*m*b//K % m,i*n//K % n) for i in range(K)}

def modular(d,k,r):
    L=2*d+1; N=L*L*k-r
    return N,{((j*L*L-L*y)%N,y) for y in range(N) for j in range(k)}

def check(S,m,n,d,p):
    assert len(S)==ceildiv(max(n*ceildiv(m,2*d+1),m*ceildiv(n,2*d+1)),2*d+1),(m,n,d,len(S))
    covered={((x+i)%m,(y+j)%n) for x,y in S for i in range(-d,d+1) for j in range(-d,d+1)}
    assert len(covered)==m*n,(m,n,d,p,len(covered))
    for x,y in S:
        for i,j in product(range(-p,p+1),repeat=2):
            v=((x+i)%m,(y+j)%n)
            if v!=(x,y): assert v not in S,(m,n,d,p,(x,y),v)

def main():
    small=0
    for d in range(1,6):
        L=2*d+1
        for m,n in product(range(L+1,L+22),repeat=2):
            check(balanced(d,m,n),m,n,d,0);small+=1
    rng=Random(20261130);large=0
    for d in range(1,7):
        L=2*d+1
        for _ in range(40):
            m,n=[rng.randrange(L*L+1,2*L*L+2) for _ in range(2)]
            check(balanced(d,m,n),m,n,d,L-2);large+=1
    mod=0
    for d in range(1,5):
        L=2*d+1
        for k,r in product(range(1,4),range(1,L)):
            N,S=modular(d,k,r);check(S,N,N,d,L-2);mod+=1
    print(f'{small} unrestricted balanced, {large} high-packing balanced, {mod} high-packing modular constructions passed.')
if __name__=='__main__':main()
