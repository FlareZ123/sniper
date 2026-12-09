#!/usr/bin/env python3
"""Exact greatest-support closure for prescribed stable alternating-lex trajectories.
No finite computation is a premise of the analytic extremal theorem.
"""
from itertools import permutations
from functools import lru_cache
from collections import Counter
import argparse
import time

class Model:
    def __init__(self, L):
        self.L = L
        self.N = 1 << L
        self.full = (1 << self.N) - 1
        self.identity = tuple(range(L))
        self.ones = [sum(1 << c for c in range(self.N) if c >> i & 1) for i in range(L)]

    @lru_cache(None)
    def column_order(self, pi):
        return tuple(sorted(range(self.N), key=lambda c: tuple((c >> i) & 1 for i in pi)))

    @lru_cache(None)
    def constraint(self, pi, x, y):
        seq = tuple((1 << c, not ((c >> x) & 1))
                    for c in self.column_order(pi) if ((c >> x) ^ (c >> y)) & 1)
        return seq, pi.index(x) < pi.index(y)

    @lru_cache(None)
    def transition(self, pi, sigma):
        return tuple(self.constraint(pi, x, y) for x, y in zip(sigma, sigma[1:]))

    def close(self, support, constraints):
        """Return largest subset of support satisfying all comparisons, or None."""
        while True:
            old = support
            for seq, tie_ok in constraints:
                for bit, good in seq:
                    if support & bit:
                        if not good:
                            support ^= bit
                        break
                else:
                    if not tie_ok:
                        return None
            if old == support:
                return support

    def row_sort(self, pi, support):
        cols = tuple(c for c in self.column_order(pi) if support >> c & 1)
        return tuple(sorted(pi, key=lambda x: tuple(c >> x & 1 for c in cols)))

    def path(self, support):
        pi = self.identity
        out = [pi]
        last = -1
        while True:
            sigma = self.row_sort(pi, support)
            if sigma == pi:
                return tuple(out)
            j = next(i for i, (x, y) in enumerate(zip(pi, sigma)) if x != y)
            assert j > last
            out.append(sigma)
            last, pi = j, sigma

    def pattern_group(self, support, rows, assignment=0):
        return tuple(c for c in range(self.N) if support >> c & 1 and
                     all((c >> x & 1) == (assignment >> i & 1) for i, x in enumerate(rows)))

    def check_one_spare(self, path, support, stats):
        for t in range(len(path)-1):
            pi, sigma = path[t:t+2]
            j = next(i for i, (x,y) in enumerate(zip(pi,sigma)) if x!=y)
            r = self.L-j
            rounds = len(path)-1-t
            if rounds < r-2 or r < 3:
                continue
            P = pi[:j]
            group = self.pattern_group(support,P)
            act = pi[j:]
            nconst = [c for c in self.column_order(pi) if c in group and
                      0 < sum(c>>x&1 for x in act) < r]
            if rounds >= r-1:
                assert len(group) <= 3, (path, group, 'maximal')
                stats['maximal'] += 1
                continue
            if not nconst:
                assert len(group)<=2
                stats['constant'] += 1
                continue
            v=nconst[0]
            B=tuple(x for x in act if not ((v>>x)&1))
            O=tuple(x for x in act if (v>>x)&1)
            b=act[0]
            if len(B)==2 and b in B:
                assert len(group)<=2**(r-1)+2
                stats['exceptional'] += 1
            else:
                assert len(group)<=10, (self.L,path,group,B,O,b)
                stats['ordinary'] += 1

    def enumerate_paths(self, validate_literal=True):
        best = [0] + [None]*(self.L-1)
        counts = Counter()
        stats = Counter()
        maximal_supports = {}
        def visit(path, last, support, constraints):
            depth = len(path)-1
            if depth:
                counts[depth]+=1
                missing=self.N-support.bit_count()
                if best[depth] is None or missing<best[depth]:
                    best[depth]=missing
                if validate_literal:
                    actual=self.path(support)
                    assert actual[:len(path)]==path
                    self.check_one_spare(path,support,stats)
                if self.L<=4:
                    maximal_supports[path]=support
            pi=path[-1]
            for tail in permutations(pi[last+1:]):
                sigma=pi[:last+1]+tail
                if sigma==pi:
                    continue
                j=next(i for i,(x,y) in enumerate(zip(pi,sigma)) if x!=y)
                new=constraints+self.transition(pi,sigma)
                result=self.close(support,new)
                if result is not None:
                    visit(path+(sigma,),j,result,new)
        visit((self.identity,),-1,self.full,())
        for d,cost in enumerate(best[1:],1):
            if self.L>=d+2:
                assert cost==2**(d+2)-3*d-4,(self.L,d,cost)
        return best,counts,stats,maximal_supports

def exhaustive_check(model, max_supports):
    seen={}
    for support in range(model.full+1):
        path=model.path(support)
        for i in range(2,len(path)+1):
            prefix=path[:i]
            seen[prefix]=seen.get(prefix,0)|support
    assert seen==max_supports,(len(seen),len(max_supports))
    return len(seen), model.full+1

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-rows',type=int,default=5)
    args=ap.parse_args()
    for L in range(2,args.max_rows+1):
        start=time.monotonic()
        M=Model(L)
        best,counts,stats,paths=M.enumerate_paths()
        print('rows',L,'minima',best,'feasible paths',dict(counts),'one-spare checks',dict(stats),flush=True)
        if L<=4:
            print('literal support census',exhaustive_check(M,paths),flush=True)
        print('seconds',round(time.monotonic()-start,3),flush=True)
