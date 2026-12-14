"""Independent finite cocycle checks for elementary-by-elementary split targets."""
from itertools import product, combinations
from fractions import Fraction
from math import comb
import random


def rank(M, p):
    M = [list(row) for row in M]
    r = 0
    if not M: return 0
    for j in range(len(M[0])):
        i = next((i for i in range(r, len(M)) if M[i][j] % p), None)
        if i is None: continue
        M[r], M[i] = M[i], M[r]
        v = pow(M[r][j] % p, -1, p)
        M[r] = [v*x % p for x in M[r]]
        for i in range(r+1, len(M)):
            if M[i][j] % p:
                c = M[i][j]
                M[i] = [(x-c*y) % p for x,y in zip(M[i],M[r])]
        r += 1
        if r == len(M): break
    return r


def eye(a): return [[int(i==j) for j in range(a)] for i in range(a)]
def mul(A,B,p):
    return [[sum(x*y for x,y in zip(row,col)) % p for col in zip(*B)] for row in A]
def add(A,B,p,sign=1): return [[(x+sign*y)%p for x,y in zip(u,v)] for u,v in zip(A,B)]
def power(A,n,p):
    B=eye(len(A))
    for _ in range(n): B=mul(B,A,p)
    return B


def subspaces(p,b):
    for r in range(b+1):
        for piv in combinations(range(b),r):
            free=[(i,j) for i in range(r) for j in range(piv[i]+1,b) if j not in piv]
            for values in product(range(p),repeat=len(free)):
                M=[[int(j==piv[i]) for j in range(b)] for i in range(r)]
                for (i,j),v in zip(free,values): M[i][j]=v
                yield M


def divisors(m):
    for i,x in enumerate(m):
        if x: yield m[:i]+(x-1,)+m[i+1:]


def border(p,h,Q):
    return sum(m not in Q and all(d in Q for d in divisors(m)) for m in product(range(p),repeat=h))


def action(p,h,Q,extra):
    Q=sorted(Q); a=len(Q); I=eye(a)
    N=[[[int(tuple(x+(k==i) for k,x in enumerate(u))==v) for v in Q] for u in Q] for i in range(h)]
    A=[add(I,n,p) for n in N]
    if extra==1: A.append(I)
    if extra==2: A.append(add(I,mul(N[0],N[-1],p),p))
    return A


def constant(p,A,a):
    I=eye(a); c=Fraction(0); tests=0
    for U in subspaces(p,len(A)):
        D=[]; r=len(U)
        for u in U:
            M=I
            for G,k in zip(A,u): M=mul(M,power(G,k,p),p)
            D.append(add(M,I,p,-1))
        if a-rank([row for M in D for row in M],p)!=1: continue
        rows=[]
        for i,M in enumerate(D):
            for row in power(M,p-1,p): rows.append([0]*(i*a)+row+[0]*((r-i-1)*a))
        for i,j in combinations(range(r),2):
            for u,v in zip(D[j],D[i]):
                row=[0]*(r*a); row[i*a:(i+1)*a]=[-x%p for x in u]; row[j*a:(j+1)*a]=v
                rows.append(row)
        z=r*a-rank(rows,p)
        c+=(-1)**r*Fraction(p)**(comb(r,2)-r+z);tests+=1
    return c,tests


def ideals(p,h,cap=None):
    base={(0,)*h}|{tuple(int(i==j) for i in range(h)) for j in range(h)}
    mon=sorted((x for x in product(range(p),repeat=h) if sum(x)>=2),key=lambda x:(sum(x),x))
    def walk(k,R,e):
        yield R.copy()
        if cap is not None and e>=cap:return
        for i in range(k,len(mon)):
            x=mon[i]
            if all(y in R for y in divisors(x)):
                R.add(x);yield from walk(i+1,R,e+1);R.remove(x)
    yield from walk(0,base,0)


def main():
    cases=terms=0
    for p,h,cap in [(2,1,None),(2,2,None),(2,3,3),(3,1,None),(3,2,None),(3,3,3),(5,1,None),(5,2,4)]:
        choices=list(ideals(p,h,cap))
        if len(choices)>30: choices=random.Random(109).sample(choices,30)
        for Q in choices:
            a=len(Q); j=comb(h,2)+(a-h-1)+border(p,h,Q)
            for extra in range(3 if h<=2 else 1):
                A=action(p,h,Q,extra); got,t=constant(p,A,a)
                assert got==((-1)**h*p**j if extra==0 else 0),(p,h,Q,extra,got,j)
                cases+=1; terms+=t
    print('PASS',cases,'split modules,',terms,'nonzero centralizer summands')
    for p,h,cap in [(3,2,None),(3,3,5),(3,4,5),(5,3,6)]:
        mx={}; n=0
        for Q in ideals(p,h,cap):
            v=len(Q)-h-1; gain=v+border(p,h,Q)-comb(h+1,2)
            mx[v]=max(mx.get(v,-999),gain); n+=1
        print('BORDER',p,h,n,sorted(mx.items()))
    assert max(len(Q)-3+border(3,2,Q)+1 for Q in ideals(3,2))==7

if __name__=='__main__':main()
