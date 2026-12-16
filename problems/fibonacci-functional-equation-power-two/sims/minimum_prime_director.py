"""Exact standard-library replay. No floating point, no external packages."""
from math import lcm, isqrt

def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))

def powers(x, p):
    s = [1]
    y = x
    while y != 1:
        s.append(y)
        y = y * x % p
    return s

def cosets(H, p):
    rep = [0] * p
    reps = []
    for r in range(1, p):
        if not rep[r]:
            reps.append(r)
            for h in H:
                rep[r * h % p] = r
    return rep, reps

def roots(p):
    return [r for r in range(1, p) if (r*r-r-1) % p == 0]

def scan(limit=3571):
    counts = [0]*4
    exceptions = []
    for p in range(2, limit):
        if not prime(p):
            continue
        rr = roots(p)
        if len(rr) != 2:
            counts[0] += 1
            continue
        a, b = rr
        A, B = powers(a, p), powers(b, p)
        L = lcm(len(A), len(B))
        H = powers(a*pow(b, -1, p) % p, p)
        d = len(H)
        k = (p-1)//L
        rep, reps = cosets(H, p)
        forbidden = {rep[p-1]}
        for t in range(1, L):
            at, bt = A[t % len(A)], B[t % len(B)]
            if at != 1 and bt != 1:
                forbidden.add(rep[(at-1)*pow((1-bt) % p, -1, p) % p])
        good = [r for r in reps if r not in forbidden]
        # Independent direct check of every ratio class at every split prime.
        direct = []
        for r in reps:
            s = {(A[t % len(A)] + r*B[t % len(B)]) % p for t in range(L)}
            if len(s) == L and 0 not in s:
                direct.append(r)
        assert good == direct, (p, good, direct)
        if k <= min((d-1)//2, (p-2)//4):
            counts[1] += 1
        elif not good:
            counts[2] += 1
        else:
            counts[3] += 1
            exceptions.append((p, a, b, L, d, k, len(good)))
    assert counts == [252, 244, 0, 3]
    assert exceptions == [(521,100,422,26,26,20,15),
                          (2161,47,2115,80,40,27,39),
                          (3001,123,2879,100,25,30,98)]
    print('counts (nonsplit or repeated, moment, collision, exceptions):', counts)
    print('exceptions:', exceptions)

def fixed_521(ell):
    p = 521
    a, b = roots(p)
    A, B = powers(a, p), powers(b, p)
    assert (len(A),len(B)) == (26,13)
    g = next(pow(x,(p-1)//ell,p) for x in range(2,p)
             if pow(x,(p-1)//ell,p) != 1)
    G = powers(g,p)
    assert len(G) == ell
    rep,reps = cosets(G,p)
    idx = {r:i for i,r in enumerate(reps)}
    H = powers(a*pow(b,-1,p) % p,p)
    assert len(H) == 26
    _,ratios = cosets(H,p)
    def mask(s):
        return sum(1 << idx[x] for x in set(s))
    ms = []
    for r in ratios:
        for u in reps:
            xs = [rep[u*(A[t%26]+r*B[t%13]) % p] for t in range(26)]
            if 0 not in xs and len(set(xs)) == 26:
                ms.append(mask(xs))
    _,bs = cosets(set(x*y % p for x in B for y in G),p)
    bm = [mask(rep[r*x % p] for x in B) for r in bs]
    _,ass = cosets(set(x*y % p for x in A for y in G),p)
    am = [mask(rep[r*x % p] for x in A) for r in ass]
    cap = len(reps)//26
    hist,weighted = [0]*(cap+1),[0]*(cap+1)
    def rec(i,M,k):
        if all((M & b) in (0,b) for b in bm):
            hist[k] += 1
            weighted[k] += 2**sum(not (M & a) for a in am)
        if k == cap:
            return
        for j in range(i,len(ms)):
            if not (M & ms[j]):
                rec(j+1,M|ms[j],k+1)
    rec(0,0,0)
    assert (len(ms),hist,weighted) == ({5:(104,[1,0,0,0,0],[16,0,0,0,0]),
                                      13:(0,[1,0],[1048576,0])}[ell])
    print('p=521, ell=',ell,'mixed quotient cycles=',len(ms),
          'extendible collections=',hist,'fixed count=',sum(weighted),
          'residue=',sum(weighted)%ell)

if __name__ == '__main__':
    scan()
    fixed_521(5)
    fixed_521(13)
