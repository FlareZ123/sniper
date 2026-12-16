#!/usr/bin/env python3
"""Exact polynomial diagnostics for the written proof of a_3(3)=3/2.

Uses SymPy over Q; no floating-point optimization enters any check. The written
proof also uses finite endpoint reductions and probability inequalities, which
are not replaced by this diagnostic script.
"""
from itertools import permutations, product
import json
import sympy as s

checks = []
def identity(name, left, right=0):
    residual = s.expand(s.sympify(left)-s.sympify(right))
    assert residual == 0, name
    checks.append(name)


def permanent(p, q, r):
    return sum(p[a]*q[b]*r[c] for a,b,c in permutations(range(3)))


def matrices_from_vectors(diagonal, edge):
    mats = [s.zeros(3) for _ in range(3)]
    for u in range(3):
        for c in range(3):mats[c][u,u] = diagonal[u][c]
    for (u,v), vec in edge.items():
        for c in range(3):mats[c][u,v] = mats[c][v,u] = vec[c]
    return mats


def tr(diagonal, edge):
    a,b,c=matrices_from_vectors(diagonal,edge)
    return s.trace(a*b*c)


def expansion(diagonal, edge):
    out = permanent(edge[(0,1)],edge[(0,2)],edge[(1,2)])
    out += sum(s.prod(d) for d in diagonal)
    for (u,v), p in edge.items():
        out += sum((diagonal[u][c]+diagonal[v][c])*p[(c+1)%3]*p[(c+2)%3]
                   for c in range(3))
    return out


def pure(colors):
    return [[s.Integer(c==colors[u]) for c in range(3)] for u in range(3)]


# The literal trace polynomial, with no row-sum assumptions needed.
z=s.symbols('z0:18')
diag=[list(z[3*u:3*u+3]) for u in range(3)]
edges={(0,1):z[9:12],(0,2):z[12:15],(1,2):z[15:18]}
identity('literal symmetric 3x3 trace expansion',tr(diag,edges),expansion(diag,edges))

# All three pure diagonal colors coincide.
ss=s.symbols('s1:4');hh=s.symbols('h1:4');cc=[1-x for x in ss]
edges_same={e:[(ss[i]+hh[i])/2,(ss[i]-hh[i])/2,cc[i]]
            for i,e in enumerate(edges)}
G=sum(x*x for x in ss)+sum(ss[i]*ss[j] for i in range(3) for j in range(i+1,3))-3*s.prod(ss)
Q=sum(x*x for x in hh)+sum(cc[i]*hh[(i+1)%3]*hh[(i+2)%3] for i in range(3))
identity('same pure color trace decomposition',2*tr(pure([2,2,2]),edges_same),G-Q)
Qnonnegative=sum(cc[i]*(hh[(i+1)%3]+hh[(i+2)%3])**2/2 for i in range(3))
Qnonnegative+=sum((1-(cc[(i+1)%3]+cc[(i+2)%3])/2)*hh[i]**2 for i in range(3))
identity('same color nonnegative quadratic decomposition',Q,Qnonnegative)
identity('cube bound nonnegative decomposition',3-G,
         sum(ss[i]*(1-ss[i]) for i in range(3))+3*s.prod(cc)
         +2*sum(ss[i]*cc[(i+1)%3]*cc[(i+2)%3] for i in range(3)))

# Exactly two equal pure diagonal colors.
t,c,f=s.symbols('t c f')
h=1-2*t;D=4-h*h
H=1+t-2*t*t+t*c+2*t*f-c*c-f*f+h*c*f
edge_mixed={(0,1):[0,t,1-t],(0,2):[1-c,0,c],(1,2):[0,1-f,f]}
identity('two equal diagonal colors mixed endpoint trace',tr(pure([0,0,1]),edge_mixed),H)
identity('mixed endpoint exact sum of squares',16*D*(s.Rational(21,16)-H),
         4*D*(2*c-h*f-t)**2+4*(D*f-t*(4+h))**2
         +(2*t-1)**2*(15+32*t*(1-t)))
