#!/usr/bin/env python3
"""Exact replay: adjacent-repeat proof, independent two-value audit, and Hessian."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from pathlib import Path
import ast, hashlib
import sympy as sp

def canon(w):
    return min(u[k:]+u[:k] for u in (w,w[::-1]) for k in range(len(w)))
def add(out,c,*ps):
    for items in product(*(p.items() for p in ps)):
        words,cs=zip(*items)
        v=c
        for x in cs:v*=x
        out[canon(sum(words,()))]+=v
def adj(p):return {w[::-1]:c for w,c in p.items()}
def mono(*w):return {w:1}
def clean(p):return {w:c for w,c in p.items() if c}
def target(order):
    out=defaultdict(F);m=len(order)
    for i,a in enumerate(order):
        add(out,m-2,mono(*([a]*m)))
        for j,b in enumerate(order):
            if i!=j:add(out,-1,mono(*([a]*(m-1)+[b])))
    add(out,m,mono(*order))
    return clean(out)
def gram(out,M,ps,weights=None):
    assert M==M.T and all(M[:i,:i].det()>0 for i in range(1,M.rows+1))
    for i,p in enumerate(ps):
        for j,q in enumerate(ps):
            c=F(M[i,j])
            if weights is None:add(out,c,adj(p),q)
            else:add(out,c,mono(weights[0]),adj(p),mono(weights[1]),q)
S=[{(1,1):2,(0,1):-1,(1,0):-1},
   {(0,0):2,(1,2):1,(2,1):1,(0,1):-1,(1,0):-1,(0,2):-1,(2,0):-1},
   {(2,2):2,(0,2):-1,(2,0):-1}]
K=[{(i,j):1,(j,i):-1} for i,j in combinations(range(3),2)]
D=[{(1,):1,(0,):-1},{(2,):1,(0,):-1}]
MS=sp.Matrix([[30,-13,-8],[-13,32,-13],[-8,-13,30]])/64
MK=sp.Matrix([[40,2,19],[2,40,-19],[19,-19,32]])/64
MW=sp.Matrix([[5,-4],[-4,5]])/8
rhs=defaultdict(F)
gram(rhs,MS,S);gram(rhs,MK,K);gram(rhs,MW,D,(1,2))
for j,d in enumerate(D,1):
    gram(rhs,sp.Matrix([[sp.Rational(3,8)]]),[d],(0,j))
    gram(rhs,sp.Matrix([[sp.Rational(1,8)]]),[d],(j,j))
assert clean(rhs)==target((0,0,1,2))
print('Adjacent-repeat identity and seven positive definite Gram blocks PASS')

# Read only the literal certificate table, without executing the author's checker.
raw=Path(__file__).with_name('check_suranyi_agent38.py').read_bytes()
assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()=='b4f8903c81c92f0943c2c1e1c1c3e0e6512d8c37'
T=next(ast.literal_eval(n.value) for n in ast.parse(raw).body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='CERTS' for t in n.targets))
for m in (5,6):
    unseen={w for w in product(range(2),repeat=m) if 2<=w.count(0)<=m//2}; reps=[]
    while unseen:
        w=min(unseen);reps.append(''.join(map(str,w)))
        unseen-={u[k:]+u[:k] for u in (w,w[::-1]) for k in range(m)}
    assert set(reps)=={w for w in T if len(w)==m}
for s,terms in T.items():
    rhs=defaultdict(F)
    for kind,i,j,co,num,den in terms:
        c=F(num,den);assert c>0 and kind in ('w','sq','ww')
        k=2 if len(co)==3 else 3
        assert len(co)==2**k-1
        p=dict(zip(product(range(2),repeat=k),(*co,-sum(co))))
        polys=(mono(i),adj(p),p) if kind=='w' else (adj(p),p) if kind=='sq' else (mono(i),adj(p),mono(j),p)
        assert sum(len(next(iter(q))) for q in polys)==len(s)
        add(rhs,c,*polys)
    assert clean(rhs)==target(tuple(map(int,s))),s
assert sum(map(len,T.values()))==42
E={(0,):1,(1,):-1}
rhs=defaultdict(F);add(rhs,2,E,E,E,E);add(rhs,4,mono(0),E,mono(1),E)
assert clean(rhs)==target((0,1,0,1))
K01={(0,1):1,(1,0):-1};add(rhs,2,adj(K01),K01)
assert clean(rhs)==target((0,0,1,1))
print('All 8 independently expanded dihedral certificates, 42 terms; both m=4 identities PASS')

z=sp.symbols('z',positive=True);W=target((0,1,2,3))
def hessian(mi,mj):
    diag=[(int(i!=mi),z*int(i!=mj)) for i in range(4)]
    active=[i for i in range(4) if not(mi==mj==i)]
    H=sp.zeros(len(active));ind={a:i for i,a in enumerate(active)}
    for w,c in W.items():
        for p,q in combinations(range(4),2):
            i,j=w[p],w[q]
            if i not in ind or j not in ind:continue
            v=sum(sp.prod(diag[w[r]][k if r<p or r>q else 1-k] for r in range(4) if r not in (p,q)) for k in range(2))
            if i==j:H[ind[i],ind[i]]+=c*v
            else:H[ind[i],ind[j]]+=c*v/2;H[ind[j],ind[i]]+=c*v/2
    if mi is not None and mi!=mj:H[ind[mi],ind[mi]]+=1/z
    if mj is not None and mi!=mj:H[ind[mj],ind[mj]]+=z**3
    return sp.simplify(H)
specs={
(None,None):[2*(z**2+z+1),4*(z+1)**2*(z**2+1),32*z*(z**2+1)**2,0],
(None,0):[(z-1)**2*(z+2),2*(z-1)**2*(2*z**3+5*z**2+4*z+2),z*(z-1)**2*(2*z**2+5*z+6)*(6*z**2+3*z+4),0],
(0,0):[4*(z**2+z+1),12*(z**2+z+1)**2,0],
(0,1):[(4*z**3-3*z**2+1)/z,4*(z-1)**2*(z**4+z**3-2*z**2+z+1)/z,4*(z-1)**2*(z**2+z+1)*(3*z**4+2*z**3-4*z**2+2*z+3)/z,0],
(0,2):[(4*z**3-3*z**2+1)/z,(12*z**5+7*z**3-6*z**2+3*z+4)/z,4*(z-1)**2*(z+1)**2*(z**2-z+1)*(3*z**2+2*z+3)/z,0]}
for (i,j),minors in specs.items():
    H=hessian(i,j);assert H==H.T
    for k,f in enumerate(minors,1):assert sp.simplify(H[:k,:k].det()-f)==0,(i,j,k)
s,x,y,w=sp.symbols('s x y w',nonnegative=True)
a=[s,s+x,s+x+y,s+x+y+w]
P=sp.Poly(2*sum(v**4 for v in a)-sum(a[i]**3*a[j] for i,j in permutations(range(4),2))+4*sp.prod(a),s,x,y,w)
assert all(c>0 for c in P.coeffs())
assert P.coeff_monomial(y**4)==2 and P.coeff_monomial(w**4)==2 and P.coeff_monomial(s*x**3)==1
print('Five symbolic Hessian principal-minor tables and scalar equality locus PASS')
