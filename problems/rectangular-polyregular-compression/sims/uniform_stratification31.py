"""Finite global certificates and bounded-background decision for stable moments.

F maps a sorted tuple of multiindices to an exact coefficient. Cell coordinates
are None (free) or a fixed integer. Reuse the exact formal-polynomial routines
from multitail_dominance31.py. Exponential finite checks, not a practical bound.
"""
from collections import defaultdict
from itertools import product
from math import comb
from random import Random
from multitail_dominance31 import clean, plus, mul, prod, negative_maximal


def face(F,h,groups,individuals):
    free=[(i,c) for i,t in enumerate(individuals) for c in range(h) if t[c] is None]
    one=((0,)*len(free),tuple(() for _ in groups))
    def moment(alpha):
        r=defaultdict(int)
        for g,t in enumerate(groups):
            a=tuple(alpha[c] for c in range(h) if t[c] is None)
            coeff=1
            for c,x in enumerate(t):
                if x is not None: coeff*=x**alpha[c]
            gs=list(one[1]); gs[g]=(a,)
            r[(one[0],tuple(gs))]+=coeff
        for i,t in enumerate(individuals):
            coeff=1
            for c,x in enumerate(t):
                if x is not None: coeff*=x**alpha[c]
            e=tuple(alpha[c] if i==j else 0 for j,c in free)
            r[(e,one[1])]+=coeff
        return clean(r)
    return plus(*((coef,prod([moment(a) for a in mon],one)) for mon,coef in F.items()))


def shift(p,T,M):
    r=defaultdict(int)
    for (e,groups),coeff in p.items():
        one=((0,)*len(e),tuple(() for _ in groups))
        q={one:coeff}
        for i,n in enumerate(e):
            z={}
            for j in range(n+1):
                a=list(one[0]); a[i]=j
                z[(tuple(a),one[1])]=comb(n,j)*T**(n-j)
            q=mul(q,z)
        for i,group in enumerate(groups):
            for a in group:
                z={}
                for b in product(*(range(n+1) for n in a)):
                    c=T**(sum(a)-sum(b))
                    for x,y in zip(a,b): c*=comb(x,y)
                    gs=list(one[1]); gs[i]=(b,)
                    z[(one[0],tuple(gs))]=c
                    if not any(b): z[one]=c*M
                q=mul(q,z)
        for u,c in q.items(): r[u]+=c
    return clean(r)


def cells(h,T):
    return list(product([None]+list(range(T)),repeat=h))


def global_certificate(F,h,T,M):
    cs=cells(h,T)
    for states in product(range(-1,M),repeat=len(cs)):
        gs=[c for c,s in zip(cs,states) if s==-1]
        xs=[c for c,s in zip(cs,states) for _ in range(max(s,0))]
        p=shift(face(F,h,gs,xs),T,M)
        if any(c<0 for c in p.values()): return False,(gs,xs,p)
    return True,None


def bounded_certificate(F,h,B,T,M):
    R=max(map(len,F),default=0)
    cs=cells(h,T)
    for r in range(R+1):
        for b in range(B+1):
            for choice in product(cs,repeat=r+b):
                p=face(F,h,choice[:r],choice[r:])
                p={u:c for u,c in p.items() if all(u[1])}
                q=shift(p,T,M)
                if any(c<0 for c in q.values()): return False,(choice[:r],choice[r:],q)
    return True,None


def negative_search(F,h,B,N):
    R=max(map(len,F),default=0)
    cs=cells(h,N+1)
    for r in range(R+1):
        for b in range(B+1):
            for choice in product(cs,repeat=r+b):
                p=face(F,h,choice[:r],choice[r:])
                u=negative_maximal(p)
                if u is not None: return choice[:r],choice[r:],u,p[u]
    return None


def decide_bounded(F,h,B):
    """Theorem 2: terminates, assuming the value promise in the manuscript."""
    N=1
    while True:
        w=negative_search(F,h,B,N)
        if w is not None: return 'negative',w
        if bounded_certificate(F,h,B,N,N)[0]: return 'positive',(N,N)
        N+=1


