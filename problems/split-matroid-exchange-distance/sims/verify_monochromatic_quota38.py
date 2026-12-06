#!/usr/bin/env python3
"""Literal implementation of the analytic all-rank disjoint-quota theorem.
Random checks are corroboration, not an exhaustive proof. Python stdlib only.
"""
from collections import Counter, defaultdict
from itertools import permutations
import random


def solve(X, Y, color):
    X, Y = list(map(set, X)), list(map(set, Y))
    k, r = len(X), len(X[0])
    assert r >= 3 and k >= 1
    assert all(len(B) == r and len({color[x] for x in B}) >= 2 for B in X+Y)
    assert len(set.union(*X)) == k*r == len(set.union(*Y))
    assert set.union(*X) == set.union(*Y)
    loc = {x:i for i,B in enumerate(X) for x in B}
    target = {x:i for i,B in enumerate(Y) for x in B}
    path, stats = [], Counter()

    def swap(a,b):
        i,j = loc[a],loc[b]
        assert i != j and a in X[i] and b in X[j]
        X[i].remove(a); X[i].add(b)
        X[j].remove(b); X[j].add(a)
        loc[a],loc[b] = j,i
        assert len({color[x] for x in X[i]}) >= 2
        assert len({color[x] for x in X[j]}) >= 2
        path.append((a,b))

    def plan(i):
        A = sorted(X[i]-Y[i]); B = sorted(Y[i]-X[i]); d = len(A)
        if d == 0: return ('fixed',)
        by = defaultdict(list)
        for b in B: by[loc[b]].append(b)
        orig = {j:Counter(color[x] for x in X[j]) for j in by}
        rem = {j:Counter(color[x] for x in X[j]-set(bs)) for j,bs in by.items()}
        for c,n in Counter(color[a] for a in A).items():
            cap = sum(min(len(bs),r-1-rem[j][c]) for j,bs in by.items())
            if cap < n:
                Q = d-cap
                charge = [j for j,bs in by.items()
                          if sum(color[b]!=c for b in bs)>r-1-orig[j][c]]
                assert Q == len(charge)
                return ('one' if Q == 1 else 'hard',c,A,B,by,charge)
        # A tiny exact matching implementation, used only for the test ranks.
        # The proof allows replacing this with capacitated max flow.
        slots = [j for j,bs in by.items() for _ in bs]
        assign = defaultdict(list)
        for pp in permutations(A):
            assign.clear()
            for j,a in zip(slots,pp): assign[j].append(a)
            if all(max((rem[j]+Counter(color[a] for a in aa)).values())<r
                   for j,aa in assign.items()): break
        else: raise AssertionError('Hall contradiction')
        pairs = []
        for j,bs in by.items():
            aa, bb = list(assign[j]), list(bs)
            for a in aa[:]:
                b = next((b for b in bb if color[b]==color[a]),None)
                if b is not None:
                    pairs.append((a,b)); aa.remove(a); bb.remove(b)
            pairs.extend(zip(aa,bb))
        return ('direct',pairs)

    def fix(i,P,active):
        start = len(path)
        if P[0]=='fixed': pass
        elif P[0]=='direct':
            pending = P[1][:]
            while pending:
                m = next((m for m,(a,b) in enumerate(pending)
                          if len({color[x] for x in X[i]-{a}|{b}})>=2),None)
                assert m is not None
                a,b = pending.pop(m); swap(a,b)
        else:
            _,c,A,B,by,charge=P
            assert P[0]=='one' and all(color[a]==c for a in A) and len(charge)==1
            j=charge[0]; b=next(b for b in by[j] if color[b]!=c)
            direct=[z for z in B if z!=b]
            reserved=Counter(loc[z] for z in direct if color[z]!=c)
            h=next(h for h in active if h!=i and
                   sum(color[x]==c for x in X[h])+reserved[h]<r-1)
            assert h!=j
            x=next(x for x in X[h] if color[x]!=c and x not in B)
            a=A[0]
            if len({color[z] for z in X[i]-{a}|{x}})>=2:
                swap(a,x); swap(x,b)
                for a,z in zip(A[1:],direct): swap(a,z)
                stats['one_buffer']+=1
            else:
                assert len(A)==1
                f=next(iter(X[i]-{a})); assert color[f]==color[x]
                swap(f,b); swap(a,x); swap(x,f)
                stats['three_swap_buffer']+=1
        assert X[i]==Y[i] and len(path)-start<=r
        stats[P[0]]+=1

    def permute(tokens):
        # tokens: one representative per row, initially at its original row.
        for a in tokens:
            while loc[a]!=target[a]:
                j=target[a]
                b=next(b for b in tokens if loc[b]==j)
                swap(a,b)
                # a has reached its target. Iterate over all remaining tokens.
                assert loc[a]==target[a]

    active=set(range(k))
    while len(active)>1:
        plans={i:plan(i) for i in sorted(active)}
        good=next((i for i in plans if plans[i][0]!='hard'),None)
        if good is not None:
            fix(good,plans[good],active); active.remove(good); continue
        # All rows are obstructed by the certificate test. Derive and check
        # the equality structure, then perform r independent permutation sorts.
        hard={i:P[1] for i,P in plans.items()}
        assert all(len(P[2])==r and len(P[-1])==2 for P in plans.values())
        big={i:sorted(x for x in X[i] if color[x]==hard[i]) for i in active}
        assert all(len(B)==r-1 for B in big.values())
        small={i:next(iter(X[i]-set(big[i]))) for i in active}
        for i in active:
            assert len({target[x] for x in big[i]})==1
            assert hard[target[small[i]]]==hard[i]
            assert hard[target[big[i][0]]]==color[small[i]]
        assert {target[x] for x in small.values()}==active
        assert {target[B[0]] for B in big.values()}==active
        start=len(path)
        permute(list(small.values()))
        for j in range(r-1): permute([B[j] for B in big.values()])
        assert len(path)-start<=r*(len(active)-1)
        stats['all_hard']+=1
        break
    assert X==Y and len(path)<=r*(k-1)
    return len(path), stats


