#!/usr/bin/env python3
"""Independent exact Smith diagnostics for the odd-primary A4 cone theorem.
Uses original unshifted monomials, monic hub reduction and literal edge ideals;
never assumes the translated a,b relations, token reduction or retraction.
Requirements: Python 3, networkx, sympy. Default: every atlas rim on <=5
vertices and cycles through 7. Unit pivots preserve the integral cokernel;
For odd-primary profiles, dividing a row by its common power of two is
valid over Z[1/2]; Smith normal form of the residual matrix then obtains
the exact odd-primary invariant factors.
"""
import argparse
import itertools as it
from collections import Counter, defaultdict, deque
from functools import lru_cache
import networkx as nx
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def normalize(r):
    if r:
        k = min((abs(v) & -abs(v)).bit_length()-1 for v in r.values())
        if k:
            for i in r:
                r[i] >>= k
    return r

def smith_profile(basis, rows):
    """Free rank and odd-primary Smith factors by localized unit pivots."""
    rows = [normalize(dict(r)) for r in rows]
    col = defaultdict(set)
    for i, r in enumerate(rows):
        for k in r:
            col[k].add(i)
    queue = deque(i for i, r in enumerate(rows) if any(abs(v) == 1 for v in r.values()))
    pivots = 0
    while queue:
        i = queue.popleft()
        r = rows[i]
        units = [k for k, v in r.items() if abs(v) == 1]
        if not units:
            continue
        # All choices are valid integral pivots. Low hub powers first.
        p = min(units)
        c = r[p]
        for k in r:
            col[k].discard(i)
        del r[p]
        rows[i] = {}
        pivots += 1
        for j in list(col[p]):
            s = rows[j]
            a = s.pop(p)
            col[p].discard(j)
            for k, v in r.items():
                b = s.get(k, 0) - a*c*v
                if b:
                    s[k] = b
                    col[k].add(j)
                else:
                    s.pop(k, None)
                    col[k].discard(j)
            normalize(s)
            if any(abs(v) == 1 for v in s.values()):
                queue.append(j)
    rows = [r for r in rows if r]
    if not rows:
        return len(basis) - pivots, Counter()
    active = sorted(set().union(*map(set, rows)))
    idx = {x: j for j, x in enumerate(active)}
    mat = [[0]*len(active) for _ in rows]
    for i, r in enumerate(rows):
        for k, v in r.items():
            mat[i][idx[k]] = v
    D = smith_normal_form(Matrix(mat), domain=ZZ)
    diagonal = [abs(int(D[i,i])) for i in range(min(D.shape))]
    rank = sum(d != 0 for d in diagonal)
    return len(basis)-pivots-rank, odd(Counter(d for d in diagonal if d>1))


def odd(factors):
    out = Counter()
    for d, n in factors.items():
        while d % 2 == 0:
            d //= 2
        if d > 1:
            out[d] += n
    return out


@lru_cache(None)
def reduce_y(h, k):
    """x^h y^k in Z[x,y]/(x^4, x^3+x^2y+xy^2+y^3)."""
    if h >= 4:
        return ()
    if k < 3:
        return ((h,k,1),)
    out = defaultdict(int)
    for i in (1,2,3):
        for a,b,v in reduce_y(h+i,k-i):
            out[a,b] -= v
    return tuple((a,b,v) for (a,b),v in out.items() if v)


def cone_four(G):
    """All grades of the A4 graph ring of a cone, literal F4 rim relations."""
    n = len(G)
    basis, rows = defaultdict(list), defaultdict(list)
    for h in range(4):
        for s in it.product(range(3), repeat=n):
            basis[h+sum(s)].append((h,s))
    for i,j in G.edges():
        rem = [v for v in range(n) if v not in (i,j)]
        for ext in it.product(range(3), repeat=n-2):
            for h in range(4):
                # Multiplication by one endpoint suffices since (yi-yj)F4=0.
                for k in range(3):
                    row = defaultdict(int)
                    for a in range(4):
                        for h1,a1,v1 in reduce_y(h,a+k):
                            for h2,b1,v2 in reduce_y(h1,3-a):
                                s = [0]*n
                                for q,v in zip(rem,ext):
                                    s[q]=v
                                s[i],s[j]=a1,b1
                                row[h2,tuple(s)] += v1*v2
                    row = {s:v for s,v in row.items() if v}
                    if row:
                        rows[h+sum(ext)+k+3].append(row)
    return basis, rows


def cubic_quotient(G):
    """Literal Q3(H)/(triangle products), all grades, no localization."""
    n = len(G)
    basis,rows = defaultdict(list),defaultdict(list)
    for s in it.product(range(3),repeat=n):
        basis[sum(s)].append(s)
    for i,j in G.edges():
        rem = [v for v in range(n) if v not in (i,j)]
        for ext in it.product(range(3), repeat=n-2):
            for k in range(3):
                row = {}
                for a in range(3):
                    if a+k >= 3:
                        continue
                    s = [0]*n
                    for q,v in zip(rem,ext):
                        s[q]=v
                    s[i],s[j]=a+k,2-a
                    row[tuple(s)]=1
                if row:
                    rows[sum(ext)+k+2].append(row)
    triangles = [tr for tr in it.combinations(range(n),3) if all(G.has_edge(i,j) for i,j in it.combinations(tr,2))]
    for d, bs in basis.items():
        for s in bs:
            if any(all(s[v] for v in tr) for tr in triangles):
                rows[d].append({s:1})
    return basis,rows


def compare(G):
    G=nx.convert_node_labels_to_integers(G)
    rb,rr=cone_four(G)
    tb,tr=cubic_quotient(G)
    result={}
    for d in sorted(rb):
        _,r=smith_profile(rb[d],rr[d])
        _,t=smith_profile(tb[d-3],tr[d-3])
        assert odd(r)==odd(t), (G.edges(),d,r,t)
        if odd(r):
            result[d]=odd(r)
    return len(rb),result


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--atlas-max',type=int,default=5)
    p.add_argument('--cycle-max',type=int,default=7)
    args=p.parse_args()
    graphs=grades=0
    for G in nx.graph_atlas_g():
        if len(G)>args.atlas_max:
            continue
        count,_=compare(G)
        graphs+=1;grades+=count
    print('atlas PASS',graphs,'graphs,',grades,'grades',flush=True)
    for n in range(3,args.cycle_max+1):
        count,actual=compare(nx.cycle_graph(n))
        expected = {(n+9)//2:Counter({3:1})} if n>=5 and n%2 else {}
        assert actual==expected,(n,actual,expected)
        print('cycle PASS',n,count,actual,flush=True)
