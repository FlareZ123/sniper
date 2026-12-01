from itertools import permutations
from math import comb
import sympy as s
x,y=s.symbols('x y')
F=[None,x**11+x**9+3*x**8+2*x**6+14*x**5+6*x**4-5*x**3-2*x**2+13*x-9,2*x**7+13*x**6+2*x**5+3*x**4+16*x**3-7*x**2-4*x-1]
for C in (1,2):
    v=[s.Integer(1)]; P=[s.Integer(1),s.Integer(1)]
    for n in range(2,7):
        v=[s.expand(sum(x**j*v[j] for j in range(k))+sum(v[k:]) if C==1 else sum(v[:k])+x**k*sum(v[k:])) for k in range(n)]
        P.append(s.expand(sum(v)))
    K=[0]
    for n in range(1,7):
        K.append(s.expand(P[n]-sum(comb(n-1,j-1)*K[j]*P[n-j] for j in range(1,n))))
    for n in range(1,7):
        counts=[0]*(n*n+1)
        for pi in permutations(range(n)):
            block=[]; record=n if C==1 else -1; b=-1
            for a in pi:
                if (a<record if C==1 else a>record): b+=1;record=a
                block.append(b)
            edges=[]
            for j in range(n-1):
                if (pi[j]<pi[j+1])!=(C==1): continue
                for i in range(j):
                    if pi[i]<min(pi[j],pi[j+1]):
                        assert block[j]==block[j+1]
                        edges.append((block[i],block[j]))
            for mask in range(1<<len(edges)):
                parent=list(range(b+1))
                def root(i):
                    while parent[i]!=i: i=parent[i]
                    return i
                for e,(u,w) in enumerate(edges):
                    if mask>>e&1: parent[root(u)]=root(w)
                if len({root(i) for i in range(b+1)})==1:
                    counts[mask.bit_count()]+=1
        assert s.expand(K[n].subs(x,1+y)-sum(a*y**i for i,a in enumerate(counts)))==0
    D=s.factor(s.Matrix(3,3,lambda i,j:K[i+j+2]).det())
    assert s.expand(D-x*x*F[C])==0
    assert D.subs(x,s.Rational(1,2))==[None,s.Rational(-5667,8192),s.Rational(-73,128)][C]
    lo,hi=[None,(642,643),(663,664)][C]
    assert F[C].subs(x,s.Rational(lo,1000))<0<F[C].subs(x,s.Rational(hi,1000))
    print(C,'connected-mark checks n=1..6 passed; shifted determinant:',D)
