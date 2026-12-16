#!/usr/bin/env python3
"""Exact unscaled prescribed-factor construction, compressed palette counts.
All polynomial/linear-algebra work is over QQ; no graph expansion is needed.
"""
from collections import defaultdict
from itertools import product
from math import lcm
import sympy as s

X = s.symbols('X')
h = s.Rational(5, 4)

def poly(expr):
    return s.Poly(expr, X, domain=s.QQ)


def mul(items):
    out = poly(1)
    for item in items:
        out *= item
    return out


def residues(P, cs, singleton):
    qs = ([poly(X)] if singleton else []) + [poly(X**2+c) for c in cs]
    Q = mul(qs)
    a = -P.div(Q)[0].nth(0)
    terms = [(P*s.invert(Q.exquo(q),q)).rem(q) for q in qs]
    assert (poly(X-a)*Q + sum((r*Q.exquo(q) for q,r in zip(qs,terms)),poly(0))) == P
    u0 = terms.pop(0).nth(0) if singleton else s.Integer(0)
    return a,u0,[(r.nth(1),r.nth(0)) for r in terms],Q


def poles(d):
    singleton = d%2==0
    Qstar = poly(((1+X)**d-(-1)**d*(1-X)**d)/(2*d))
    cp = poly(sum(Qstar.nth(2*i+int(singleton))*(-X)**i for i in range((d-1-int(singleton))//2+1)))
    den = 16
    while True:
        cs = [(lo+hi)/2 for (lo,hi),mult in cp.intervals(eps=s.Rational(1,den)) if mult==1]
        if len(cs)==(d-1-int(singleton))//2 and all(c>0 for c in cs):
            _,u0,uv,_ = residues(poly((1+X)**d),cs,singleton)
            if (not singleton or u0>0) and all(u>abs(v)/h and (u+abs(v)/h)/2<c+h*h<u for c,(u,v) in zip(cs,uv)):
                return cs,singleton,u0,uv
        den *= 2


def expand_local(local):
    """Product of local state sums, omit all-zero term because total sum=0."""
    out = {}
    for term in product(*(a.items() for a in local)):
        p = tuple(x[0] for x in term)
        n = s.prod(x[1] for x in term)
        if any(p) and n:
            out[p] = int(n)
    return out


def add_scaled(dst, src, c):
    for p,n in src.items():
        dst[p] += c*n


def lattice(cs,singleton):
    """Return B and representations of B*M^(p-k)*X^k in the Phi lattice."""
    D = 2*len(cs)+int(singleton)
    # (homogeneous degree, normalized polynomial, local F-state coefficients)
    choices = [[(1,poly(X),{0:1}),(0,poly(1),{0:-1,1:1})]] if singleton else []
    for c in cs:
        choices.append([(2,poly(X**2+c),{0:1}),
                        (1,poly(4*X),{0:-3,1:1,2:1,3:1}),
                        (1,poly(5),{0:-1,1:3,2:-1,3:-1}),
                        (0,poly(2),{0:1,1:-1,2:-1,3:1})])
    buckets = [[] for _ in range(D)]
    for ch in product(*choices):
        deg = sum(t[0] for t in ch)
        if deg<D:
            buckets[deg].append((mul(t[1] for t in ch),[t[2] for t in ch]))
    reps = {}
    B = 1
    for p,bucket in enumerate(buckets):
        mat = s.Matrix([[f.nth(k) for f,_ in bucket] for k in range(p+1)])
        _, piv = mat.rref()
        assert len(piv)==p+1
        inv = mat[:,list(piv)].inv()
        expanded = [expand_local(bucket[i][1]) for i in piv]
        for k in range(p+1):
            row = defaultdict(lambda: s.Integer(0))
            for i,src in enumerate(expanded):
                add_scaled(row,src,inv[i,k])
            reps[p,k] = dict(row)
            B = lcm(B,*(int(s.denom(x)) for x in row.values()))
    reps = {key:{p:int(B*n) for p,n in row.items() if n} for key,row in reps.items()}
    # Mod-B monomials: every edge degree 0,1,2 and singleton 0,1.
    mods = [[(1,{0:1}),(0,{0:-1,1:1})]] if singleton else []
    for _ in cs:
        mods.append([(2,{0:1}),(1,{0:-1,1:1}),(0,{1:1,2:-1})])
    mod_reps = {}
    for ch in product(*mods):
        k = sum(t[0] for t in ch)
        if k<D and k not in mod_reps:
            mod_reps[k] = expand_local([t[1] for t in ch])
    assert len(mod_reps)==D
    return B,reps,mod_reps


def parameters(P,cs,singleton,u0,uv,B,reps,mod_reps,M):
    d,D=P.degree(),P.degree()-1
    H=int(M*h)
    C=[int(M*M*c) for c in cs]
    states=([2] if singleton else [])+[4]*len(cs)
    pats=[p for p in product(*(range(k) for k in states)) if any(p)]
    qs=([poly(X)] if singleton else [])+[poly(X**2+c) for c in C]
    Q=mul(qs)
    local=([[poly(X),poly(X+1)]] if singleton else [])+[
        [q,q+poly(X+H),q+poly(X-H-1),q+poly(2*X+1)] for q in qs[int(singleton):]]
    Phi={p:mul(local[j][i] for j,i in enumerate(p))-Q for p in pats}
    # Check every lattice representation at this M, including modular representatives.
    for (p,k),row in reps.items():
        assert sum((n*Phi[a] for a,n in row.items()),poly(0))==poly(B*M**(p-k)*X**k)
    for k,row in mod_reps.items():
        f=sum((n*Phi[a] for a,n in row.items()),poly(0))-poly(X**k)
        assert all(int(x)%B==0 for x in f.all_coeffs())
    # Leading marginal weights, positive with strict private-class slack.
    margins=([u0] if singleton else [])
    edge_margins=[]
    for c,(u,v) in zip(cs,uv):
        wb=min((u-abs(v)/h)/4,(u-c-h*h)/2)
        wp=(u-2*wb+v/h)/2
        wm=(u-2*wb-v/h)/2
        assert min(wp,wm,wb,u-wb-c-h*h,c+h*h-wp,c+h*h-wm)>0
        edge_margins.append((wp,wm,wb))
        margins.extend([wp,wm,wb])
    minw=min(margins)
    eta=minw/(2*len(pats))
    weights={p:eta for p in pats if sum(x!=0 for x in p)>1}
    desired=([(u0,)] if singleton else [])+edge_margins
    for j,vals in enumerate(desired):
        for i,v in enumerate(vals,1):
            p=tuple(i if k==j else 0 for k in range(len(states)))
            weights[p]=v-sum(w for a,w in weights.items() if a[j]==i)
            assert weights[p]>0
    # Fix multi-module and single-both classes. Solve basis singles exactly over QQ.
    A=-int(P.nth(d-1))-d*M
    target=poly(P.as_expr().subs(X,X+M))-poly(X-A)*Q
    fixed={p:M*M*w for p,w in weights.items() if sum(x!=0 for x in p)>1 or 3 in p}
    free=[p for p in pats if p not in fixed]
    assert len(free)==D
    residual=target-sum((n*Phi[p] for p,n in fixed.items()),poly(0))
    mat=s.Matrix([[Phi[p].nth(k) for p in free] for k in range(D)])
    sol=mat.inv()*s.Matrix([residual.nth(k) for k in range(D)])
    real={**fixed,**dict(zip(free,sol))}
    if min(real.values())<=0:
        return None
    # Round and repair all coefficients using the fixed lattice and base M digits.
    counts={p:int(s.floor(n+s.Rational(1,2))) for p,n in real.items()}
    E=target-sum((n*Phi[p] for p,n in counts.items()),poly(0))
    corr=defaultdict(int)
    for k in range(D):
        r=int(E.nth(k))%B
        add_scaled(corr,mod_reps[k],r)
    E-=sum((n*Phi[p] for p,n in corr.items()),poly(0))
    for k in range(D):
        coeff=int(E.nth(k))
        assert coeff%B==0
        z=coeff//B
        sign=-1 if z<0 else 1
        z=abs(z)
        for ell in range(D-k):
            if ell==D-k-1:
                digit=z
            else:
                z,digit=divmod(z,M)
            add_scaled(corr,reps[k+ell,k],sign*digit)
    for p,n in corr.items():
        counts[p]+=n
    if min(counts.values())<=0:
        return None
    assert target==sum((n*Phi[p] for p,n in counts.items()),poly(0))
    # Compute private palette classes from actual marginals and verify counts.
    c0=sum(counts.values())
    T=c0+A
    private=[]
    marginal=[]
    for j,q in enumerate(qs):
        ms=[sum(n for p,n in counts.items() if p[j]==i) for i in range(1,states[j])]
        marginal.append(ms)
        if singleton and j==0:
            private.append([A+1+ms[0]])
        else:
            c=C[j-int(singleton)]
            np,nm,nb=ms
            z1,z2,z12=-H,1+H,-H*H-H-c
            private.append([A+1+z12+np+nm+nb,z1-z12-nm,z2-z12-np])
    if min(x for row in private for x in row)<=0:
        return None
    N=c0+sum(sum(row) for row in private)
    b=N-T-M
    if b<=0:
        return None
    # Independently count extensions from private counts and pattern marginals.
    for y in range(1,d+2):
        tables=[]
        for j,(ms,es) in enumerate(zip(marginal,private)):
            if singleton and j==0:
                base=y+c0-ms[0]+es[0]-1
                tables.append([base,base+1])
            else:
                np,nm,nb=ms
                Eb,E1,E2=es
                pa=y+c0-np-nb+Eb+E1-1
                pb=y+c0-nm-nb+Eb+E2-1
                pc=y+c0-np-nm-nb+Eb-1
                base=pa*pb-pc
                tables.append([base,base+pb-1,base+pa-1,base+pa+pb])
        total=y*s.prod(t[0] for t in tables)+sum(n*s.prod(tables[j][i] for j,i in enumerate(p)) for p,n in counts.items())
        assert total==P.eval(N+y-b)
    return N,b,len(pats),max(abs(v) for v in corr.values())


def solve(P):
    cs,singleton,u0,uv=poles(P.degree())
    B,reps,mod_reps=lattice(cs,singleton)
    M=B*lcm(*(int(s.denom(x)) for x in [h,*cs]))
    while True:
        result=parameters(P,cs,singleton,u0,uv,B,reps,mod_reps,M)
        if result is not None:
            return M,B,result
        M*=2


if __name__=='__main__':
    cases=[X**2+X+1,X**3-2,X**4+X+1,X**5-X+1,(X**2+1)**3,
           X**7+X**2+3,X**8+X+2,X**9-X**4+1,X**10+X**3+1]
    for expr in cases:
        P=poly(expr)
        M,B,(N,b,patterns,correction)=solve(P)
        print(f'd={P.degree()} patterns={patterns} M={M} B={B} clique_digits={len(str(N))} correction_digits={len(str(correction))} PASS',flush=True)
