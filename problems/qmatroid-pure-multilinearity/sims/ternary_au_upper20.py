#!/usr/bin/env python3
"""Independent exact upper-width check for balanced ternary AU.
Polynomial arithmetic uses coefficient tuples (not digit-integer multiplication).
All RREF spaces are generated as kernels of reduced parity-check matrices,
so the enumeration is independent of the manuscript's generator pivots.
"""
from itertools import combinations, product, permutations

def trim(a):
    a=list(a)
    while a and not a[-1]: a.pop()
    return tuple(a)

def coeff(n):
    a=[]
    while n: a.append(n%3); n//=3
    return tuple(a)

def add(a,b):
    return trim([( (a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0))%3 for i in range(max(len(a),len(b)))])

def scale(s,a): return trim([s*x%3 for x in a])
def mul(a,b):
    if not a or not b: return ()
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%3
    return trim(c)

def rem(a,b):
    while len(a)>=len(b):
        k=len(a)-len(b); a=add(a,(0,)*k+scale(-a[-1]*b[-1],b))
    return a

def dot(x,y):
    s=()
    for a,b in zip(x,y):s=add(s,scale(a,b))
    return s

# Generate each 3-dimensional ground space as orthogonal complement of a
# unique 3-row RREF matrix, not by the author generator-RREF convention.
def annihilator_bases():
    for piv in combinations(range(6),3):
        free=[j for j in range(6) if j not in piv]
        entries=[(i,j) for i in range(3) for j in free if j>piv[i]]
        for v in product(range(3),repeat=len(entries)):
            h=[[0]*6 for _ in range(3)]
            for i,j in enumerate(piv):h[i][j]=1
            for (i,j),x in zip(entries,v):h[i][j]=x
            g=[]
            for j in free:
                x=[0]*6; x[j]=1
                for i,k in enumerate(piv):x[k]=-h[i][j]%3
                g.append(x)
            yield g

G=tuple(map(tuple,[[coeff(x) for x in row] for row in [[1,0,3,0,550,1628],[0,1,9,0,1627,1414],[0,0,0,1,3,9]]]))
perms=[(p,(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))) for p in permutations(range(3))]

def determinant(a):
    s=()
    for p,sgn in perms:s=add(s,scale(sgn,mul(mul(a[0][p[0]],a[1][p[1]]),a[2][p[2]])))
    return s

def irreducible(f):
    # Every monic irreducible factor of a reducible f can be chosen monic
    # of degree <= deg(f)//2. Test all monic trial factors, including t.
    return all(rem(f,tuple(v)+(1,)) for d in range(1,(len(f)-1)//2+1) for v in product(range(3),repeat=d))

if __name__=='__main__':
    count=zeros=0; ds=set(); X=[[1,0,0,0,0,0],[0,1,0,0,0,0],[0,0,1,0,0,0]]
    for B in annihilator_bases():
        count+=1
        image=[[dot(x,g) for x in B] for g in G]
        det=determinant(image)
        assert (not det)==(B==X)
        if det:ds.add(det)
        else:zeros+=1
    assert count==33880 and zeros==1
    # Different bases of a given 3-space can change determinant sign, hence
    # the number of literal polynomials can differ from generator-RREF count.
    maxdeg=max(map(len,ds))-1
    assert maxdeg==12
    print('spaces',count,'zeros',zeros,'distinct',len(ds),'maxdegree',maxdeg)
    for m,n in enumerate([2198,6613,19759,59068,177158,531452],7):
        f=coeff(n);assert len(f)==m+1 and f[-1]==1 and irreducible(f)
        assert all(rem(d,f) for d in ds)
        print('degree',m,'modulus',n,'PASS')
