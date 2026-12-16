#!/usr/bin/env python3
"""Literal d=2 checks for the odd-prime class-three witnesses."""
from itertools import product

def count(p,e,extra):
    n=p if extra else 1
    E=list(product(range(p),range(p),range(p),range(p),range(n)))
    idx={a:i for i,a in enumerate(E)}
    def mul(a,b):
        x,y,z,t,k=a;X,Y,Z,T,K=b
        # sigma=I+D, D(x,y,z)=(y,z,0); central amalgam carry.
        return ((x+X+t*Y+t*(t-1)//2*Z+(k+K)//n)%p,
                (y+Y+t*Z)%p,(z+Z)%p,(t+T)%p,(k+K)%n)
    # extra=False => k=K=0 so carry vanishes.
    M=[[idx[mul(a,b)] for b in E] for a in E]
    inv=[row.index(0) for row in M]
    def powr(x,k):
        a=0
        for _ in range(k):a=M[a][x]
        return a
    def comm(x,y):return M[M[M[inv[x]][inv[y]]][x]][y]
    R=[x for x in range(len(E)) if powr(x,p**e)==0]
    tot=0
    for x in R:
        for y in R:
            c=comm(x,y)
            if M[c][x]==M[x][c] and M[c][y]==M[y][c] and powr(c,p**e)==0:
                tot+=1
    X=p**2
    expected=X**2*((p+1)*X-p)
    assert tot==expected,(p,e,extra,tot,expected)
    print('p,e,extra',p,e,extra,'order',len(E),'Hom',tot,'PASS')

if __name__=='__main__':
    count(3,2,False)
    count(3,1,True)
    count(5,1,False)
