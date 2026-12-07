"""Exact scalar checks for F7 graph-ovoid quintics; Python 3, stdlib only."""
from itertools import product

P = 7
K = range(P)
SQ = {1, 2, 4}

def allowed(a):
    return {0, 2, 5} if a == 0 else {0} if a in SQ else {0, 1, 6}

def evalpoly(c, x):
    return sum(a*x**i for i, a in enumerate(c)) % P

def perm(c):
    return len({evalpoly(c, x) for x in K}) == P

for a, b in product(K, repeat=2):
    assert not perm((0, b, a, 1))
    assert perm((0, b, a, 0, 1)) == (a == 0 and b in {3, 4})
for a, b, c in product(K, repeat=3):
    assert perm((0, c, b, a, 0, 1)) == (b in allowed(a) and c == 3*a*a % P)

# T(0)=c!=0, T(t)=+-3t for nonzero t. Degree <=4 is equivalent
# to vanishing moments sum T and sum t*T (the missing t^6,t^5 coefficients).
for c in range(1, P):
    solutions = []
    for signs in product((-1, 1), repeat=6):
        vals = [c] + [(3*x*s) % P for x, s in zip(range(1, P), signs)]
        if sum(vals) % P == sum(x*v for x, v in enumerate(vals)) % P == 0:
            solutions.append(vals)
    expected = [(c + 4*pow(c, -1, P)*x*x - c**3*x**4) % P for x in K]
    assert solutions == [expected]

# A nonconstant cubic with image size <=3 is a shifted pure cube.
for l in range(1, P):
    for a, b, c in product(K, repeat=3):
        vals = {evalpoly((c, b, a, l), x) for x in K}
        assert (len(vals) <= 3) == (3*l*b == a*a or (3*l*b-a*a)%P == 0)
        if len(vals) <= 3:
            center = evalpoly((c,b,a,l), -a*pow(3*l, -1, P))
            assert vals == {(center+l*x**3)%P for x in K}

# Univariate b of degree <=3 for the rank-one nonconstant a models.
expected = {(1,3): (0,2,0,5), (1,5): (0,1,0,5),
            (1,6): (0,3,0,2), (3,0): (0,0,0,1)}
for k,c in product((1,3),K):
    sols = {s for s in product(K,repeat=4)
            if all(evalpoly(s,x) in allowed((k*x*x+c)%P) for x in K)}
    want = {(0,0,0,0)}
    if (k,c) in expected:
        v = expected[k,c]
        want |= {v,tuple(-z%P for z in v)}
    assert sols == want

# Bivariate cubics vanish at every point where a is a nonzero square.
# Solve those homogeneous linear conditions exactly, enumerate the residual
# space (dimension at most one for the following a forms), enforce b values.
M = [(i,j) for i in range(4) for j in range(4-i)]
pts = list(product(K,repeat=2))
rows = [[x**i*y**j%P for i,j in M] for x,y in pts]

def rref(A):
    A = [r[:] for r in A]; piv = []; r = 0
    for j in range(len(M)):
        s = next((k for k in range(r,len(A)) if A[k][j]),None)
        if s is None: continue
        A[r], A[s] = A[s], A[r]
        A[r] = [v*pow(A[r][j],-1,P)%P for v in A[r]]
        for k in range(len(A)):
            if k != r:
                z=A[k][j]; A[k]=[(x-z*y)%P for x,y in zip(A[k],A[r])]
        piv.append(j); r+=1
    return A,piv

for f in (lambda x,y:x*y, lambda x,y:x*x-3*y*y,
          lambda x,y:x*x+y, lambda x,y:3*x*x+y,
          lambda x,y:x):
    for c in K:
        vals=[(f(x,y)+c)%P for x,y in pts]
        A,piv=rref([r for r,a in zip(rows,vals) if a in SQ])
        free=[j for j in range(len(M)) if j not in piv]
        assert len(free)<=1
        solutions=[]
        for s in product(K,repeat=len(free)):
            b=[0]*len(M)
            for i,z in zip(free,s):b[i]=z
            for i,j in enumerate(piv):b[j]=-sum(A[i][k]*b[k] for k in free)%P
            if all(sum(x*y for x,y in zip(b,row))%P in allowed(a)
                   for row,a in zip(rows,vals)):solutions.append(b)
        assert solutions==[[0]*len(M)]
print('PASS: F7 scalar classifications, exceptional quartic slopes, and rank templates')
