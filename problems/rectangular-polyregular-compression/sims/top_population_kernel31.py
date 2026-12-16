"""Exact reproducer for top-population-kernel-agent31.md.

Requires SymPy.  The recursive face test assumes the nonnegative rational
(polyregular) promise in the manuscript.  The test does not decide that
promise.  All arithmetic is exact; no sampled inequality is used in deciding
membership.  Regression tests check the chain-power and compensation formulas.
"""
from collections import defaultdict
from itertools import product
from math import lcm
import random
import sympy as sp


def poly_dict(expr, vs):
    expr = sp.expand(expr)
    if not vs:
        return {(): expr} if expr else {}
    return {tuple(a): c for a, c in sp.Poly(expr, *vs).terms() if c}


def le(a, b):
    return all(x <= y for x, y in zip(a, b))


def maximal_indices(support):
    return [a for a in support if not any(a != b and le(a, b) for b in support)]


def dag_power_coefficients(C):
    """For a matrix with 0/1 diagonal and acyclic off-diagonal support,
    return exact coefficients of C**(N+x) by enumerating strict chains.
    No matrix subtraction is used in the formula.
    """
    N = C.rows
    assert C.cols == N
    assert all(c >= 0 and c.is_Integer for c in C)
    assert all(C[i,i] in (0,1) for i in range(N))
    x = sp.Symbol('x')
    neighbors = [[j for j in range(N) if i != j and C[i,j]] for i in range(N)]
    out = [sp.zeros(N) for _ in range(N)]
    chain_count = 0

    def visit(path, weight):
        nonlocal chain_count
        chain_count += 1
        i, j = path[0], path[-1]
        ell = len(path)-1
        k = int(sum(C[v,v] for v in path))
        if k:
            polynomial = sp.prod(N - ell + b + x for b in range(1,k)) / sp.factorial(k-1)
            for (degree,), coeff in poly_dict(polynomial, [x]).items():
                assert coeff >= 0
                out[degree][i,j] += weight*coeff
        for v in neighbors[j]:
            assert v not in path, 'off-diagonal directed cycle'
            visit(path+[v], weight*C[j,v])

    for i in range(N):
        visit([i], sp.Integer(1))
    return out, chain_count


def evaluate_matrix_polynomial(coeffs, x):
    ans = sp.zeros(coeffs[0].rows)
    for i, C in enumerate(coeffs):
        ans += C*x**i
    return ans


def top_population_kernel_sample(H, g, c, slots, t, n):
    """Evaluate F on the multiset with n_j copies of block t_j."""
    R = len(slots)
    vals = [sp.expand(g.subs(dict(zip(slots[0], u)), simultaneous=True)) for u in t]
    ans = c + sum(nj*v for nj,v in zip(n, vals))
    for inds in product(range(len(t)), repeat=R):
        subst = {x: val for j, k in enumerate(inds) for x,val in zip(slots[j],t[k])}
        ans += sp.prod(n[k] for k in inds) * H.subs(subst, simultaneous=True)
    return sp.expand(ans)


