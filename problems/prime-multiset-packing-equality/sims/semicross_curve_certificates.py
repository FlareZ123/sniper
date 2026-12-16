#!/usr/bin/env python3
"""Exhaust normalized complete mappings, quotient by explicit curve symmetries,
and emit necessary-extension CNFs. Python 3, no dependencies."""
import argparse
import collections
import hashlib
import itertools
import json
from pathlib import Path


def orthomorphisms(p):
    a = [0] * p
    def dfs(i, used, plus):
        if i == p:
            yield tuple(a)
            return
        for x in range(1, p):
            y = (x + i) % p
            if not (used >> x & 1 or plus >> y & 1):
                a[i] = x
                yield from dfs(i + 1, used | 1 << x, plus | 1 << y)
    yield from dfs(1, 1, 1)


def orbit(h, p):
    pts = [(x, y, (-x-y) % p) for x, y in enumerate(h)]
    for w in pts:
        ds = [tuple((v[i]-w[i]) % p for i in range(3)) for v in pts]
        for a in range(1, p):
            for i, j in itertools.permutations(range(3), 2):
                out = [0] * p
                for v in ds:
                    out[a*v[i] % p] = a*v[j] % p
                yield tuple(out)


def classify(p):
    pending = set(orthomorphisms(p))
    total = len(pending)
    linear = 0
    classes = []
    while pending:
        h = min(pending)
        o = set(orbit(h, p))
        assert o <= pending
        pending -= o
        if all(h[i] == i*h[1] % p for i in range(p)):
            linear += len(o)
        else:
            classes.append((len(o), h))
    assert linear == p-2
    assert total == linear + sum(n for n, _ in classes)
    if p == 11:
        assert total == 3441
        assert [n for n, _ in classes] == [330,330,660,660,660,66,330,66,330]
    return total, classes


def instance(p, h):
    code = {(u,v,(-u-v) % p) for u,v in enumerate(h)}
    words = []
    groups = collections.defaultdict(list)
    for t in range(1,p):
        for u,v in itertools.product(range(p),repeat=2):
            w = (-t-u-v) % p
            y = (u,v,w)
            if any(tuple((y[j]+(t if j==i else 0)) % p for j in range(3)) in code
                   for i in range(3)):
                continue
            x = y+(t,)
            n = len(words)
            words.append(x)
            for i,j in itertools.combinations(range(4),2):
                groups[(i,j,x[i],x[j])].append(n)
    assert len(words) == p*(p-1)*(p-3)
    assert all(len(g) == p-3 for g in groups.values())
    return words,list(groups.values())


def write_cnf(p,h,path):
    words,gs = instance(p,h)
    ncolor = p-3
    nv = len(words)*ncolor
    clauses = []
    def exact(l):
        clauses.append(tuple(l))
        clauses.extend((-u,-v) for u,v in itertools.combinations(l,2))
    def var(w,c):
        return w*ncolor+c+1
    for w in range(len(words)):
        exact([var(w,c) for c in range(ncolor)])
    for g in gs:
        for c in range(ncolor):
            exact([var(w,c) for w in g])
    for c,w in enumerate(gs[0]):
        clauses.append((var(w,c),))
    with open(path,'w',encoding='ascii',newline='\n') as f:
        f.write(f'p cnf {nv} {len(clauses)}\n')
        f.writelines(' '.join(map(str,c))+' 0\n' for c in clauses)
    digest=hashlib.sha256(path.read_bytes()).hexdigest()
    print(path,nv,len(clauses),digest,flush=True)
    return digest


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--p',type=int,default=11)
    ap.add_argument('--out',type=Path,required=True)
    ap.add_argument('--class-index',type=int)
    ap.add_argument('--linear-control',action='store_true')
    a=ap.parse_args()
    a.out.mkdir(parents=True,exist_ok=True)
    total,classes=classify(a.p)
    print('normalized',total,'nonlinear orbits',len(classes),flush=True)
    (a.out/'classes.json').write_text(json.dumps(classes,indent=2)+'\n')
    for i,(_,h) in enumerate(classes):
        if a.class_index is None or a.class_index==i:
            write_cnf(a.p,h,a.out/f'curve{i}.dimacs')
    if a.linear_control:
        write_cnf(a.p,tuple(range(a.p)),a.out/'linear.dimacs')


if __name__=='__main__':
    main()
