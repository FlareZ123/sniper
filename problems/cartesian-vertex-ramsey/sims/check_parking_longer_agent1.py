#!/usr/bin/env python3
"""Independent graph check of circular parking C10 exclusion and C14 example.

Uses direct word moves and normalized flow colors; representatives are all
sorted words with m symbols from {0,...,m-1}.  Every coordinate orbit has a
sorted representative, so searching cycles through these covers all vertices.
"""
from itertools import combinations_with_replacement
from functools import lru_cache
import argparse


def run(m, length, stop_first=False):
    @lru_cache(maxsize=None)
    def color(hist):
        q = [0]*m
        s = 0
        for i, ai in enumerate(hist):
            s += ai-1
            q[i] = s
        return (sum(q)-m*min(q)) % 2

    @lru_cache(maxsize=500000)
    def neighbors(w):
        a = [0]*m
        for i in w: a[i] += 1
        c = color(tuple(a))
        out = []
        for p, i in enumerate(w):
            for j in {(i-1)%m, (i+1)%m}:
                a[i] -= 1; a[j] += 1
                if color(tuple(a)) == c:
                    out.append(w[:p]+(j,)+w[p+1:])
                a[i] += 1; a[j] -= 1
        return tuple(out)

    def cycle(root):
        target = set(neighbors(root))
        if len(target)<2: return None
        def dfs(path, seen):
            u=path[-1]
            # Every word-coordinate differing from root needs a move to return.
            if sum(x!=y for x,y in zip(u,root)) > length-len(path)+1:
                return None
            if len(path)==length:
                return path if u in target else None
            for v in neighbors(u):
                if v not in seen:
                    r=dfs(path+[v],seen|{v})
                    if r is not None: return r
            return None
        return dfs([root],{root})

    roots=0; hits=0; example=None
    for w in combinations_with_replacement(range(m),m):
        roots+=1
        r=cycle(w)
        if r is not None:
            hits+=1
            if example is None: example=r
            if stop_first: break
    return roots,hits,example,neighbors.cache_info()


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--orders',type=int,nargs='+',default=[3,5,7])
    ap.add_argument('--length',type=int,default=10)
    ap.add_argument('--stop-first',action='store_true')
    args=ap.parse_args()
    for m in args.orders:
        roots,hits,example,info=run(m,args.length,args.stop_first)
        print(f'm={m} length={args.length} representative roots={roots} hit roots={hits} cache={info}',flush=True)
        if example: print('example:', example,flush=True)
        if not args.stop_first and args.length==10: assert hits==0
