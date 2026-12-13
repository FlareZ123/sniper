"""Independent exact center-layer solver and checks for Casselgren--Masre P3.1.
Python stdlib; optional NetworkX for small-tree census. All reported score
comparisons use Fraction or integer costs, never floating point.
"""
from fractions import Fraction as Q
from itertools import product
import random


def smawk(rows, cols, key):
    """Unique minima of a totally monotone rectangular matrix, using its oracle."""
    if not rows:
        return {}
    assert cols
    reduced = []
    for c in cols:
        while reduced and key(rows[len(reduced)-1], c) < key(rows[len(reduced)-1], reduced[-1]):
            reduced.pop()
        if len(reduced) < len(rows):
            reduced.append(c)
    ans = smawk(rows[1::2], reduced, key)
    pos = {c: i for i, c in enumerate(reduced)}
    lo = 0
    for i in range(0, len(rows), 2):
        hi = pos[ans[rows[i+1]]] if i+1 < len(rows) else len(reduced)-1
        r = rows[i]
        ans[r] = min((reduced[j] for j in range(lo, hi+1)), key=lambda c: key(r, c))
        lo = hi
    return ans


def balanced(f, k, l):
    q, r = divmod(l, k)
    return (k-r)*f[q] + (r*f[q+1] if r else 0)


def lower_D(n, delta, D, f, w, fast=True):
    """f[x] is cost of degree x+1; w[e] is eccentricity weight."""
    R, rad = D//2, (D+1)//2
    C = delta-1
    # (k, m, need): m vertices strictly below layer; absent = infeasible.
    nxt = {(k, 0, 0): k*f[0]*w[D] for k in range(2, n+1)}
    for t in range(R-1, 0 if D%2 == 0 else -1, -1):
        out = {}
        for m in range(2, n-1):
            rows = list(range(2, n-m+1))
            for z, tail_z, sat in ((0,0,False),(1,1,False),(1,0,True)):
                lower = C+1 if sat else 2
                cols = [l for l in range(lower,m+1) if (l,m-l,tail_z) in nxt]
                if not rows or not cols:
                    continue
                def key(k, l):
                    if l > C*k:
                        return (1, 0, l)
                    x = f[C]+balanced(f,k-1,l-C) if sat else balanced(f,k,l)
                    return (0, w[rad+t]*x+nxt[l,m-l,tail_z], l)
                minima = smawk(rows, cols, key) if fast else {k:min(cols,key=lambda l:key(k,l)) for k in rows}
                for k, l in minima.items():
                    invalid, val, _ = key(k,l)
                    if not invalid:
                        state = k,m,z
                        if state not in out or val < out[state]:
                            out[state] = val
        nxt = out
    if D%2:
        return nxt.get((2,n-2,1))
    choices = [f[k-1]*w[rad]+nxt[k,n-1-k,int(k<delta)]
               for k in range(2,min(delta,n-1)+1) if (k,n-1-k,int(k<delta)) in nxt]
    return min(choices) if choices else None


def upper(n, delta, a, b):
    c=delta-2
    vals=[]
    for D in range(2,n):
        K=n-D-1
        if not c<=K<=c*(D-1):
            continue
        q,r=divmod(K,c)
        ecc=sorted((max(i,D-i) for i in range(1,D)),reverse=True)
        ks=[c]*q+([r] if r else [])+[0]*(D-1-q-bool(r))
        vals.append(2*D**b+sum(Q(k+2)**a*e**b+k*(e+1)**b for e,k in zip(ecc,ks)))
    return max(vals)


def check_smawk():
    rng=random.Random(31005)
    tests=0
    for _ in range(500):
        n=rng.randrange(2,61); C=rng.randrange(1,10)
        # Arbitrary convex integer cost f, not just negative powers.
        slopes=sorted(rng.randrange(-100,101) for _ in range(C))
        f=[rng.randrange(-100,101)]
        for s in slopes: f.append(f[-1]+s)
        rows=sorted(rng.sample(range(2,n+1),rng.randrange(1,n)))
        cols=sorted(rng.sample(range(2,n+1),rng.randrange(1,n)))
        g={l:rng.randrange(-10000,10001) for l in cols}
        scale=rng.randrange(1,20)
        for sat in (False,True):
            js=[l for l in cols if not sat or l>=C+1]
            if not js: continue
            def key(k,l):
                if l>C*k: return (1,0,l)
                val=f[C]+balanced(f,k-1,l-C) if sat else balanced(f,k,l)
                return (0,scale*val+g[l],l)
            got=smawk(rows,js,key)
            want={k:min(js,key=lambda l:key(k,l)) for k in rows}
            assert got==want,(rows,js,C,sat,got,want)
            tests+=len(rows)
    return tests


def check_trees():
    import networkx as nx
    cases=0; graphs=0; diam_checks=0
    params=[(-1,1),(-1,3),(-2,1),(-3,2),(-5,1)]
    for n in range(4,13):
        extrema={}
        for T in nx.nonisomorphic_trees(n):
            degree=dict(T.degree()); delta=max(degree.values())
            if delta==2: continue
            ecc=nx.eccentricity(T); D=max(ecc.values()); graphs+=1
            for a,b in params:
                val=sum(Q(degree[v])**a*ecc[v]**b for v in T)
                key=(delta,D,a,b)
                if key not in extrema: extrema[key]=[val,val]
                else:
                    extrema[key][0]=min(extrema[key][0],val)
                    extrema[key][1]=max(extrema[key][1],val)
        for delta,(a,b) in product(range(3,n),params):
            f=[Q(i+1)**a for i in range(delta)]
            w=[i**b for i in range(n)]
            ds=[(D,v) for (d,D,aa,bb),v in extrema.items() if (d,aa,bb)==(delta,a,b)]
            if not ds: continue
            vals=[]
            for D in range(2,n):
                result=lower_D(n,delta,D,f,w)
                brute=extrema.get((delta,D,a,b))
                assert result==(brute[0] if brute is not None else None),(n,delta,D,a,b,result,brute)
                assert result==lower_D(n,delta,D,f,w,False)
                diam_checks+=1
                if result is not None: vals.append(result)
            assert min(vals)==min(v[0] for _,v in ds)
            assert upper(n,delta,a,b)==max(v[1] for _,v in ds)
            cases+=1
    return cases,graphs,diam_checks


if __name__=='__main__':
    print('SMAWK row checks',check_smawk())
    print('tree cases, graphs, diameter checks',check_trees())
