"""Exact rational-weight polynomial-value family normalization and Euler rank.

Requires SymPy. See mixed-rational-weight-agent117.md for the independence
 theorem justifying the computed rank and complete affine-linear syzygies.
This program handles rational coefficients, rational exponents, finite sums,
periodic rational weights, one-sided or bilateral tails, finite additive
Laurent corrections, and monomial gauges. Poles at integer indices are
omitted. All computations are symbolic; no numerical sampling of series.
"""
from dataclasses import dataclass
from math import lcm
import sympy as sp

x, T, z = sp.symbols('x T z')


def clean(a):
    return sp.cancel(a)


def rational_root(a, d):
    a = sp.Rational(a)
    if a <= 0:
        return None
    n, ne = sp.integer_nthroot(int(a.p), d)
    m, me = sp.integer_nthroot(int(a.q), d)
    return sp.Rational(n, m) if ne and me else None


@dataclass
class Term:
    P: object
    weights: dict  # residue -> rational expression in x; absent residues zero
    period: int = 1
    bilateral: bool = False
    gauge: object = 0


# A differential operator is a dict {nonnegative Euler order: coefficient}.
# Coefficients belong to Q(z), with delta(z)=z/N.
def normop(a):
    return {i: v for i, c in a.items() if (v := clean(c)) != 0}


def plus(a, b, sign=1):
    c = dict(a)
    for i, v in b.items():
        c[i] = c.get(i, 0) + sign*v
    return normop(c)


def times(a, b, N):
    c = {}
    for i, u in a.items():
        for j, v in b.items():
            v0 = v
            for k in range(i+1):
                index = i+j-k
                c[index] = c.get(index, 0) + u*sp.binomial(i,k)*v0
                v0 = z*sp.diff(v0, z)/N
    return normop(c)


def ldiv(a, b, N):
    """a = q*b+r; deg(r)<deg(b), using left multipliers."""
    if not b:
        raise ZeroDivisionError
    q, r, d = {}, normop(a), max(b)
    while r and max(r) >= d:
        n = max(r)
        t = {n-d: clean(r[n]/b[d])}
        q = plus(q,t)
        r = plus(r,times(t,b,N),-1)
        assert not r or max(r) < n
    return q, r


def row_echelon(A, N):
    """Return U,B,r with U unimodular, B=UA, r independent pivot rows.
    Remaining rows of U generate every left syzygy of A.
    """
    B = [[dict(v) for v in row] for row in A]
    nr, nc = len(B), len(B[0]) if B else 0
    U = [[{0:sp.S.One} if i == j else {} for j in range(nr)] for i in range(nr)]
    k = 0
    for col in range(nc):
        if k == nr:
            break
        found = next((i for i in range(k,nr) if B[i][col]), None)
        if found is None:
            continue
        B[k], B[found] = B[found], B[k]
        U[k], U[found] = U[found], U[k]
        while True:
            restart = False
            for i in range(k+1,nr):
                if not B[i][col]:
                    continue
                q,r = ldiv(B[i][col], B[k][col],N)
                B[i] = [plus(a,times(q,b,N),-1) for a,b in zip(B[i],B[k])]
                U[i] = [plus(a,times(q,b,N),-1) for a,b in zip(U[i],U[k])]
                assert B[i][col] == r
                if r:
                    assert max(r)<max(B[k][col])
                    B[k], B[i] = B[i], B[k]
                    U[k], U[i] = U[i], U[k]
                    restart = True
                    break
            if not restart:
                break
        k += 1
    assert all(not v for row in B[k:] for v in row)
    # Full exact transformation check, not just row counts.
    for i in range(nr):
        for j in range(nc):
            value = {}
            for k0 in range(nr):
                value = plus(value,times(U[i][k0],A[k0][j],N))
            assert value == B[i][j]
    return U,B,k


def decompose(poly, P):
    """Express poly(x)=sum x^k A_k(P(x)) in its triangular basis."""
    P = sp.Poly(P,x,domain=sp.QQ)
    r = sp.Poly(poly,x,domain=sp.QQ)
    d = P.degree()
    out = [{} for _ in range(d)]
    while not r.is_zero:
        n = r.degree()
        j,k = divmod(n,d)
        c = r.LC()/P.LC()**j
        out[k][j] = out[k].get(j,0)+c
        r -= c*sp.Poly(x**k,x,domain=sp.QQ)*P**j
    return [normop(a) for a in out]


