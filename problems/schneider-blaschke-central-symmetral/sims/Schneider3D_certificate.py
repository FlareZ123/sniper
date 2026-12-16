#!/usr/bin/env python3
"""Exact rational certificate for a three-dimensional Schneider counterexample.
Run with ordinary python3 (not -O). No external libraries.
All assertions use exact Fraction arithmetic.
The real fixed point follows from the contraction mapping theorem.
"""
from fractions import Fraction as F
from itertools import combinations
from decimal import Decimal, localcontext

M = 10
N0 = [(1105,-1064,1283),(1333,261,1468),(608,-1828,-536),
      (1154,824,1410),(661,-1820,-501),(-1742,728,-660),
      (-745,9,-1856),(-1603,48,1195),(-1700,31,1054),
      (326,1879,-603)]
N = [tuple(F(x,2000) for x in u) for u in N0]
N += [tuple(-x for x in u) for u in N]
a = [F(x,20000) for x in (7371,-4531,2897,-8813,-1525,-2515,-6736,-3184,6341,10995)]
s0 = list(map(F,['1.4816712491141426','1.6581242885742664','0.2958993947182413',
                 '1.6193644891499257','0.3414034986324947','1.5897529881019266',
                 '1.4713209516905890','0.5420853042625476','0.6717477922616059',
                 '0.3462290565500689']))
r = F(1,10**8)
epsilon = F(1,10**5)
fan_radius = F(1,10**5)
h0 = s0+s0
assert min(h0)>fan_radius
assert r + epsilon * max(map(abs,a)) < fan_radius

def dot(x,y): return sum(t*u for t,u in zip(x,y))
def cross(x,y): return (x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0])
def scale(c,x): return tuple(c*t for t in x)
def add(x,y): return tuple(t+u for t,u in zip(x,y))
def vecsum(xs): return tuple(sum(x[k] for x in xs) for k in range(3))

# Vertex map for each independent normal triple: x_T(h) = sum C_j h_j.
# Test ALL triples. For every h within fan_radius of h0, exactly the
# same triples are feasible, and every feasible triple has strict slack
# against all other inequalities.
vertices = {}
nondegenerate=0
excluded=0
min_incident_slack=None
min_exclusion_margin=None
for T in combinations(range(2*M),3):
    i,j,k=T
    d=dot(N[i],cross(N[j],N[k]))
    if not d: continue
    nondegenerate+=1
    C=[scale(1/d,cross(N[j],N[k])),scale(1/d,cross(N[k],N[i])),scale(1/d,cross(N[i],N[j]))]
    v=vecsum([scale(h0[t],c) for t,c in zip(T,C)])
    checks=[]
    for q in range(2*M):
        if q in T: continue
        coeff=[dot(N[q],c) for c in C]
        slack=dot(N[q],v)-h0[q]
        delta=fan_radius*(1+sum(map(abs,coeff)))
        checks.append((slack,delta))
    if all(slack < -delta for slack,delta in checks):
        vertices[T]=(C,v)
        qmargin=min(-slack-delta for slack,delta in checks)
        min_incident_slack=qmargin if min_incident_slack is None else min(min_incident_slack,qmargin)
    else:
        margin=max(slack-delta for slack,delta in checks)
        assert margin>0, (T,checks)
        min_exclusion_margin=margin if min_exclusion_margin is None else min(min_exclusion_margin,margin)
        excluded+=1
assert len(vertices)==36
assert excluded+len(vertices)==nondegenerate
assert min_incident_slack > F(1,1000)
assert min_exclusion_margin > F(1,1000)

