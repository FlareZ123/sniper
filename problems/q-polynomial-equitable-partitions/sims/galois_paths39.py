"""Exact finite group/path and real polynomial checks for the Galois theorem.

Requires Python 3 and SymPy. All algebraic computations over QQ, including
the Sturm real-root count; no numerical approximations.
"""
import itertools
import sympy as s

def groups():
    for n in range(3,10):
        yield f'C{n}', [[(i+j)%n for j in range(n)] for i in range(n)]
    for name,a,b in [('C2xC2',2,2),('C4xC2',4,2),('C3xC3',3,3)]:
        g=list(itertools.product(range(a),range(b)))
        yield name,[[g.index(((x[0]+y[0])%a,(x[1]+y[1])%b)) for y in g] for x in g]
    yield 'C2^3', [[i^j for j in range(8)] for i in range(8)]
    for n in [3,4]:
        g=list(itertools.product(range(2),range(n)))
        yield f'D{2*n}',[[g.index(((x[0]+y[0])%2,(x[1]+(-1)**x[0]*y[1])%n)) for y in g] for x in g]
    g=list(itertools.product(range(2),range(4)))
    yield 'Q8',[[g.index(((x[0]+y[0])%2,(x[1]+(-1)**x[0]*y[1]+2*x[0]*y[0])%4)) for y in g] for x in g]

def paths(M):
    n=len(M)
    sol=[]
    for pp in itertools.permutations(range(1,n)):
        p=(0,)+pp
        w=[0]*n
        for i,g in enumerate(p):
            w[g]=i+1
        if all(all(2*max(w[a],w[M[a][x]],w[M[a][y]])<=w[a]+w[M[a][x]]+w[M[a][y]] for a in range(n)) for x,y in zip(p,p[1:])):
            sol.append(p)
    return sol

def orbit_reps(M,P):
    n=len(M)
    auts=[]
    for p in itertools.permutations(range(1,n)):
        p=(0,)+p
        if all(p[M[i][j]]==M[p[i]][p[j]] for i in range(n) for j in range(n)):
            auts.append(p)
    pool=set(P)
    reps=[]
    while pool:
        p=min(pool)
        reps.append(p)
        pool.difference_update(tuple(a[i] for i in p) for a in auts)
    return reps

def gap_equations(a,p):
    n=len(a)
    return [s.expand(sum((-1)**j*(a[(i+p[j])%n]-a[(i+p[j+1])%n])**2 for j in range(n-1))) for i in range(n)]

def gap_certificate(n,p):
    x=s.symbols('x:'+str(n-2))
    # Eigenvalues distinct: translate and scale by a[1]-a[0].
    a=[0,1,*x]
    g=s.groebner(gap_equations(a,p),*x,order='grevlex',domain=s.QQ)
    if n in (3,5,6,9):
        assert len(g)==1 and g[0]==1
        print(n,'Groebner basis [1]: PASS',flush=True)
        return
    assert n==8
    # These three polynomials lie in the ideal, as exact reductions show.
    for f in [(x[5]-1)*(x[2]-x[3]-1),x[0]-x[2]+x[4],x[1]-x[3]+x[5]-1]:
        assert g.reduce(f)[1]==0
    # a[7]!=a[1] by distinctness, so x[5]!=1.
    u,v,z=s.symbols('u v z')
    a=[0,1,u,v,z,z-1,z-u,z-v]
    g=s.groebner(gap_equations(a,p),u,v,z,order='lex',domain=s.QQ)
    f=391*z**8-1464*z**7+15456*z**6-58352*z**5+141648*z**4-237760*z**3+263552*z**2-226560*z+118016
    assert g.reduce(f)[1]==0
    assert s.Poly(f,z,domain=s.QQ).count_roots(-s.oo,s.oo)==0
    print(n,'real roots of elimination polynomial: zero, PASS',flush=True)

if __name__=='__main__':
    expected={'C3':(2,[(0,1,2)]),'C5':(4,[(0,1,3,2,4)]),
              'C6':(2,[(0,1,4,2,3,5)]),'C8':(4,[(0,2,3,4,7,5,1,6)]),
              'C9':(6,[(0,1,4,2,7,5,6,3,8)])}
    for name,M in groups():
        P=paths(M)
        R=orbit_reps(M,P) if P else []
        assert (len(P),R)==expected.get(name,(0,[]))
        print(name,len(P),R,flush=True)
        for p in R:
            assert M[p[1]][p[-1]]==0
            gap_certificate(len(M),p)
    print('ALL EXACT CHECKS PASS')
