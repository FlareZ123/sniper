"""Independent diagnostic of the four-generator classification, seed 621207.
No finite computation is used for the analytic necessity or sufficiency proof.
"""
import itertools as it
import random

SIGNATURES = (1, 2, 3, 5, 6, 9, 10, 7, 11, 15)
CROSS = (5, 6, 9, 10)

def covers(masks):
    n = 0
    for s in masks:
        n |= s
    return n == 15


def minimal_types(present):
    return [s for k in range(1, len(present)+1) for s in it.combinations(present,k)
            if covers(s) and all(not covers(s[:i]+s[i+1:]) for i in range(k))]


def component_rows(gens, masks):
    rows = []
    by_type = {s: [i for i,t in enumerate(masks) if s==t] for s in set(masks)}
    for types in minimal_types(sorted(by_type)):
        for supp in it.product(*(by_type[s] for s in types)):
            proj = [tuple(g[i] for i in supp) for g in gens]
            weights = tuple(min(p[j] for p in proj if p[j] and sum(x>0 for x in p)==1)
                            for j in range(len(supp)))
            assert all(any(a>=b for a,b in zip(p,weights)) for p in proj)
            rows.append((supp,weights))
    return rows


def compositions(k):
    return [(u,v,q,k-u-v-q) for u in range(k+1) for v in range(k-u+1)
            for q in range(k-u-v+1)]


def check(gens, masks, rows, caps, k):
    symbolic = all(sum(caps[j]//w for j,w in zip(supp,weights))>=k
                   for supp,weights in rows)
    ordinary = any(all(sum(n*g[j] for n,g in zip(ns,gens))<=c for j,c in enumerate(caps))
                   for ns in compositions(k))
    assert ordinary==symbolic,(gens,masks,rows,caps,k)
    return symbolic


def main():
    rng=random.Random(621207)
    total=accept=rows_checked=0
    for _ in range(500):
        masks=[]
        for sig in SIGNATURES:
            count=rng.randrange(1 if sig in CROSS+(3,) else 0,3)
            masks.extend([sig]*count)
        cols=[]
        for sig in masks:
            w=rng.randint(1,5)
            cols.append([rng.randint(1,5) if sig==3 else w if sig&(1<<i) else 0
                         for i in range(4)])
            if sig==3: cols[-1][2:]=[0,0]
        gens=list(zip(*cols))
        assert all(any(x>y for x,y in zip(g,h)) for i,g in enumerate(gens)
                   for j,h in enumerate(gens) if i!=j)
        rows=component_rows(gens,masks)
        rows_checked+=len(rows)
        for _ in range(25):
            k=rng.randrange(1,9)
            caps=tuple(rng.randrange(0,6*k+1) for _ in masks)
            total+=1
            accept+=check(gens,masks,rows,caps,k)
        # Also test literal generator products, guaranteed acceptance.
        for _ in range(5):
            k=rng.randrange(1,9)
            ns=rng.choice(compositions(k))
            caps=tuple(sum(n*g[j] for n,g in zip(ns,gens)) for j in range(len(masks)))
            total+=1
            accept+=check(gens,masks,rows,caps,k)
    print('PASS',total,'monomial tests;',accept,'accepts;',rows_checked,'pure projection rows')

if __name__=='__main__': main()