def stratum_test(H, g, slots):
    """Return (strata, rejection).  A nonempty rejection is an uncovered
    negative maximal g monomial in a fixed-coordinate cell.  A stratum
    records fixed values, free indices, lower shift, positive H and g
    polynomials, and a frequency threshold for positive compensation.
    """
    R, h = len(slots), len(slots[0])
    assert R >= 2 and all(len(s)==h for s in slots)
    H, g = sp.expand(H), sp.expand(g)
    strata = []
    cell_count = 0

    def visit(fixed, bounds):
        nonlocal cell_count
        cell_count += 1
        free = [i for i in range(h) if i not in fixed]
        gs = [slots[0][i] for i in free]
        hs = [s[i] for s in slots for i in free]
        g0 = g.subs({slots[0][i]:v for i,v in fixed.items()}, simultaneous=True)
        H0 = H.subs({s[i]:v for s in slots for i,v in fixed.items()}, simultaneous=True)
        gp, hp = poly_dict(g0,gs), poly_dict(H0,hs)
        k = len(free)
        projections = [a[:k] for a in hp]
        covered = lambda a: any(le(a,b) for b in projections)
        uncovered = [a for a in gp if not covered(a)]
        for a in maximal_indices(uncovered):
            if gp[a] < 0:
                return {'fixed': dict(fixed), 'bounds': dict(bounds),
                        'free': tuple(free), 'exponent': a, 'coefficient': gp[a]}
        # The top-kernel theorem guarantees this in every cell.
        if any(hp[a] < 0 for a in maximal_indices(hp)):
            raise ValueError('top-kernel promise failed: negative maximal monomial')
        T = max([1]+[bounds[i] for i in free]) if free else 0
        while True:
            g1 = poly_dict(g0.subs({x:x+T for x in gs}, simultaneous=True),gs)
            H1 = poly_dict(H0.subs({x:x+T for x in hs}, simultaneous=True),hs)
            if (all(c >= 0 for c in H1.values()) and
                all(c >= 0 or covered(a) for a,c in g1.items()) and
                all(H1.get(a+(0,)*(k*(R-1)),0)>0 for a,c in g1.items() if c<0)):
                break
            if not free:
                raise AssertionError('zero-dimensional translation failed')
            T = 2*T+1
        # Aggregate identical moment monomials from the R ordered slots.
        moments = defaultdict(lambda: sp.Integer(0))
        for a,c0 in H1.items():
            m = tuple(sorted(tuple(a[j*k:(j+1)*k]) for j in range(R)))
            moments[m] += c0
        negative = {}
        zero = (0,)*k
        for a,coeff in g1.items():
            if coeff < 0:
                key = tuple(sorted((a,)+(zero,)*(R-1)))
                compensation = moments.pop(key)
                assert compensation > 0
                negative[a] = (coeff,compensation)
        M=1
        while any(a+b*M**(R-1)<0 for a,b in negative.values()):
            M*=2
        strata.append({'fixed':dict(fixed),'free':tuple(free),'T':T,'M':M,
                       'g_positive':{a:c for a,c in g1.items() if c>=0},
                       'negative':negative,'top_left':dict(moments)})
        # Disjoint complement partition: first failing free coordinate.
        for j,i in enumerate(free):
            for v in range(bounds[i],T):
                childfixed={**fixed,i:v}
                childbounds={q:(T if q in free[:j] else bounds[q])
                             for q in free if q!=i}
                bad=visit(childfixed,childbounds)
                if bad is not None:
                    return bad
        return None

    bad=visit({},dict.fromkeys(range(h),0))
    return strata,bad,cell_count


def in_stratum(t,s):
    return all(t[i]==v for i,v in s['fixed'].items()) and all(t[i]>=s['T'] for i in s['free'])


def monomial(t,a):
    return sp.prod(x**k for x,k in zip(t,a))


def eval_frequent(t_list,s,R):
    assert len(t_list)>=s['M']
    qcache={}
    def q(a):
        if a not in qcache:
            qcache[a]=sum(monomial(tuple(t[i]-s['T'] for i in s['free']),a) for t in t_list)
        return qcache[a]
    m=len(t_list)
    ans=sum(c*q(a) for a,c in s['g_positive'].items())
    ans+=sum(c*sp.prod(q(a) for a in key) for key,c in s['top_left'].items())
    z=m-s['M']
    for a,(g,c) in s['negative'].items():
        constant=g+c*s['M']**(R-1)
        assert constant>=0
        # Explicit positive binomial expansion, not input-dependent subtraction.
        coeff=constant+sum(c*sp.binomial(R-1,j)*s['M']**(R-1-j)*z**j
                           for j in range(1,R))
        ans+=coeff*q(a)
    assert ans>=0
    return ans


def evaluate_original(H,g,c,slots,blocks):
    R=len(slots)
    ans=c+sum(g.subs(dict(zip(slots[0],t)),simultaneous=True) for t in blocks)
    for ts in product(blocks,repeat=R):
        ans+=H.subs({x:v for s,t in zip(slots,ts) for x,v in zip(s,t)},simultaneous=True)
    return ans


def eval_decomposition(H,g,c,slots,strata,blocks):
    # The manuscript realizes H by the positive automaton kernel (6) and
    # the rare part by its N-rational bounded-block construction. This
    # reproducer evaluates those two exact subexpressions symbolically.
    R=len(slots)
    classes=[[] for _ in strata]
    for t in blocks:
        js=[j for j,s in enumerate(strata) if in_stratum(t,s)]
        assert len(js)==1,(t,js)
        classes[js[0]].append(t)
    frequent={j for j,s in enumerate(strata) if len(classes[j])>=s['M']}
    rare=[t for j,ts in enumerate(classes) if j not in frequent for t in ts]
    ans=evaluate_original(H,g,c,slots,rare)
    assert ans>=0
    for j in frequent:
        ans+=eval_frequent(classes[j],strata[j],R)
    for js in product(range(len(strata)),repeat=R):
        if all(j not in frequent for j in js) or (len(set(js))==1 and js[0] in frequent):
            continue
        for ts in product(*(classes[j] for j in js)):
            v=H.subs({x:w for s,t in zip(slots,ts) for x,w in zip(s,t)},simultaneous=True)
            assert v>=0
            ans+=v
    return ans


