#!/usr/bin/env python3
"""Exact Gaussian formulas and independent literal subgroup/orbit checks."""
from functools import lru_cache
from fractions import Fraction
from itertools import product

@lru_cache(None)
def gauss(n,k):
    if k<0 or k>n: return 0
    if k==0 or k==n: return 1
    return gauss(n-1,k-1)+2**k*gauss(n-1,k)

def moment(r,u):
    return sum(gauss(r,t)*2**(u*(r-t)) for t in range(r+1))

def pair(m,r,kind):
    """|Phi|=2, polar rank 2m. kind=+1,-1,0 (nonzero radical q)."""
    N=sum(gauss(2*m+r,k) for k in range(2*m+r+1))
    s=1; K=L=N
    for u in range(m+1):
        if u:
            j=m-u+1
            z=2**(2*j)-1 if kind==0 else 2**(2*j-1)+kind*2**(j-1)-1
            assert s*z%(2**u-1)==0
            s=s*z//(2**u-1)
        R=r-(kind==0)
        assert R>=0
        A=sum(gauss(R,t)*2**(u*(R-t)+t) for t in range(R+1))
        K+=s*A; L+=s*A*2**u
    return K,L

def base_pair(a,b,epsilon,r):
    """a,b in {1,2}: quotient C_(2^a) x C_(2^b); a<=b.
    a=1: x^2=z^epsilon; b=2: y^4=1, y^2 independent.
    a=b=2: both independent. a=b=1 uses D8 or Q8 separately.
    """
    T=[moment(r,u) for u in range(3)]
    A=[sum(gauss(r,t)*2**(u*(r-t)+t) for t in range(r+1)) for u in range(3)]
    if (a,b)==(2,2):
        N=T[0]+9*T[1]+5*T[2]
        return N+A[0]+12*A[1]+10*A[2], N+A[0]+18*A[1]+16*A[2]
    if (a,b)==(1,2):
        delta=1-epsilon
        N=T[0]+5*T[1]+2*T[2]
        return N+A[0]+(4+2*delta)*A[1]+2*delta*A[2], N+A[0]+(6+4*delta)*A[1]+4*delta*A[2]
    raise ValueError((a,b))

def literal(a,b,ex,ey,r):
    # (a,b) quotient exponents; wrap carries produce z^ex,z^ey.
    M,N,E=2**a,2**b,2**r
    el=list(product(range(M),range(N),range(2),range(E)))
    ix={x:i for i,x in enumerate(el)}; order=len(el)
    def mul(g,h):
        x,y,z,t=g; X,Y,Z,T=h
        return ((x+X)%M,(y+Y)%N,(z+Z+(y%2)*(X%2)+ex*((x+X)//M)+ey*((y+Y)//N))%2,t^T)
    tab=[[ix[mul(g,h)] for h in el] for g in el]
    inv=[row.index(0) for row in tab]
    x=ix[(1,0,0,0)]; y=ix[(0,1,0,0)]
    # full subgroup enumeration by adjoining a representative of every right coset.
    seen={1:()}; todo=[1]
    for mask in todo:
        H=[i for i in range(order) if mask>>i&1]
        covered=mask
        for g in range(1,order):
            if covered>>g&1: continue
            for h in H: covered |= 1<<tab[h][g]
            gens=seen[mask]+(g,)
            K=mask; queue=H[:]
            for k in queue:
                for s in gens:
                    j=tab[k][s]
                    if not (K>>j&1): K|=1<<j;queue.append(j)
            if K not in seen: seen[K]=gens;todo.append(K)
    # conjugation by x,y generates the entire inner action.
    conj=[[tab[tab[inv[g]][h]][g] for h in range(order)] for g in (x,y)]
    unvisited=set(seen); classes=0
    while unvisited:
        H=unvisited.pop();classes+=1; q=[H]
        for K in q:
            for perm in conj:
                L=sum(1<<perm[h] for h in range(order) if K>>h&1)
                if L in unvisited: unvisited.remove(L);q.append(L)
    return classes,len(seen)

if __name__=='__main__':
    checks=0
    for m in range(1,13):
        for r in range(31):
            for kind in (1,-1,0):
                if kind==0 and r==0: continue
                K,L=pair(m,r,kind); assert 3*K>2*L;checks+=1
    for r in range(31):
        D=Fraction(*pair(1,r,1));Q=Fraction(*pair(1,r,-1))
        F=Fraction(*base_pair(1,2,0,r));H=Fraction(*base_pair(1,2,1,r));G=Fraction(*base_pair(2,2,0,r))
        assert F<D<=Fraction(4,5)<H and F<G and Q==1
        assert (F>Fraction(2,3))==(r<=2)
        assert (G>Fraction(2,3))==(r<=4)
        if r:
            for a,b in [(D,Fraction(*pair(1,r-1,1))),(F,Fraction(*base_pair(1,2,0,r-1))),(H,Fraction(*base_pair(1,2,1,r-1))),(G,Fraction(*base_pair(2,2,0,r-1)))]: assert a<b
        for u in range(5):
            assert moment(r+1,u)==2**u*moment(r,u)+moment(r,u+1)
            assert moment(r,u+2)==2**(r+u+1)*moment(r,u)-(2**(u+1)-1)*moment(r,u+1)
        checks+=1
    count=0
    for a,b,ex,ey,R in [(1,1,0,0,3),(1,1,1,1,3),(1,2,0,0,3),(1,2,1,0,3),(2,2,0,0,2)]:
        for r in range(R+1):
            expected=pair(1,r,1 if ex==0 else -1) if b==1 else base_pair(a,b,ex,r)
            got=literal(a,b,ex,ey,r);assert got==expected,(a,b,ex,ey,r,got,expected)
            print((a,b,ex,ey,r),got, Fraction(*got),flush=True);count+=1
    print('PASS',checks,'symbolic parameter checks,',count,'literal subgroup enumerations')
