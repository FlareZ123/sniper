"""Exact sanity checks for distance-hereditary jet interpolation (Python 3 + SymPy)."""
from itertools import combinations
from sympy import Poly, symbols, invert, expand
x = symbols('x')
y = 1+x

def poly(edges, n, marks=()):
    closed = [1<<i for i in range(n)]
    for i,j in edges:
        closed[i] |= 1<<j
        closed[j] |= 1<<i
    needed = ((1<<n)-1) ^ sum(1<<i for i in marks)
    out = [0]*(n+1)
    covers = [0]*(1<<n)
    for mask in range(1<<n):
        if mask:
            lsb = mask & -mask
            covers[mask] = covers[mask ^ lsb] | closed[lsb.bit_length()-1]
        if covers[mask] & needed == needed:
            out[mask.bit_count()] += 1
    return sum(c*x**i for i,c in enumerate(out))

def part(n, clique):
    return n, list(combinations(range(clique), 2))

def join(parts):
    es = []
    n = 0
    for m,edges in parts:
        es += [(i+n,j+n) for i,j in edges]
        es += [(i,j) for i in range(n) for j in range(n,n+m)]
        n += m
    return n,es

count=0
for j in range(4):
    for cl in (2,3):
        for k in range(3):
            parts=[part(k+2,0),part(1,0),part(1,0),part(j+cl,0)]
            n,es=join(parts)
            n2,es2=join(parts[:-1]+[part(j+cl,cl)])
            assert n==n2
            d=poly(es,n); d2=poly(es2,n2)
            assert expand(d2-d-x*(2*x**j if cl==2 else 3*y*x**j))==0
            assert expand(poly(es2,n2,(0,))-d2-x**(k+1))==0
            count+=1

ring_count=0
for expr in [x+4, (x+2)**2, (x*x+x+1)**2,
             (x*x+3*x+1)*(x+4)**2,
             (x*x+2*x+2)*(x*x+x+1), (x**3+2*x*x+2*x+2)**3,
             (x*x+2*x+2)**2*(x+2)**2]:
    P=Poly(expr,x,domain='ZZ')
    assert P.eval(1)%2
    P2=Poly(P,x,modulus=2)
    inv=Poly(invert(Poly(y,x,modulus=2),P2),x,modulus=2)
    for j in range(P.degree()):
        b=(inv*Poly(x**j,x,modulus=2)).rem(P2)
        B=Poly(sum((int(c)%2)*x**m[0] for m,c in b.terms()),x,domain='ZZ')
        diff=(Poly(x**j,x,domain='ZZ')-3*Poly(y,x,domain='ZZ')*B).rem(P)
        assert all(int(c)%2==0 for c in diff.all_coeffs())
        C=Poly(sum((int(c)//2)*x**m[0] for m,c in diff.terms()),x,domain='ZZ')
        assert (2*C+3*Poly(y,x,domain='ZZ')*B-Poly(x**j,x,domain='ZZ')).rem(P).is_zero
        ring_count+=1

def hub(branches,ell,outgoing):
    n=1+ell; edges=[(0,j) for j in range(1,n)]; marks=[]
    for i,(m,es,R) in enumerate(branches):
        edges += [(u+n,v+n) for u,v in es]
        edges += [(0,r+n) for r in R]
        if i in outgoing: marks += [r+n for r in R]
        n += m
    return n,edges,marks

branches=[(2,[(0,1)],(0,)),(3,[(0,1),(1,2)],(0,)),(3,[(0,1),(0,2)],(1,2))]
hcount=0
for ell in (1,2,3):
    for a in branches:
        for b in branches:
            bs=[a,b]
            n,es,R=hub(bs,ell,{1})
            D=[poly(e,m) for m,e,r in bs]
            T=[poly(e,m,r) for m,e,r in bs]
            assert expand(poly(es,n)-x**ell*D[0]*D[1]-x*y**ell*T[0]*T[1])==0
            assert expand(poly(es,n,R)-x**ell*D[0]*T[1]-x*y**ell*T[0]*T[1])==0
            hcount+=1
print('Exact seed and mark substitutions:',count)
print('Integral basis identities in seven quotient rings:',ring_count)
print('Exact hub/partial-hub identities:',hcount)