def tests():
    rng=random.Random(31061213)
    matrix_cases=matrix_replays=chain_total=0
    # Arbitrary block-upper-triangular polynomial-growth matrices, with
    # diagonal SCCs directed cycles of random lengths and off-diagonal weights.
    for N in range(1,7):
        for trial in range(15):
            B=sp.zeros(N)
            groups=[]
            i=0
            while i<N:
                size=rng.randint(1,min(3,N-i)); group=list(range(i,i+size)); groups.append(group)
                if size>1 or rng.randrange(2):
                    for p,q in zip(group,group[1:]+group[:1]): B[p,q]=1
                i+=size
            for a,left in enumerate(groups):
                for right in groups[a+1:]:
                    for p in left:
                        for q in right: B[p,q]=rng.randrange(3)
            P=lcm(*range(1,N+1))
            C=B**P
            coeffs,chains=dag_power_coefficients(C)
            chain_total+=chains
            assert all(v>=0 for M in coeffs for v in M)
            for x in (0,1,2,5,9):
                assert evaluate_matrix_polynomial(coeffs,x)==B**(P*(N+x))
                matrix_replays+=1
            matrix_cases+=1
    # Population polarization: highest population degree, with an arbitrary
    # local lower component. Test rational symmetric kernels and variable
    # multiplicities, even when some block vectors coincide or are zero.
    polar_cases=0
    for R in (2,3,4):
        slots=[(sp.Symbol(f't{j}'),) for j in range(R)]
        x=slots[0][0]
        H=sp.prod(t[0]**2-t[0]+1 for t in slots)
        g=x**3-2*x
        n=sp.symbols(f'n0:{R}')
        for _ in range(5):
            ts=[(rng.randrange(5),) for _ in range(R)]
            P,N=3,7
            val=top_population_kernel_sample(H,g,5,slots,ts,[P*(N+y) for y in n])
            coeff=poly_dict(val,n).get((1,)*R,0)
            expect=P**R*sp.factorial(R)*H.subs({v:val for s,t in zip(slots,ts) for v,val in zip(s,t)},simultaneous=True)
            assert coeff==expect
            polar_cases+=1
    t,s=sp.symbols('t s')
    cases=[(t*s,-t**2,[(t,),(s,)],False),
           (t**2*s**2,-t**2,[(t,),(s,)],True),
           (t**2*s**2,-t**4,[(t,),(s,)],False),
           (t**2*(t-2)**2*s**2*(s-2)**2,-t**2*(t-2)**2,[(t,),(s,)],True)]
    a,b,u,v=sp.symbols('a b u v')
    H=(a*b**2+b)*(u*v**2+v)
    cases.extend([(H,-b**2,[(a,b),(u,v)],False),
                  (H,-(a*b**2+b),[(a,b),(u,v)],True)])
    # A positive degree-three population kernel, local negative correction.
    z=sp.Symbol('z')
    cases.append((t**2*s**2*z**2,-t**2,[(t,),(s,),(z,)],True))
    decisions=comp_replays=cells=0
    for H,g,slots,expected in cases:
        strata,bad,ct=stratum_test(H,g,slots)
        cells+=ct
        assert (bad is None)==expected,(H,g,bad)
        decisions+=1
        if not expected:
            if len(slots[0])==2:
                assert bad['fixed'].get(0)==0 and bad['exponent']==(2,)
            continue
        for _ in range(12):
            n=rng.randrange(6)
            blocks=[tuple(rng.randrange(5) for _ in slots[0]) for _ in range(n)]
            assert eval_decomposition(H,g,0,slots,strata,blocks)==evaluate_original(H,g,0,slots,blocks)
            comp_replays+=1
    print(f'PASS {matrix_cases} matrix cases, {matrix_replays} power replays, {chain_total} chains; '
          f'{polar_cases} polarization checks; {decisions} exact decisions, {cells} recursive cells, '
          f'{comp_replays} compensation/decomposition replays')


if __name__=='__main__':
    tests()
