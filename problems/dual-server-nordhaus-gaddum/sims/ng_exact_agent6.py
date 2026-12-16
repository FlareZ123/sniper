#!/usr/bin/env python3
"""Deterministic necessary-clause generator for dual-server thresholds."""
import argparse
import gzip
import hashlib
import itertools
import pathlib
import shutil
import tempfile


def generate(n, a, b, d, small, output, extra=None):
    if not (2 <= a <= n and 2 <= b <= n and 0 <= d < n and small >= 1):
        raise ValueError('invalid parameters')
    full = (1 << n) - 1
    pop = int.bit_count
    def bits(S):
        return (i for i in range(n) if S >> i & 1)
    edge = {pair: j for j, pair in enumerate(itertools.combinations(range(n),2),1)}
    def e(v,w):
        return edge[tuple(sorted((v,w)))]
    var = len(edge)
    count = 0
    miss_ids = {}
    added = set()
    with tempfile.TemporaryFile(mode='w+b') as body:
        def new():
            nonlocal var
            var += 1
            return var
        def clause(*c):
            nonlocal count
            assert all(0 < abs(x) <= var for x in c)
            count += 1
            body.write((' '.join(map(str,c))+' 0\n').encode())
        def miss(side,v,C):
            assert C and not C >> v & 1
            key = side,v,C
            if key not in miss_ids:
                m = miss_ids[key] = new()
                zs = [e(v,w)*(1 if side else -1) for w in bits(C)]
                for z in zs:
                    clause(-m,z)
                clause(m,*(-z for z in zs))
            return miss_ids[key]
        def failure(side,R,B):
            assert R and B and not R & B and (R | B) <= full
            R,B = sorted((R,B))
            key = side,R,B
            if key in added:
                return
            added.add(key)
            clause(*(miss(side,v,C) for v in bits(full ^ (R|B)) for C in (R,B)))
        for j in range(1,n):
            clause(e(0,j) if j >= n-d else -e(0,j))
        if d:
            for v in range(n):
                for S in range(1,full+1):
                    if not (S >> v & 1) and pop(S)==n-d:
                        clause(*(e(v,w) for w in bits(S)))
        for i,j in itertools.combinations(range(1,n),2):
            prev = 0
            for k in range(n):
                if k in (i,j):
                    continue
                x,y = e(i,k),e(j,k)
                clause(*([-prev] if prev else []),-x,y)
                z = new()
                if prev:
                    clause(-z,prev)
                clause(-z,-x,y)
                clause(-z,x,-y)
                clause(*([-prev] if prev else []),-x,-y,z)
                clause(*([-prev] if prev else []),x,y,z)
                prev = z
        for side,k in ((1,b-1),(0,a-1)):
            for S in range(1,full+1):
                if pop(S)!=k:
                    continue
                R = (S-1)&S
                while R:
                    B = S^R
                    if R & (S & -S) and (side or min(pop(R),pop(B))<=small):
                        failure(side,R,B)
                    R = (R-1)&S
        if extra:
            if str(extra).endswith('.gz'):
                with gzip.open(extra,'rt') as f:
                    data=f.read()
            else:
                data=pathlib.Path(extra).read_text()
            for line in data.splitlines():
                R,B = map(int,line.split())
                if pop(R|B)!=a-1:
                    raise ValueError('extra witness has wrong selected cost')
                failure(0,R,B)
        body.seek(0)
        with open(output,'wb') as out:
            out.write(f'p cnf {var} {count}\n'.encode())
            shutil.copyfileobj(body,out)
    h=hashlib.sha256()
    with open(output,'rb') as f:
        for chunk in iter(lambda:f.read(1048576),b''):
            h.update(chunk)
    print(f'{var} variables {count} clauses sha256={h.hexdigest()}')

if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('n','a','b','d'):
        p.add_argument(name,type=int)
    p.add_argument('output')
    p.add_argument('--small',type=int,default=2)
    p.add_argument('--extra')
    args=p.parse_args()
    generate(args.n,args.a,args.b,args.d,args.small,args.output,args.extra)
