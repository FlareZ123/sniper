#!/usr/bin/env python3
"""Exact short-reset affine mixing checks (no numerical spectral claims)."""
from collections import deque
from itertools import product
import importlib.util
from pathlib import Path

spec = importlib.util.spec_from_file_location('mix', Path(__file__).with_name('residue-mixing-agent143.py'))
mix = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mix)


def check(K):
    m, H, R = 1 << K, 1 << (K-1), 2*K-2
    u, w, step, apply, S = mix.system(K)
    rho = (0,)*R + (1,)
    A = lambda b: ((b[R+1]-b[R]-1)//2) % H
    rows = [[1]]
    for n in range(1, R+3):
        rows.append([1]+[sum(rows[-1][i]*rows[i][j] for i in range(j,n)) % m for j in range(n)])
    coeff = [1]+[(-1)**i*((rows[R+1][i] if i<R+1 else 0)+rows[R+2][i])//2 for i in range(1,R+2)]
    D = lambda b: sum(c*x for c,x in zip(coeff,b))%H
    seen, todo = {u}, deque([u])
    while todo:
        b = todo.popleft()
        zero, one = step(b,0), step(b,1)
        assert D(b)%2 == 1 and (D(b)+D(zero))%4 == 2
        assert A(zero) == -A(b)%H and A(one) == (-A(b)+D(b))%H
        for c in (zero,one):
            if c not in seen:
                seen.add(c)
                todo.append(c)
    checks = 0
    for length in range(7):
        for v in product((0,1), repeat=length):
            values = [apply(S(y),v) for y in range(H)]
            maps = {word:[A(apply(b,word)) for b in values] for word in [(0,0),(0,1),(1,0),(1,1)]}
            for word, vals in maps.items():
                slope=(vals[1]-vals[0])%H
                assert slope%2==1
                assert all(x==(vals[0]+slope*y)%H for y,x in enumerate(vals))
                assert all(apply(b,word+rho)==S(x) for b,x in zip(values,vals))
            P,Q,Z=maps[(1,0)],maps[(0,1)],maps[(0,0)]
            inv={x:i for i,x in enumerate(P)}
            cycle=[inv[x] for x in Q]
            swap=[inv[x] for x in Z]
            assert all((c-y)%4==2 for y,c in enumerate(cycle))
            assert all((c-y)%2==1 for y,c in enumerate(swap))
            for start in [0,1]:
                orbit=set(); y=start
                while y not in orbit:
                    orbit.add(y); y=cycle[y]
                assert y==start and len(orbit)==H//2
            checks+=1
    print(f'K={K}: {len(seen)} reachable states, {checks} prefix families, {checks*H*4} affine reset-word evaluations PASS')

if __name__=='__main__':
    for K in range(3,8): check(K)
