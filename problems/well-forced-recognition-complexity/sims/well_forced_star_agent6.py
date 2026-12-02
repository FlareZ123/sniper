#!/usr/bin/env python3
"""Direct finite diagnostics for the marked-stopping star reduction."""
from itertools import combinations, product
from random import Random


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def remaining(rows, white):
    while white:
        for row in rows:
            hit = row & white
            if hit and not (hit & (hit - 1)):
                white ^= hit
                break
        else:
            break
    return white


def marked_stop(rows, n, x):
    for y in range(1, 1 << n):
        if y >> x & 1 and all((r & y).bit_count() != 1 for r in rows):
            if not remaining(rows, y ^ (1 << x)):
                return y
    return None


def star(rows, n, x, t):
    logical = [r for r in rows for _ in range(t)] + [1 << x]
    aug = [r | (1 << (n+i)) for i, r in enumerate(logical)]
    aug.append(((1 << len(logical))-1) << n)
    return aug, n + len(logical)


def transpose(rows, n):
    return [sum(1 << j for j, r in enumerate(rows) if r >> i & 1)
            for i in range(n)]


def spectrum(rows, n):
    good = bytearray(1 << n)
    good[0] = 1
    full = (1 << n)-1
    for w in range(1, 1 << n):
        for r in rows:
            hit = w & r
            if hit and not hit & (hit-1):
                good[w] = good[w ^ hit]
                break
    sizes = {n-w.bit_count() for w in range(1 << n) if good[w]
             and all(not good[w | (1 << i)] for i in bits(full ^ w))}
    return sizes


def minimal(rows, n, seed):
    full = (1 << n)-1
    assert not remaining(rows, full ^ seed)
    for i in list(bits(seed)):
        q = seed ^ (1 << i)
        if not remaining(rows, full ^ q):
            seed = q
    assert all(remaining(rows, full ^ (seed ^ (1 << i))) for i in bits(seed))
    return seed


def sat_matrix(nvar, clauses):
    def rail(i, sign):
        return 3 << (1 + 4*i + (0 if sign else 2))
    rows = []
    for i in range(nvar):
        t, f = rail(i, True), rail(i, False)
        rows += [t, f, 1 | (t & -t) | (f & -f)]
    for clause in clauses:
        r = 1
        for lit in clause:
            r |= rail(abs(lit)-1, lit > 0)
        rows.append(r)
    return rows, 1+4*nvar, rail


def solutions(nvar, clauses):
    return [a for a in product((False, True), repeat=nvar)
            if all(any(a[abs(l)-1] == (l > 0) for l in cl) for cl in clauses)]


def graph_from_matrix(rows, n):
    adj = [0]*(n+len(rows))
    for j, r in enumerate(rows):
        adj[n+j] = r
        for i in bits(r):
            adj[i] |= 1 << (n+j)
    return adj


def row_twins(rows, n, split=False):
    adj = graph_from_matrix([r for r in rows for _ in (0,1)], n)
    if split:
        for i in range(n):
            adj[i] |= ((1 << n)-1) ^ (1 << i)
    return adj


def row_seed(n, m):
    return (1 << (n+1)) | sum(1 << (n+2*j) for j in range(m))


def twins(adj):
    return [sum(3 << (2*j) for j in bits(r)) for r in adj for _ in (0,1)]


def ordinary_remaining(adj, white):
    full = (1 << len(adj))-1
    while white:
        before = white
        for i in bits(full ^ white):
            hit = adj[i] & white
            if hit and not hit & (hit-1):
                white ^= hit
        if white == before:
            break
    return white


def verify_ordinary(adj, seed):
    full = (1 << len(adj))-1
    assert ordinary_remaining(adj, full ^ seed) == 0
    for i in bits(seed):
        assert ordinary_remaining(adj, full ^ (seed ^ (1 << i))) != 0


def lift(seed, base_n):
    return sum((3 if seed >> i & 1 else 1) << (2*i) for i in range(base_n))


def witness(rows, n, x, y, t):
    aug, N = star(rows, n, x, t)
    j = sum(1 << (n+t*k+i) for k,r in enumerate(rows) if r & y for i in range(t))
    seed = minimal(aug, N, ((1 << n)-1)^y | j)
    assert seed & j == j and seed.bit_count() > n
    return seed


def main():
    instances = masks = 0
    for n in range(1,4):
        for m in range(1,4):
            for rows in combinations(range(1,1 << n),m):
                if any(not any(r >> i & 1 for r in rows) for i in range(n)):
                    continue
                aug,N=star(rows,n,0,n+1)
                a=marked_stop(rows,n,0)
                spec=spectrum(aug,N)
                assert min(spec)==n and (len(spec)>1)==(a is not None), (rows,spec,a)
                assert spectrum(transpose(aug,N),len(aug))=={1}
                instances+=1; masks+=(1<<N)+(1<<len(aug))
    rng=Random(6012)
    fcount=graphcount=0
    cases=[(1,[(1,)]),(1,[(1,),(-1,)]),(2,[(1,2),(-1,2),(-2,)])]
    for _ in range(48):
        k=rng.randint(1,3)
        cases.append((k,[tuple(rng.choice(tuple(range(1,k+1))+tuple(range(-k,0))) for _ in range(3))
                         for _ in range(rng.randint(0,7))]))
    for k, clauses in cases:
        rows,n,rail=sat_matrix(k,clauses)
        sols=solutions(k,clauses)
        actual=marked_stop(rows,n,0)
        assert (actual is not None)==bool(sols)
        if sols:
            for a in sols:
                y=1|sum(rail(i,v) for i,v in enumerate(a))
                assert all((r&y).bit_count()!=1 for r in rows)
                assert all(not remaining(rows,y^(1<<i)) for i in bits(y))
            assert actual is not None
        fcount+=1
        if graphcount<7:
            aug,N=star(rows,n,0,n+1)
            adj=twins(graph_from_matrix(aug,N)); base_n=N+len(aug)
            # All original columns plus one row seed; ordinary lift is minimal.
            small=((1<<n)-1)|(1<<N)
            verify_ordinary(adj,lift(small,base_n))
            if actual is not None:
                big=witness(rows,n,0,actual,n+1)|(1<<N)
                assert big.bit_count()>small.bit_count()
                verify_ordinary(adj,lift(big,base_n))
            for split in (False,True):
                adj2=row_twins(aug,N,split)
                rs=row_seed(N,len(aug))
                verify_ordinary(adj2,((1<<n)-1)|rs)
                if actual is not None:
                    verify_ordinary(adj2,(big & ((1<<N)-1))|rs)
            graphcount+=1
    print(f'PASS: {instances} exhaustive small incidence systems, {masks} masks, '
          f'{fcount} SAT matrices, {3*graphcount} actual ordinary graph realizations')

if __name__=='__main__':
    main()
