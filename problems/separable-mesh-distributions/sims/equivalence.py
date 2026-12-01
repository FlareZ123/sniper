#!/usr/bin/env python3
"""Exact classification of length-two mesh-pattern distributions.

Uses D2 symmetries preserving the increasing underlying pattern, exact
histograms, and elimination of proper algebraic systems. Non-D-finite
cross-orbit equivalences (37,97) and (101,325) are established separately
in the manuscript. Dependencies: SymPy, NetworkX.
"""
from collections import Counter, defaultdict
from itertools import product
import argparse,json,os,sys,subprocess,concurrent.futures
import sympy as sp
from mesh_dp import dp,params
from mesh_algebraic import bounded
from reduce_system import reduce
from time import perf_counter

x,t,z=sp.symbols('x t z')
K=sp.QQ.frac_field(x,t)


def transform(m,f):
    return sum(1<<(3*i+j) for a,b in product(range(3),repeat=2) if m>>(3*a+b)&1 for i,j in [f(a,b)])


def orbit(m):
    return sorted({transform(m,f) for f in (lambda a,b:(a,b),lambda a,b:(2-a,2-b),lambda a,b:(b,a),lambda a,b:(2-b,2-a))})


def reps():return sorted({min(orbit(m)) for m in range(512)})


def alg(m):return any(map(bounded,params(m,0)[:2]))


def histogram_groups(N=9):
    groups=defaultdict(list)
    for m in reps():
        groups[tuple(tuple(sorted(c.items())) for c in dp(m,0,N))].append(m)
    return sorted(groups.values())


def normalize(P):
    return sp.Poly(P,z,domain=K).monic().as_expr()


def eliminate(mask):
    out,eq,blocks,cstates=reduce(mask,0)
    variables=sorted(set.union(*blocks),key=str)
    es=[v-eq[v] for v in variables]+[z-out]
    while True:
        choice=None
        for i,E in enumerate(es):
            for v in sorted(E.free_symbols&set(variables),key=str):
                if sp.degree(E,v)!=1:continue
                coeff=sp.Poly(E,v).coeff_monomial(v)
                if coeff.free_symbols&set(variables+[z]):continue
                choice=(i,v,sp.cancel(v-E/coeff));break
            if choice:break
        if choice is None:break
        i,v,repl=choice
        es=[sp.cancel(E.subs(v,repl)) for j,E in enumerate(es) if j!=i]
        variables.remove(v)
    es=[sp.fraction(sp.cancel(E))[0] for E in es]
    if not variables:return normalize(es[0])
    G=sp.groebner(es,*variables,z,domain=K,order='grevlex')
    if not G.is_zero_dimensional:
        G=sp.groebner(es,*variables,z,domain=K,order='lex')
    else:
        G=G.fglm('lex')
    cand=[f.as_expr() for f in G.polys if not (f.as_expr().free_symbols&set(variables))]
    if not cand:raise ValueError('no elimination polynomial')
    return normalize(sp.Poly(cand[0],z,domain=K).sqf_part().as_expr())


def poly_xz(P):
    """Clear rational x,t coefficient denominators, retain polynomial."""
    return sp.fraction(sp.cancel(P))[0].expand()


def truncate_mul(a,b,N):
    c=[0]*(N+1)
    for i,u in enumerate(a):
        if u:
            for j,v in enumerate(b[:N-i+1]):
                if v:c[i+j]+=u*v
    return c


def valuation_at_2(P, h, N):
    """Upper bound on x-valuation from t=2 exact series substitution.

    Return None if no nonzero coefficient found through N. Input P polynomial
    in x,t,z. h is the exact coefficient histogram sequence (through N).
    """
    P=sp.Poly(P.subs(t,2),x,z,domain=sp.QQ)
    f=[sum(c*2**k for k,c in h[i].items()) for i in range(N+1)]
    powers=[[1]+[0]*N]
    for j in range(max(P.degree(z),0)):
        powers.append(truncate_mul(powers[-1],f,N))
    a=[0]*(N+1)
    for (i,j),c in P.terms():
        if i<=N:
            for k,v in enumerate(powers[j][:N-i+1]):a[i+k]+=c*v
    return next((i for i,c in enumerate(a) if c),None)