def original_eval(F,blocks):
    ans=0
    for mon,c in F.items():
        v=c
        for a in mon: v*=sum(prod_int(x**n for x,n in zip(t,a)) for t in blocks)
        ans+=v
    return ans


def prod_int(xs):
    v=1
    for x in xs: v*=x
    return v


def eval_shifted(p,groups,individuals,group_cells,individual_cells,T,M):
    ys=[t[c]-T for t,cell in zip(individuals,individual_cells) for c,x in enumerate(cell) if x is None]
    local=[[tuple(t[c]-T for c,x in enumerate(cell) if x is None) for t in ts] for ts,cell in zip(groups,group_cells)]
    ans=0
    for (e,gs),coeff in p.items():
        v=coeff*prod_int(x**n for x,n in zip(ys,e))
        for ts,g in zip(local,gs):
            for a in g:
                v*=sum(prod_int(x**n for x,n in zip(t,a)) for t in ts) if any(a) else len(ts)-M
        ans+=v
    return ans


def main():
    # (m-3)^2, (p1-2)^2, p1(p1-1), p2(p2-1), constant, bad cross-block pair.
    ex=[({((0,),(0,)):1,((0,),):-6,():9},1,1,3),
        ({((1,),(1,)):1,((1,),):-4,():4},1,2,2),
        ({((1,),(1,)):1,((1,),):-1},1,1,1),
        ({((2,),(2,)):1,((2,),):-1},1,1,1),
        ({():7},1,1,1)]
    certs=0
    for F,h,T,M in ex:
        for t in range(T,T+3):
            for m in range(M,M+3):
                assert global_certificate(F,h,t,m)[0],(F,t,m)
                certs+=1
        assert decide_bounded(F,h,1)[0]=='positive'
    bad={((1,),(1,)):1,((2,),):-1}
    assert decide_bounded(bad,1,0)[0]=='negative'
    for T in (1,2,3):
        for M in (1,2,3): assert not global_certificate(bad,1,T,M)[0]
    # F2 from the strict-arity family, in two colors.
    bad2={tuple(sorted(((1,0),(1,0),(0,2)))):1,
          tuple(sorted(((0,1),(0,1),(2,0)))):1,
          tuple(sorted(((2,0),(0,2)))):-1,
          tuple(sorted(((2,1),(1,2)))):1}
    w=negative_search(bad2,2,0,1)
    assert w is not None and len(w[0])==2
    # Full-support coefficients and direct numerical expansion replays.
    rng=Random(3112026); replays=0
    for _ in range(160):
        h=rng.randrange(1,3);T=rng.randrange(1,4);M=rng.randrange(1,4)
        F=defaultdict(int)
        for __ in range(6):
            mon=tuple(sorted(tuple(rng.randrange(3) for c in range(h)) for ___ in range(rng.randrange(4))))
            F[mon]+=rng.randrange(-5,6)
        F=clean(F); cs=cells(h,T)
        gc=[rng.choice(cs) for __ in range(rng.randrange(4))]
        ic=[rng.choice(cs) for __ in range(rng.randrange(4))]
        def block(c): return tuple(T+rng.randrange(4) if x is None else x for x in c)
        groups=[[block(c) for __ in range(M+rng.randrange(4))] for c in gc]
        individuals=[block(c) for c in ic]
        q=shift(face(F,h,gc,ic),T,M)
        assert eval_shifted(q,groups,individuals,gc,ic,T,M)==original_eval(F,[t for g in groups for t in g]+individuals)
        replays+=1
        # Exact-support decomposition with all subsets, independent of shifts.
        full=face(F,h,gc,ic); vals=0
        for S in product((False,True),repeat=len(gc)):
            part={u:c for u,c in full.items() if tuple(map(bool,u[1]))==S}
            vals+=eval_shifted(shift(part,T,M),groups,individuals,gc,ic,T,M)
        assert vals==original_eval(F,[t for g in groups for t in g]+individuals)
        replays+=1
    print('global certificate refinement checks:',certs)
    print('negative certificate tests: 9 thresholds; bounded witness tests: 2')
    print('exact shift and support-decomposition replays:',replays)


if __name__=='__main__': main()