def normalize(families, corrections=None):
    """families[i] is a list of Term objects in the i-th sum.
    corrections[i] is an optional dict {rational q exponent: rational coeff}.
    Returns rank, operator matrix A, U, echelon B, finite E_i(z), labels for
    independent basis G, common denominator L(T), and rational-cover N.
    """
    nr = len(families)
    corrections = [dict(e) for e in corrections] if corrections is not None else [{} for _ in families]
    if len(corrections) != nr:
        raise ValueError('bad correction count')
    tails, groups = [], []

    def add_tail(i, P, weights, M, gauge):
        P = sp.Poly(P,x,domain=sp.QQ)
        d,a = P.degree(),P.LC()
        if d<3 or a<=0:
            raise ValueError('requires degree >=3 and positive leading coefficient on each infinite tail')
        center = P.nth(d-1)/(d*a)
        for grp in groups:
            beta = rational_root(a/grp['a'],d) if grp['d']==d else None
            if beta is not None:
                break
        else:
            grp = {'d':d,'a':a,'tails':[]}
            groups.append(grp)
            beta = sp.S.One
        tail = {'i':i,'P':P.as_expr(),'M':M,'weights':weights,'beta':beta,
                'v':beta*center,'gauge':sp.Rational(gauge),'grp':grp}
        grp['tails'].append(tail)
        tails.append(tail)

    for i, family in enumerate(families):
        for term in family:
            M = term.period
            if not isinstance(M,int) or M<=0:
                raise ValueError('period must be positive integer')
            P = sp.Poly(term.P,x,domain=sp.QQ).as_expr()
            W = {int(r)%M:clean(w) for r,w in term.weights.items()}
            for w in W.values():
                num, den = sp.fraction(w)
                sp.Poly(num,x,domain=sp.QQ); sp.Poly(den,x,domain=sp.QQ)
            add_tail(i,P,W,M,term.gauge)
            if term.bilateral:
                add_tail(i,P.subs(x,-x),{(-r)%M:clean(w.subs(x,-x)) for r,w in W.items()},M,term.gauge)
                w = W.get(0,sp.S.Zero)
                num,den = sp.fraction(w)
                if den.subs(x,0)!=0:
                    exp = sp.Rational(term.gauge)+P.subs(x,0)
                    corrections[i][exp] = corrections[i].get(exp,0)+w.subs(x,0)

    shapes = {}
    L = sp.Poly(1,T,domain=sp.QQ)
    N = 1
    for grp in groups:
        B = lcm(*(int(v.q) for tail in grp['tails'] for v in (tail['beta'],tail['v'])))
        M = lcm(*(int(B*tail['beta'])*tail['M'] for tail in grp['tails']))
        for tail in grp['tails']:
            u,v = int(B*tail['beta']),int(B*tail['v'])
            S = sp.Poly(tail['P'].subs(x,(x-v)/u),x,domain=sp.QQ)
            g = S.nth(0)+tail['gauge']
            P = S-sp.Poly(S.nth(0),x,domain=sp.QQ)
            assert P.nth(P.degree()-1)==0
            key = (tuple(P.all_coeffs()),M)
            shapes.setdefault(key,P)
            weights = {}
            for r in range(M):
                if (r-v)%u:
                    continue
                oldr = ((r-v)//u)%tail['M']
                w = clean(tail['weights'].get(oldr,sp.S.Zero).subs(x,(x-v)/u))
                if w==0:
                    continue
                weights[r]=w
                den = sp.fraction(w)[1]
                # Resultant includes all roots with multiplicity; each factor
                # B(x) divides Res_y(B(y), T-P(y)) at T=P(x).
                if sp.Poly(den,x).degree()>0:
                    fac=sp.Poly(sp.resultant(den,T-P.as_expr(),x),T,domain=sp.QQ).monic()
                    L *= fac
            tail.update(u=u,vint=v,shape=key,W=weights,g=g)
            N=lcm(N,int(g.q),*(int(c.q) for c in P.all_coeffs()))
    for E in corrections:
        N=lcm(N,*(int(sp.Rational(e).q) for e in E))
    # Repeated resultant factors need not be repeated in L more times than
    # necessary. Keeping the full product is harmless and preserves proof.
    labels = [(key,r,k) for key,P in shapes.items() for r in range(key[1]) for k in range(P.degree())]
    idx = {label:j for j,label in enumerate(labels)}
    A = [[{} for _ in labels] for _ in families]
    E = [sum(sp.Rational(c)*z**int(sp.Rational(e)*N) for e,c in es.items()) for es in corrections]
    resonances = {}
    for key,P in shapes.items():
        lp = sp.Poly(L.as_expr().subs(T,P.as_expr()),x,domain=sp.QQ)
        resonances[key] = {int(r) for r in sp.polys.polytools.ground_roots(lp) if r.q==1}
    for tail in tails:
        i,key,g = tail['i'],tail['shape'],tail['g']
        P=shapes[key]; M=key[1]
        gauge=z**int(g*N)
        lp=L.as_expr().subs(T,P.as_expr())
        for r,w in tail['W'].items():
            val=clean(lp*w)
            # This assertion is the actual denominator-clear certificate.
            poly=sp.Poly(val,x,domain=sp.QQ)
            for k,op in enumerate(decompose(poly,P.as_expr())):
                j=idx[(key,r,k)]
                A[i][j]=plus(A[i][j],{n:gauge*c for n,c in op.items()})
        threshold=tail['u']+tail['vint']
        exceptional=set(range(min(1,threshold),max(1,threshold)))|resonances[key]
        for y in exceptional:
            w=tail['W'].get(y%M,sp.S.Zero)
            if w==0:
                continue
            num,den=sp.fraction(w)
            original=(y>=threshold and den.subs(x,y)!=0)
            base=(y>=1 and y not in resonances[key])
            if original==base:
                continue
            assert den.subs(x,y)!=0
            exponent=N*(P.eval(y)+g)
            assert exponent.q==1
            E[i]+=(1 if original else -1)*w.subs(x,y)*z**int(exponent)
    E=list(map(clean,E))
    U,B,rank=row_echelon(A,N)
    return dict(rank=rank,A=A,U=U,B=B,E=E,labels=labels,L=L.as_expr(),N=N)


def apply(op,f,N):
    ans=0; g=f
    for j in range(max(op,default=-1)+1):
        ans += op.get(j,0)*g
        g=z*sp.diff(g,z)/N
    return clean(ans)


def run_tests():
    # Rational weights: Theta*sum q^(n^3)/n = sum n^2 q^(n^3).
    r=normalize([[Term(x**3,{0:1/x})],[Term(x**3,{0:x**2})]])
    assert r['rank']==1 and r['E']==[0,0]
    assert len(r['labels'])==3
    # Mixed shapes and degrees, gauge syzygy. F3=q(F1+F2)/2.
    H3=Term(x**3,{0:sp.S.One}); H4=Term(x**4,{0:sp.S.One})
    r=normalize([[H3,H4],[H3,Term(x**4,{0:-1})],[Term(x**3,{0:1},gauge=1)]])
    assert r['rank']==2
    # Variable coefficient operator syzygy F2=q(Theta-1)F1.
    r=normalize([[Term(x**3,{0:1},gauge=1)],[Term(x**3,{0:x**3},gauge=2)]])
    assert r['rank']==1
    # Reflection kills this entire bilateral rational-weight sum.
    r=normalize([[Term(x**4,{0:x/(x*x+1)},bilateral=True)]])
    assert r['rank']==0 and r['E']==[0]
    # Exact residue overlap and finite endpoint correction.
    r=normalize([[Term((2*x+1)**3,{0:1})],[Term(x**3,{1:1},period=2)]])
    assert r['rank']==1 and r['E']==[-z,0]
    # Pole at n=1 omitted, polynomial comparison gets finite correction.
    r=normalize([[Term(x**3,{0:1/(x-1)})],[Term(x**3,{0:x*x+x+1})]])
    assert r['rank']==1 and r['E'][0]==0 and r['E'][1]==3*z
    # All zero or finite-only families.
    r=normalize([[],[]],[{0:3},{sp.Rational(1,2):2}])
    assert r['rank']==0 and r['N']==2 and r['E']==[3,2*z]
    # Noncommutative division check with an Euler gauge and rational coefficient.
    a={0:1/(1-z),2:z**2}; b={0:z,1:z+1}
    q,rem=ldiv(a,b,3)
    assert plus(times(q,b,3),rem)==normop(a)
    # Actual coefficient identity for a mixed rational-cover example.
    families = [
        [Term((2*x-5)**3+sp.Rational(1,2),{0:(x+3)/(x-2),1:x*x},period=2,gauge=sp.Rational(-1,3)),
         Term((x+1)**4,{0:1/(x*x+1),1:x/(x-1)},period=2,bilateral=True)],
        [Term(x**3,{0:1}),Term((x-2)**4,{0:x/(x+1)},bilateral=True)],
    ]
    r=normalize(families)
    assert r['rank']==2 and r['N']==6
    N=r['N']; cutoff=300*N
    from collections import defaultdict
    def expdict(expr):
        out=defaultdict(lambda:sp.S.Zero)
        for term in sp.expand(expr).as_ordered_terms():
            coeff,power=term.as_coeff_exponent(z)
            assert power.is_integer
            if power<=cutoff:
                out[int(power)]+=coeff
        return {k:clean(v) for k,v in out.items() if clean(v)!=0}
    for i,family in enumerate(families):
        direct=defaultdict(lambda:sp.S.Zero)
        for term in family:
            # In this specific test all omitted |n|>20 have exponent>300.
            for n in range(-20 if term.bilateral else 1,21):
                w=clean(term.weights.get(n%term.period,0))
                den=sp.fraction(w)[1]
                if den.subs(x,n)==0:
                    continue
                e=sp.Rational(N)*(sp.sympify(term.P).subs(x,n)+term.gauge)
                assert e.q==1
                if e<=cutoff:
                    direct[int(e)]+=w.subs(x,n)
        expected={k:clean(v) for k,v in direct.items() if clean(v)!=0}
        model=r['E'][i]
        for j,(key,res,k) in enumerate(r['labels']):
            op=r['A'][i][j]
            if not op:
                continue
            P=sp.Poly.from_list(key[0],x)
            G=0
            # Normalized shapes here are scaled cubics/quartics; the
            # chosen 64-index prefix exceeds the cutoff plus gauge shifts.
            for n in range(1,65):
                if n%key[1]!=res:
                    continue
                exp=N*P.eval(n); den=r['L'].subs(T,P.eval(n))
                if den!=0 and exp<=cutoff+500*N:
                    G+=n**k/den*z**int(exp)
            model+=apply(op,G,N)
        assert expdict(model)==expected
    print('9 exact normalization / operator rank / finite correction tests passed')


if __name__=='__main__':
    run_tests()
