#!/usr/bin/env python3
"""Exact diagnostic for the four-distance residue-path folding theorem."""
from math import gcd


def rank4(t, g4):
    """Rank of integer t by distance to center g4/4; g4 must be odd."""
    k, q = divmod(g4, 4)
    t -= k
    if q == 1:
        return 2*t-1 if t > 0 else -2*t
    assert q == 3
    return 2*t-2 if t > 0 else 1-2*t


def unit_sum(total, n):
    assert abs(total) <= n
    return ([1 if total >= 0 else -1] * abs(total) + [0] * (n-abs(total)))


def construct(N, p, half):
    """Use doubled residues 2r and quadrupled actual centers 4Gamma."""
    assert 0 < p < N and gcd(N,p) == 1 and half in (0,1)
    R = list(range(half, 2*N, 2))
    D = lambda r: (-r) % (2*N)
    S = lambda r: (2*p-r) % (2*N)
    fixedD = [r for r in R if D(r) == r]
    fixedS = [r for r in R if S(r) == r]
    assert len(fixedD) + len(fixedS) == 2
    root = fixedD[0] if fixedD else fixedS[0]
    path, kinds = [root], []
    while True:
        u = path[-1]
        nex = [(z,k) for z,k in [(D(u),'D'),(S(u),'S')]
               if z != u and (len(path)==1 or z != path[-2])]
        if not nex:
            break
        assert len(nex)==1
        v,k = nex[0]
        path.append(v); kinds.append(k)
        assert len(path) <= N
    assert len(path)==N and len(set(path))==N
    h = N//2
    if len(fixedD)==2:
        init = N; target = N; eps = unit_sum(h-p,h)
    elif len(fixedS)==2:
        init = 2*p+N; target = 2*p-N; eps = unit_sum(h-p,h-1)
    else:
        init = N; target = 2*p+N; eps = unit_sum(h-p,h)
    G4={root:init}; e=iter(eps)
    for u,v,k in zip(path,path[1:],kinds):
        wanted = 2*N if k=='D' else 4*p+2*N*next(e)
        G4[v] = wanted-G4[u]
    assert G4[path[-1]] == target and next(e,None) is None
    assert all((G4[r]-2*r)%N==0 for r in R)
    g4={r:(G4[r]-2*r)//N for r in R}
    assert all(g%2==1 for g in g4.values())
    return {r:i for i,r in enumerate(path)}, g4


def diagnostic(nmax=65, span=16):
    cases = vertices = checks = 0
    for N in range(2,nmax+1):
        for p in range(1,N):
            if gcd(N,p)!=1: continue
            for half in (0,1):
                j,g4=construct(N,p,half)
                def phi(x2):
                    t,r=divmod(x2,2*N)
                    return rank4(t,g4[r]),j[r]
                vals=range(-2*N*span+half, 2*N*span+half,2)
                assert len(set(map(phi,vals)))==len(vals)
                cases += 1; vertices += len(vals)
                for x2 in vals:
                    x,i=phi(x2)
                    for a in (0,p,N):
                        y2=2*a-x2
                        if y2==x2: continue
                        y,k=phi(y2)
                        assert (x,i)!=(y,k)
                        assert abs(x-y)<=1 and abs(i-k)<=1
                        checks+=1
    print(f'PASS {cases} residue hosts; {vertices} vertex images; {checks} oriented nonloop edge checks')


if __name__=='__main__':
    diagnostic()