def main():
    rng=random.Random(381306); totals=Counter(); cases=0
    for r in range(3,9):
        for k in range(2,10):
            for _ in range(350):
                color=[rng.randrange(rng.choice((2,3,4,5,8))) for _ in range(r*k)]
                X=[list(range(i*r,(i+1)*r)) for i in range(k)]
                p=list(range(r*k));rng.shuffle(p)
                Y=[p[i*r:(i+1)*r] for i in range(k)]
                if any(len({color[x] for x in B})==1 for B in X+Y): continue
                _,s=solve(X,Y,color);totals.update(s);cases+=1
        # Structured all-hard equality witness: h cycles the 3 colors,
        # g swaps the two rows of each hard color.
        X=[list(range(i*r,(i+1)*r)) for i in range(6)]
        color=[None]*(6*r);Y=[[] for _ in X]
        for i,B in enumerate(X):
            c,t=divmod(i,2);d=(c+1)%3
            for a in B[:-1]: color[a]=c;Y[2*d+t].append(a)
            color[B[-1]]=d;Y[2*c+1-t].append(B[-1])
        _,s=solve(X,Y,color);assert s['all_hard']==1;totals.update(s);cases+=1
        # Force the three-swap buffer: both fixed remainder and every
        # helper non-c token have color p, while b has a third color.
        X=[list(range(i*r,(i+1)*r)) for i in range(3)]
        color=[0]*(r-1)+[1]+[1]*(r-1)+[2]+[0]*(r-1)+[1]
        a,b,x=r-1,2*r-1,2*r
        Y=[set(row) for row in X]
        Y[0].remove(a);Y[0].add(b)
        Y[1].remove(b);Y[1].add(x)
        Y[2].remove(x);Y[2].add(a)
        _,s=solve(X,Y,color);assert s['three_swap_buffer']==1;totals.update(s);cases+=1
    print('PASS',cases,'literal disjoint instances; branch counts',dict(totals))

if __name__=='__main__': main()
