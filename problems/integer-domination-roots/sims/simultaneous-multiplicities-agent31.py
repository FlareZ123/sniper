#!/usr/bin/env python3
"""Independent exact checks for simultaneous-multiplicities-agent31.md.
Requires SymPy. The theorem is analytic; these are finite identity regressions.
"""
import itertools
import sympy as sp
x=sp.symbols('x')

def graph_masks(n, edges):
    nb=[1<<i for i in range(n)]
    for i,j in edges:
        nb[i]|=1<<j; nb[j]|=1<<i
    return nb

def polynomial_states(n, edges, root):
    nb=graph_masks(n,edges); full=(1<<n)-1
    p=[[0]*(n+1) for _ in range(3)]
    for mask in range(1<<n):
        cov=0
        for i in range(n):
            if mask>>i&1: cov|=nb[i]
        if cov|(1<<root)!=full: continue
        j=0 if mask>>root&1 else 1 if cov>>root&1 else 2
        p[j][mask.bit_count()]+=1
    return sp.Matrix([sum(c*x**i for i,c in enumerate(row)) for row in p])

def edges(s): return [tuple(map(int,v)) for v in s.split()]

S=polynomial_states(5,edges('02 03 04 12 13'),4)
M=polynomial_states(8,edges('03 04 05 13 14 15 23 26 67'),7)
assert S.subs(x,-1)==sp.Matrix([-2,1,2])
assert M.subs(x,-1)==sp.Matrix([2,1,-2])
assert sp.gcd_list(list(S))==x**2
assert sp.gcd_list(list(M))==x**3
assert S.applyfunc(sp.factor)==sp.Matrix([x**2*(x**3+4*x**2+6*x+1),x**2*(x**2+3*x+3),x**2*(x+3)])
assert M.applyfunc(sp.factor)==sp.Matrix([x**3*(x+2)*(x**4+5*x**3+11*x**2+10*x+1),x**3*(x**4+6*x**3+15*x**2+18*x+7),x**3*(x+2)*(x*x+3*x+4)])

# Enumerate the R graft, treating the identified input weight exactly once.
nb=graph_masks(7,edges('03 04 05 06 13 15 16 23 24')); inp,out=2,4
G=sp.zeros(3)
for mask in range(1<<7):
    cov=0
    for i in range(7):
        if mask>>i&1: cov|=nb[i]
    if cov|(1<<out)|(1<<inp)!=127: continue
    row=0 if mask>>out&1 else 1 if cov>>out&1 else 2
    if mask>>inp&1: G[row,0]+=x**(mask.bit_count()-1)
    else:
        G[row,1]+=x**mask.bit_count()
        if cov>>inp&1: G[row,2]+=x**mask.bit_count()
assert G.subs(x,-1)==sp.Matrix([[-1,0,0],[2,1,0],[0,0,-1]])
assert sp.expand(G[1,2]-x*x*(x+1)**3)==0

P=sp.Matrix([[x,x,x],[1,0,0],[0,1,0]])
v=sp.Matrix([x,0,1]); D=sp.Matrix([[1,1,0]]); T=sp.Matrix([[1,1,1]])
assert sp.factor(P.det())==x
assert sp.factor(sp.Matrix.hstack(v,P*v,P**2*v).det())==x*x*(x+1)
assert sp.factor(sp.Matrix.vstack(D,D*P,D*P**2).det())==-x*(x+1)
assert sp.factor(sp.Matrix.vstack(T,T*P,T*P**2).det())==-1
assert sp.expand(P.charpoly().as_expr()- (sp.Symbol('lambda')**3-x*sp.Symbol('lambda')**2-x*sp.Symbol('lambda')-x))==0
E=sp.Matrix([[0,0,0],[0,0,-1],[0,0,1]])
assert E*E==E
ell=sp.Matrix([0,-1,1]); lines=[P**i*ell for i in range(3)]
assert sp.factor(sp.Matrix.hstack(*lines).det()) in (x,-x)
rows=[(sp.Matrix([[0,0,1]])*P**(-i)).applyfunc(sp.factor) for i in range(3)]
assert sp.factor(sp.Matrix.vstack(*rows).det()) in (1/x**2,-1/x**2)
EE=[P**i*E*P**(-i) for i in range(3)]
assert (EE[0]*lines[1]+lines[0]).applyfunc(sp.simplify)==sp.zeros(3,1)
assert (EE[1]*lines[2]+lines[1]).applyfunc(sp.simplify)==sp.zeros(3,1)
assert (EE[2]*lines[0]+(1+1/x)*lines[2]).applyfunc(sp.simplify)==sp.zeros(3,1)
assert P.subs(x,-1)**4*sp.Matrix([2,3,-2])==sp.Matrix([2,3,-2])

# Exact span regressions for the eight-step preparation, no numerical rank.
span_tests=0
for a in (-2,-4,-6,2,3):
    pp=P.subs(x,a)
    for coords in itertools.product(range(-1,2),repeat=3):
        if coords==(0,0,0): continue
        basis=[sp.Matrix(coords)]
        for step in range(6):
            pb=[pp*w for w in basis]
            basis=sp.Matrix.hstack(*(pb+[E*w for w in pb])).columnspace()
        assert len(basis)==3
        span_tests+=1

# Compare pendant recurrence with direct path subset enumeration for n<=12;
# check the exact low-degree leading coefficients through k=80 by truncated DP.
state=v
for n in range(1,13):
    assert state.applyfunc(sp.expand)==polynomial_states(n,[(i,i+1) for i in range(n-1)],0)
    state=(P*state).applyfunc(sp.expand)
state=([0,1],[0],[1])
for n in range(1,241):
    A,B,C=state
    if n%3==0:
        k=n//3
        def coeff(poly,i):return poly[i] if i<len(poly) else 0
        assert all(coeff(A,i)+coeff(B,i)+coeff(C,i)==0 for i in range(k))
        assert coeff(A,k)+coeff(B,k)==1
        assert coeff(A,k)+coeff(B,k)+coeff(C,k)==k+1
    lim=1+max(map(len,state))
    state=([0]+[sum(poly[i] if i<len(poly) else 0 for poly in state) for i in range(lim-1)],A,B)

# Check star identities and the infinite-order guard formula symbolically.
for m in range(2,9):
    star=[(0,j) for j in range(1,m+1)]
    aa,bb,cc=polynomial_states(m+1,star,1)
    y=1+x
    assert sp.expand(aa+bb-x*y**m-x**m)==0
    assert sp.expand(aa+bb+cc-x*y**m-x**(m-1)*y)==0
    assert sp.expand(bb+cc-x*y**(m-1)-x**(m-1))==0
    aa,bb,cc=polynomial_states(m+1,star,0)
    assert sp.expand(aa-x*y**m)==0 and bb==x**m and cc==0
print('PASS: symbolic gadget states and R transfer, cyclic determinants, conjugate projections,',span_tests,'exact preparation spans, 12 direct path states, 80 leading coefficients, 14 rooted-star states.')
