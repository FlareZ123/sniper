#!/usr/bin/env python3
"""Exact Agent28 projection determinant and independent Gram/Hessian checks."""
from itertools import permutations, combinations
from collections import Counter
from math import prod
import sympy as s

a,b,c,x,t,h,k=s.symbols('a b c x t h k')
u=2*a*b*(a*a+b*b); v=2*a*c*(a*a+c*c)
w=b*c*(b*b+c*c); q=4*a*a*b*c; K=2*(a**4+b**4+c**4)
L=K-u*x; alpha=v-q*x
D=s.Poly(L**2-L*(alpha+w)+alpha*w*(1-x),x)
assert D.degree()==2
bern=[D.eval(0),D.eval(0)+D.nth(1)/2,D.eval(1)]
assert s.expand(D.as_expr()-((1-x)**2*bern[0]+2*x*(1-x)*bern[1]+x*x*bern[2]))==0
assert s.expand(bern[1]-(bern[0]+(q*K-2*u*K+u*(v+w)-q*w-v*w)/2))==0
for i,p in enumerate(bern):
    stats=[]
    for order in permutations((a,b,c)):
        terms=s.Poly(p.subs(dict(zip(order,(t,t+h,t+h+k))),simultaneous=True),t,h,k).terms()
        assert all(co>=0 for _,co in terms),(i,order,terms)
        stats.append(len(terms))
    print('Bernstein',i,stats)
assert s.factor(bern[0]-(K-v)*(K-w))==0
assert s.factor(bern[2]-(K-u)*(K-u-v-w+q))==0

def can(w):
    return min([w[i:]+w[:i] for i in range(len(w))]+[w[::-1][i:]+w[::-1][:i] for i in range(len(w))])
def add(*ps):
    r=Counter()
    for p in ps:r.update(p)
    return {w:c for w,c in r.items() if c}
def scale(p,c):return {w:c*v for w,v in p.items() if c*v}
def mul(p,q):
    r=Counter()
    for w,a in p.items():
        for v,b in q.items():r[w+v]+=a*b
    return dict(r)
def star(p):return {w[::-1]:c for w,c in p.items()}
def tr(p):
    r=Counter()
    for w,c in p.items():r[can(w)]+=c
    return {w:s.expand(c) for w,c in r.items() if s.expand(c)!=0}
def gram(M,ps,left={'':1},right={'':1}):
    return add(*(scale(mul(mul(mul(left,star(p)),right),q),M[i][j]) for i,p in enumerate(ps) for j,q in enumerate(ps)))
A={'a':1};B={'b':1};C={'c':1}
ss=[{'bb':2,'ab':-1,'ba':-1},{'aa':2,'bc':1,'cb':1,'ab':-1,'ba':-1,'ac':-1,'ca':-1},{'cc':2,'ac':-1,'ca':-1}]
kk=[{'ab':1,'ba':-1},{'ac':1,'ca':-1},{'bc':1,'cb':-1}]
dd=[{'b':1,'a':-1},{'c':1,'a':-1}]
base={'aaaa':2,'bbbb':2,'cccc':2,'aaab':-2,'aaac':-2,'bbba':-2,'ccca':-2,'bbbc':-1,'cccb':-1}
P=add(base,{'aabc':4});R=add(base,{'abac':4})
M1=[[30,-13,-8],[-13,32,-13],[-8,-13,30]];M2=[[40,2,19],[2,40,-19],[19,-19,32]];M3=[[5,-4],[-4,5]]
weighted=lambda l,r,p:gram([[1]],[p],l,r)
W1=add(weighted(A,B,dd[0]),weighted(A,C,dd[1])); W2=add(weighted(B,B,dd[0]),weighted(C,C,dd[1]))
result=add(scale(gram(M1,ss),s.Rational(1,64)),scale(gram(M2,kk),s.Rational(1,64)),scale(gram(M3,dd,B,C),s.Rational(1,8)),scale(W1,s.Rational(3,8)),scale(W2,s.Rational(1,8)))
assert tr(result)==tr(P)
for M in [M1,M2,M3]:
    assert all(s.Matrix(M)[:j,:j].det()>0 for j in range(1,len(M)+1))