def certificate(mask,N=9):
    P=eliminate(mask)
    # Factor over Q(x,t)[z]; normalize each factor separately.
    factors=[normalize(f.as_expr()) for f,k in sp.factor_list(sp.Poly(P,z,domain=K))[1]]
    h=dp(mask,0,N)
    possible=[f for f in factors if valuation_at_2(poly_xz(f),h,N) is None]
    if len(possible)!=1:raise ValueError(f'{len(possible)} surviving factors of {len(factors)}')
    f=possible[0]
    pf=poly_xz(f)
    # primitive integer polynomial up to rational scalar; canonical monic over K
    d=valuation_at_2(sp.diff(pf,z),h,N)
    if d is None:raise ValueError('derivative valuation exceeds comparison window')
    return dict(mask=mask,polynomial=str(f),primitive=str(pf),degree=int(sp.degree(f,z)),derivative_bound=d,window=N)


def worker(m,timeout):
    cmd=[sys.executable,__file__,'--mask',str(m)]
    s=perf_counter()
    try:
        p=subprocess.run(cmd,capture_output=True,text=True,timeout=timeout)
        if p.returncode:return dict(mask=m,error=p.stderr[-2000:] or p.stdout[-2000:],time=perf_counter()-s)
        ans=json.loads(p.stdout);ans['time']=perf_counter()-s;return ans
    except subprocess.TimeoutExpired:return dict(mask=m,error='timeout',time=perf_counter()-s)


def run_all(outfile,timeout=60,workers=4):
    # Safe restart: reuse completed successful certificates.
    cache={}
    if os.path.exists(outfile):
        with open(outfile) as f:
            for l in f:
                c=json.loads(l)
                if 'polynomial' in c:cache[c['mask']]=c
    masks=sorted({m for g in histogram_groups(5) if len(g)>1 and alg(g[0]) and g != [22,28] for m in g} - cache.keys())
    print('running',len(masks),'remaining certificates',flush=True)
    with open(outfile,'a') as f,concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
        futures={pool.submit(worker,m,timeout):m for m in masks}
        for fut in concurrent.futures.as_completed(futures):
            c=fut.result();print(c['mask'],c.get('degree'),c.get('error','')[:200],round(c['time'],2),flush=True)
            f.write(json.dumps(c,sort_keys=True)+'\n');f.flush()


def compare(outfile):
    cache={}
    for l in open(outfile):
        c=json.loads(l)
        if 'polynomial' in c:cache[c['mask']]=c
    groups=histogram_groups(5)
    assert groups==histogram_groups(9)
    assert len(groups)==103 and sum(alg(g[0]) for g in groups)==59
    assert [g for g in groups if not alg(g[0]) and len(g)>1]==[[37,97],[101,325]]
    out1,eq1,_,_=reduce(22);out2,eq2,_,_=reduce(28)
    assert (out1,eq1)==(out2,eq2)
    ok=0
    for group in groups:
        if not alg(group[0]) or len(group)==1 or group==[22,28]:continue
        P=[normalize(sp.sympify(cache[m]['polynomial'])) for m in group]
        assert all(sp.cancel(p-P[0])==0 for p in P[1:]),group
        for m in group:
            h=dp(m,0,9)
            d=valuation_at_2(sp.diff(poly_xz(P[0]),z),h,9)
            assert d is not None and d<=4,(m,d)
        ok+=1
    assert ok==31
    print('103 classes, 59 algebraic, 44 non-D-finite; 31 elimination equalities, one exact system identity, two direct identities')
    lookup={m:i for i,g in enumerate(groups) for r in g for m in orbit(r)}
    same=defaultdict(list)
    for m in range(512):
        if lookup[m]==lookup[transform(m,lambda x,y:(x,2-y))]:same[lookup[m]].append(m)
    assert sum(map(len,same.values()))==124 and len(same)==31 and sum(alg(v[0]) for v in same.values())==20
    print('124 same-shade pairs in 31 classes (20 algebraic, 11 non-D-finite)')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--mask',type=int)
    p.add_argument('--run')
    p.add_argument('--compare')
    p.add_argument('--timeout',type=int,default=60)
    p.add_argument('--workers',type=int,default=4)
    args=p.parse_args()
    if args.mask is not None:print(json.dumps(certificate(args.mask),sort_keys=True))
    elif args.run:run_all(args.run,args.timeout,args.workers)
    elif args.compare:compare(args.compare)
    else:print(histogram_groups())
