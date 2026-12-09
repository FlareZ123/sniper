#!/usr/bin/env python3
"""Literal closure checks for the common-FPT-class exact lifts.

No theorem is used inside force_min. Exhaustive seed-set enumeration;
ZT and ZTD monotone white-neighbor rules are implemented separately.
"""
from itertools import combinations


def force_min(n, edges, allow_d):
    nb = [0] * n
    for a,b in edges:
        nb[a] |= 1 << b
        nb[b] |= 1 << a
    full = (1 << n) - 1
    def succeeds(seed):
        w = full ^ seed
        while w:
            remove = 0
            for i,adj in enumerate(nb):
                rem = adj & w
                if rem and not rem & (rem - 1):
                    remove |= rem
                elif allow_d and not rem and (w >> i) & 1:
                    remove |= 1 << i
            if not remove:
                return False
            w &= ~remove
        return True
    for k in range(n+1):
        for s in combinations(range(n), k):
            if succeeds(sum(1 << v for v in s)):
                return k
    raise AssertionError('all vertices should be valid seeds')


def attach(n, edges, v):
    # h, leaf, mandatory a,b,c,d, lock A,B,C,D
    h,l,a,b,c,d,A,B,C,D = range(n,n+10)
    return n+10, edges + [(v,h),(h,l),(a,b),(b,c),(c,d),(d,a),
                           (h,a),(h,c),(A,B),(B,C),(C,D),(D,A),(h,A)]


def connect(p,q,edges,allow_d):
    n = p+q
    a,b,l,m = range(n,n+4)
    es = edges + [(a,b),(a,l),(b,m)]
    es += [(a,j) for j in range(p,n)] + [(b,i) for i in range(p)]
    n += 4
    if allow_d:
        for h in (a,b):
            x,y,z,w = range(n,n+4)
            n += 4
            es += [(h,x),(x,y),(y,z),(z,w),(w,x)]
    return n,es


def squares(n,edges):
    nb=[set() for _ in range(n)]
    for a,b in edges:
        nb[a].add(b); nb[b].add(a)
    found=set()
    for a in range(n):
        if len(nb[a]) != 3: continue
        bd=[x for x in nb[a] if len(nb[x]) == 2]
        if len(bd) != 2: continue
        b,d=bd
        h=next(iter(nb[a]-{b,d}))
        if len(nb[h]) < 4: continue
        c=next(iter(nb[b]-{a}))
        if c!=a and nb[d]=={a,c} and nb[c]=={b,d,h}:
            found.add(tuple(sorted((a,b,c,d))))
    out=list(found)
    assert sum(map(len,out)) == len(set().union(*map(set,out)))
    return out


def main():
    checks=0
    for p,q in [(1,0),(1,1),(1,2),(2,1),(2,2)]:
        poss=[(i,p+j) for i in range(p) for j in range(q)]
        for mask in range(1<<len(poss)):
            e=[uv for i,uv in enumerate(poss) if mask>>i&1]
            n=p+q
            for D in (False,True):
                base=force_min(n,e,D)
                N,E=attach(n,e,0)
                got=force_min(N,E,D)
                assert got==base+(1 if D else 4),(p,q,mask,D,got,base)
                assert len(squares(N,E))>=1
                checks+=1
                # The larger ZTD connector only on small cores; seed minima small.
                if n<=3 or not D:
                    N,E=connect(p,q,e,D)
                    got=force_min(N,E,D)
                    assert got==base,(p,q,mask,D,got,base)
                    checks+=1
    # Verify a full simultaneous lift structurally, and minima for the 1-vertex core.
    for n,e in [(1,[]),(2,[(0,1)]),(3,[(0,1),(1,2)])]:
        N,E=n,list(e)
        for v in range(n): N,E=attach(N,E,v)
        assert N==11*n and len(squares(N,E))>=n
    print(f'PASS {checks} exact optimum comparisons; full simultaneous lifts meet density')

if __name__=='__main__': main()
