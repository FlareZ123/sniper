#!/usr/bin/env python3
"""Independent exact rational review of A27's 20-facet certificate.
Uses SymPy rational matrix inverses, edge-pair traversal, and interpolation of
quadratic forms from point evaluations, instead of A27's direct bilinear
coefficient assembly. No floating point is used in proof decisions.
"""
from itertools import combinations
from sympy import Matrix, Rational as R, zeros, eye

rows = [[1105,-1064,1283],[1333,261,1468],[608,-1828,-536],
        [1154,824,1410],[661,-1820,-501],[-1742,728,-660],
        [-745,9,-1856],[-1603,48,1195],[-1700,31,1054],[326,1879,-603]]
A = Matrix(rows + [[-x for x in row] for row in rows])/2000
s = Matrix([R(x) for x in ['1.4816712491141426','1.6581242885742664',
 '0.2958993947182413','1.6193644891499257','0.3414034986324947',
 '1.5897529881019266','1.4713209516905890','0.5420853042625476',
 '0.6717477922616059','0.3462290565500689']])
a = Matrix([7371,-4531,2897,-8813,-1525,-2515,-6736,-3184,6341,10995])/20000
h=Matrix.vstack(s,s)
Rfan=R(1,10**5); radius=R(1,10**8); margin=R(1,1000)
assert A.rank()==3 and min(h)>Rfan
assert radius+Rfan*max(map(abs,a))<Rfan
V={}; rejected=0; singular=0; lower_slack=None; lower_exclusion=None
for T in combinations(range(20),3):
    B=A[list(T),:]
    if B.det()==0:
        singular+=1; continue
    W=B.inv()
    M=A*W
    v=W*h[list(T),:]
    slack=h-A*v
    margins=[slack[j]-Rfan*(1+sum(abs(x) for x in M[j,:])) for j in range(20) if j not in T]
    if min(margins)>margin:
        V[T]=W
        lower_slack=min(margins) if lower_slack is None else min(lower_slack,min(margins))
    else:
        # An inequality is violated robustly, independently of other constraints.
        ex=max(-slack[j]-Rfan*(1+sum(abs(x) for x in M[j,:])) for j in range(20) if j not in T)
        assert ex>margin,(T,ex)
        rejected+=1; lower_exclusion=ex if lower_exclusion is None else min(lower_exclusion,ex)
assert (len(V),rejected,singular)==(36,924,180)
# A vertex on one facet has exactly two edges on it. Build the cyclic
# order through incidence on the second active plane, not angular sorting.
cycles=[]
for i in range(20):
    Tlist=[T for T in V if i in T]
    assert len(Tlist)>=3
    incidence={j:[T for T in Tlist if j in T] for j in range(20) if j!=i}
    edges={j:ts for j,ts in incidence.items() if ts}
    assert all(len(ts)==2 for ts in edges.values())
    v=Tlist[0]; cycle=[v]; used=set()
    while True:
        choices=[j for j in v if j!=i and j not in used]
        if not choices: break
        j=choices[0]; used.add(j)
        v=next(T for T in edges[j] if T!=v)
        if v==cycle[0]: break
        assert v not in cycle
        cycle.append(v)
    assert v==cycle[0] and set(cycle)==set(Tlist) and len(used)==len(cycle)
    cycles.append(cycle)

def coords(hh): return {T:W*hh[list(T),:] for T,W in V.items()}
def signed_area(i,cy,X):
    return sum(A[i,:].dot(X[T].cross(X[U])) for T,U in zip(cy,cy[1:]+cy[:1]))/2
X0=coords(h)
for i,cy in enumerate(cycles):
    q=signed_area(i,cy,X0)
    assert q!=0
    if q<0: cy.reverse()

def areas(x,odd):
    X=coords(Matrix.vstack(x,-x if odd else x))
    return Matrix([signed_area(i,cycles[i],X) for i in range(20)])

# Recover quadratic coefficients by evaluating at basis vectors and pair sums.
# q(e_j+e_k)-q(e_j)-q(e_k) equals twice the off-diagonal entry.
def interpolate(odd):
    I=eye(10)
    basis=[areas(I[:,j],odd) for j in range(10)]
    Q=[zeros(10) for _ in range(20)]
    for i in range(20):
        for j in range(10): Q[i][j,j]=basis[j][i]
    for j,k in combinations(range(10),2):
        val=areas(I[:,j]+I[:,k],odd)
        for i in range(20): Q[i][j,k]=Q[i][k,j]=(val[i]-basis[j][i]-basis[k][i])/2
    for i in range(10): assert Q[i]==Q[i+10]
    return Q[:10]
Q=interpolate(False)
# For the fixed odd vector only a single direct evaluation is needed.
odd=areas(a,True)
assert odd[:10]==odd[10:] and max(odd)<0
quad=lambda q,x:(x.T*q*x)[0]
assert Matrix([quad(q,s) for q in Q])==areas(s,False)[:10,0]
res=Matrix([quad(q,s)+odd[i] for i,q in enumerate(Q)])
J=Matrix.vstack(*[2*s.T*q for q in Q]); L=J.inv()
assert L*J==eye(10) and J*L==eye(10)
eta=max(map(abs,L*res))
C=max(sum(abs(sum(L[i,k]*Q[k][j,l] for k in range(10))) for j in range(10) for l in range(10)) for i in range(10))
assert eta<R(1,10**10) and C<10000
assert eta+C*radius**2<radius and 2*C*radius<1
assert min(s)>radius
print('PASS independent exact matrix/interpolation review:',len(V),rejected,singular)
print('facet degrees:',[len(c) for c in cycles[:10]])
print('eta=',eta.evalf(15),'C=',C.evalf(15),'slack=',lower_slack.evalf(15),'exclusion=',lower_exclusion.evalf(15))
print('odd area signs all negative; exact contraction and support box certified')