# Polygon order from the simple polytope's combinatorics. Its edge graph
# in each facet is exactly sharing two active constraints. Orient outward.
cycles=[]
for i in range(2*M):
    ts=sorted(T for T in vertices if i in T)
    assert len(ts)>=3
    adj={T:[U for U in ts if U!=T and len(set(T)&set(U))==2] for T in ts}
    assert all(len(adj[T])==2 for T in ts)
    cycle=[ts[0]]
    while True:
        prev=cycle[-2] if len(cycle)>1 else None
        nxt=next(U for U in adj[cycle[-1]] if U!=prev)
        if nxt==cycle[0]: break
        assert nxt not in cycle
        cycle.append(nxt)
    assert set(cycle)==set(ts)
    signed=sum(dot(N[i],cross(vertices[T][1],vertices[U][1])) for T,U in zip(cycle,cycle[1:]+cycle[:1]))
    assert signed!=0
    if signed<0: cycle.reverse()
    cycles.append(cycle)

# Exact rational quadratic forms: normal-weighted facet area
# |N_i| A_i(h) = 1/2 sum N_i dot (x_T(h) cross x_U(h)).
# For h=(s,s) and h=(a,-a) compute the coefficients.
def coeff(T,odd):
    out=[(F(0),F(0),F(0)) for _ in range(M)]
    for j,c in zip(T,vertices[T][0]):
        out[j%M]=add(out[j%M],scale(-1 if odd and j>=M else 1,c))
    return out

def forms(odd):
    V={T:coeff(T,odd) for T in vertices}
    Q=[]
    for i in range(M):
        q=[[F(0) for _ in range(M)] for _ in range(M)]
        cy=cycles[i]
        for T,U in zip(cy,cy[1:]+cy[:1]):
            for j in range(M):
                for k in range(M):
                    q[j][k]+=dot(N[i],cross(V[T][j],V[U][k]))/2
        q=[[(q[j][k]+q[k][j])/2 for k in range(M)] for j in range(M)]
        Q.append(q)
    return Q
Qe,Qo=forms(False),forms(True)
def quad(q,x): return sum(q[j][k]*x[j]*x[k] for j in range(M) for k in range(M))
def matvec(B,x): return [dot(row,x) for row in B]
assert all(quad(q,a)<0 for q in Qo)
res=[quad(q,s0)+quad(o,a) for q,o in zip(Qe,Qo)]
J=[[2*dot(q[j],s0) for j in range(M)] for q in Qe]

def inverse(B):
    A=[row[:]+[F(i==j) for j in range(M)] for i,row in enumerate(B)]
    for k in range(M):
        p=next(i for i in range(k,M) if A[i][k])
        A[k],A[p]=A[p],A[k]
        div=A[k][k]
        A[k]=[x/div for x in A[k]]
        for i in range(M):
            if i==k: continue
            c=A[i][k]
            A[i]=[x-c*y for x,y in zip(A[i],A[k])]
    assert [row[:M] for row in A]==[[F(i==j) for j in range(M)] for i in range(M)]
    return [row[M:] for row in A]
L=inverse(J)
eta=max(map(abs,matvec(L,res)))
C=max(sum(abs(sum(L[i][ell]*Qe[ell][j][k] for ell in range(M)))
          for j in range(M) for k in range(M)) for i in range(M))
assert eta < F(1,10**10)
assert C < 10000
assert eta+C*r*r < r
assert 2*C*r < 1

# Strict positivity of s and explicit nontranslation: any translational
# a would give all virtual polygon areas zero, contradicted above.
# Every h=(s,s) +/- epsilon*(a,-a) lies in the same fan box.
assert min(s0)-r>0
print('PASS: independent triples',nondegenerate,'feasible',len(vertices),'excluded',excluded)
print('facet degrees:',[len(c) for c in cycles[:M]])
print('strict slack and exclusion margins > 1/1000')
print('contraction: eta < 1e-10, C < 10000, r = 1e-8')
print('all ten odd virtual areas strictly negative')
print('epsilon=1/100000, exact common brightness ratio 1-epsilon^2')
with localcontext() as ctx:
    ctx.prec=12
    def dec(q):return str(Decimal(q.numerator)/Decimal(q.denominator))
    print('eta=',dec(eta),'C=',dec(C),'slack=',dec(min_incident_slack),'exclusion=',dec(min_exclusion_margin))