N1=[[5,-2,-4],[-2,8,-2],[-4,-2,5]];N2=[[15,-15,6],[-15,15,-6],[6,-6,8]]
result=add(scale(gram(N1,ss),s.Rational(1,16)),scale(gram(N2,kk),s.Rational(1,16)),W1,scale(W2,s.Rational(3,4)))
assert tr(result)==tr(scale(add(P,scale(R,15)),s.Rational(1,16)))
for M in [N1,N2]:
    M=s.Matrix(M)
    assert all(M.extract(I,I).det()>=0 for j in range(1,M.rows+1) for I in combinations(range(M.rows),j))
n,o,m,T=s.symbols('n o m T')
p=s.Rational(1,2)-o/4; qs=n/8-s.Rational(1,4); rr=-(m+1)/4
u=(n+o)/4+s.Rational(1,2); vv=(m-n)/4-T+s.Rational(1,4); w=n/8+s.Rational(1,4)
res=add(gram([[p,qs,rr],[qs,s.Rational(1,2),qs],[rr,qs,p]],ss),gram([[u,vv,w],[vv,u,-w],[w,-w,s.Rational(1,2)]],kk),gram([[1-n,m],[m,1-n]],dd,B,C),scale(W1,n),scale(W2,o),scale(P,T-1),scale(R,-T))
assert not tr(res)
print('Adjacent and mixed Gram identities, principal minors, affine cone: PASS')

M,J=s.symbols('M J')
assert s.simplify(J-1-(J-2+(J-1)/(M-1))-(M-J)/(M-1))==0
assert s.simplify(-J/M+(J-1)/(M-1)+(M-J)/(M*(M-1)))==0
print('Common-shift ratios: PASS')

z=s.symbols('z',positive=True)
words=[((i,)*4,2) for i in range(4)]+[((i,i,i,j),-1) for i in range(4) for j in range(4) if j!=i]+[((0,1,2,3),4)]
expected=[
[2*(z*z+z+1),4*(z+1)**2*(z*z+1),32*z*(z*z+1)**2,0],
[(z-1)**2*(z+2),2*(z-1)**2*(2*z**3+5*z*z+4*z+2),z*(z-1)**2*(2*z*z+5*z+6)*(6*z*z+3*z+4),0],
[4*(z*z+z+1),12*(z*z+z+1)**2,0],
[(4*z**3-3*z*z+1)/z,4*(z-1)**2*(z**4+z**3-2*z*z+z+1)/z,4*(z-1)**2*(z*z+z+1)*(3*z**4+2*z**3-4*z*z+2*z+3)/z,0],
[(4*z**3-3*z*z+1)/z,(12*z**5+7*z**3-6*z*z+3*z+4)/z,4*(z-1)**2*(z+1)**2*(z*z-z+1)*(3*z*z+2*z+3)/z,0]]
for case,(m,n) in enumerate([(None,None),(None,0),(0,0),(0,1),(0,2)]):
    D=[(s.Integer(i!=m),z*int(i!=n)) for i in range(4)];H=s.zeros(4)
    for w,c in words:
        for p,q in combinations(range(4),2):
            i,j=w[p],w[q];u=c*sum(prod(D[w[h]][b if h<p or h>q else 1-b] for h in range(4) if h not in [p,q]) for b in [0,1])
            if i==j:H[i,i]+=u
            else:H[i,j]+=u/2;H[j,i]+=u/2
    if m is not None and m!=n:H[m,m]+=1/z
    if n is not None and n!=m:H[n,n]+=z**3
    if m==n and m is not None:H.row_del(m);H.col_del(m)
    H=H.applyfunc(s.simplify)
    assert all(s.simplify(H[:i,:i].det()-expected[case][i-1])==0 for i in range(1,H.rows+1))
print('All five symbolic Hessian tables: PASS')