identity('positive denominator formula',D,3+4*t*(1-t))
edge_both_first={(0,1):[0,t,1-t],(0,2):[1-c,0,c],(1,2):[1-f,0,f]}
formula=2*t*(1-t)+(1+t)*(c+f-(c+f)**2/2)-(1-t)*(c-f)**2/2
identity('two equal diagonals both residual colors first',tr(pure([0,0,1]),edge_both_first),formula)
identity('auxiliary 41/32 quadratic bound',s.Rational(41,32)-(2*t*(1-t)+(1+t)/2),2*(t-s.Rational(5,8))**2)
edge_both_second={(0,1):[0,t,1-t],(0,2):[0,1-c,c],(1,2):[0,1-f,f]}
identity('two equal diagonals both residual colors second',tr(pure([0,0,1]),edge_both_second),2*t*(1-t)+c*(1-c)+f*(1-f))
identity('pure same-color edge bound',c*(1-c)+f*(1-f)+(1-c)*f+c*(1-f),1-(c+f-1)**2)

# Three different pure diagonal colors: the two orientation types.
a,b,c=s.symbols('a b c')
cyclic={(0,1):[1-c,0,c],(0,2):[0,b,1-b],(1,2):[a,1-a,0]}
transitive={(0,1):[1-c,0,c],(0,2):[1-b,b,0],(1,2):[a,1-a,0]}
identity('different diagonal colors cyclic orientation',tr(pure([0,1,2]),cyclic),
         1-((a-b)**2+(b-c)**2+(c-a)**2)/2)
identity('different diagonal colors transitive orientation',tr(pure([0,1,2]),transitive),
         (1-c)*(a+b-(a+b)**2/2)-(1+c)*(a-b)**2/2+2*c-c*c)
identity('transitive 17/16 quadratic bound',(1-c)/2+2*c-c*c,
         s.Rational(17,16)-(c-s.Rational(3,4))**2)

# Exact random diagonal rounding identity, with all three simplex constraints.
dv=s.symbols('d0:6')
diag_round=[[dv[2*u],dv[2*u+1],1-dv[2*u]-dv[2*u+1]] for u in range(3)]
expectation=0
for colors in product(range(3),repeat=3):
    probability=s.prod(diag_round[u][colors[u]] for u in range(3))
    expectation+=probability*tr(pure(colors),edges)
identity('exact independent diagonal rounding identity',tr(diag_round,edges),
         expectation+sum(s.prod(d) for d in diag_round))
m,u=s.symbols('m u');v=1-m-u
identity('scalar diagonal product bound decomposition',(1-m)/16-m*u*v,
         m*(u-v)**2/4+(1-m)*(2*m-1)**2/16)

# Exact rational attaining triples, including the two sharp auxiliary bounds.
attainment=[]
for name,diagonal,edge,expected in [
    ('main maximum',pure([2,2,2]),{e:[s.Rational(1,2),s.Rational(1,2),0] for e in edges},s.Rational(3,2)),
    ('two-equal diagonal auxiliary bound',pure([0,0,1]),{(0,1):[0,s.Rational(1,2),s.Rational(1,2)],(0,2):[s.Rational(3,4),0,s.Rational(1,4)],(1,2):[0,s.Rational(1,2),s.Rational(1,2)]},s.Rational(21,16)),
    ('different-diagonal auxiliary bound',pure([0,1,2]),{(0,1):[s.Rational(1,4),0,s.Rational(3,4)],(0,2):[s.Rational(1,2),s.Rational(1,2),0],(1,2):[s.Rational(1,2),s.Rational(1,2),0]},s.Rational(17,16)),
]:
    mats=matrices_from_vectors(diagonal,edge)
    assert all(mat==mat.T and all(x>=0 for x in mat) for mat in mats)
    assert sum(mats,s.zeros(3))==s.ones(3)
    value=s.trace(mats[0]*mats[1]*mats[2]);assert value==expected
    attainment.append({'name':name,'trace':str(value),'matrices':[[[str(mat[i,j]) for j in range(3)] for i in range(3)] for mat in mats]})

print(json.dumps({'status':'PASS','arithmetic':'exact rational polynomial coefficients',
                  'identity_count':len(checks),'identities':checks,'attainment':attainment,
                  'scope':'Diagnostic identities and witnesses. General endpoint and expectation arguments are in the written proof; no full Lean claim.'},indent=2))
