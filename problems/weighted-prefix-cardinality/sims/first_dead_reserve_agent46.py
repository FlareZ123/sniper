"""Exact rational diagnostics for the last-root/first-dead identity.

Usage: python first_dead_reserve_agent46.py [--samples N]
No empirical test is used in the proof. Only stdlib is required.
"""
from collections import deque
from fractions import Fraction as Q
from itertools import combinations, product
import argparse
import random

P = Q(2, 3)
W = {'a': P, 'b': 1-P}
ROOT = (-1, 0)


def mass(w):
    return P**w.count('a') * (1-P)**w.count('b')


def ud(code):
    # Sardinas-Patterson residual search, independent of the flower graph.
    todo = deque(y[len(x):] for x in code for y in code
                 if x != y and y.startswith(x))
    seen = set()
    while todo:
        t = todo.popleft()
        if not t:
            return False
        if t in seen:
            continue
        seen.add(t)
        for c in code:
            if c.startswith(t):
                todo.append(c[len(t):])
            if t.startswith(c):
                todo.append(t[len(c):])
    return True


def step(code, active, letter):
    out = []
    for i, j in active:
        if (i,j) == ROOT:
            out.extend(ROOT if len(w) == 1 else (k,1)
                       for k,w in enumerate(code) if w[0] == letter)
        elif code[i][j] == letter:
            out.append(ROOT if j+1 == len(code[i]) else (i,j+1))
    assert len(out) == len(set(out)), (code,active,letter,out)
    return frozenset(out)


def graph(code):
    # Flag x records a proper root prefix in the current x-run.
    s0 = (frozenset([ROOT]), False, False)
    states, ids, edges = [s0], {s0: 0}, []
    for active, fa, fb in states:
        row = []
        for x in 'ab':
            t = step(code,active,x)
            if not t:
                row.append(-1)
                continue
            s = (t, (fa or ROOT in active) if x=='a' else False,
                    (fb or ROOT in active) if x=='b' else False)
            if s not in ids:
                ids[s] = len(states)
                states.append(s)
            row.append(ids[s])
        edges.append(row)
    return states, edges


def solve(mat):
    n = len(mat)
    for i in range(n):
        k = next(k for k in range(i,n) if mat[k][i])
        mat[i],mat[k] = mat[k],mat[i]
        d = mat[i][i]
        mat[i] = [v/d for v in mat[i]]
        for j in range(n):
            if i != j and mat[j][i]:
                d = mat[j][i]
                mat[j] = [v-d*w for v,w in zip(mat[j],mat[i])]
    return [r[-1] for r in mat]


def occupation(edges, delta):
    n = len(edges)
    mat = [[Q(i == j) for j in range(n)] + [delta if i==0 else Q(0)]
           for i in range(n)]
    for i,row in enumerate(edges):
        for k,j in enumerate(row):
            if j >= 0:
                mat[j][i] -= W['ab'[k]]
    return solve(mat)


def local_slack(code, active):
    completions = list(code) + [code[i][j:] for i,j in active if (i,j)!=ROOT]
    assert len(completions) == len(set(completions))
    minimal = [w for w in completions if not any(w != v and w.startswith(v)
                                                for v in completions)]
    return 1-sum(map(mass,minimal),Q(0))


def audit(code):
    assert code and ud(code) and all('b' in c for c in code)
    F = sum(map(mass,code),Q(0))
    delta = 1-F
    assert delta>0
    states,edges = graph(code)
    occ = occupation(edges,delta)
    roots = [i for i,s in enumerate(states) if ROOT in s[0]]
    assert all(v>=0 for v in occ)
    assert sum(occ[i] for i in roots)==1
    assert sum(occ[i]*local_slack(code,states[i][0]) for i in roots)==delta
    assert sum(occ[i]*W['ab'[k]] for i,row in enumerate(edges)
               for k,j in enumerate(row) if j<0)==delta
    K = max(map(len,code))
    bound = Q(0)
    for k,x in enumerate('ab'):
        if any(set(c)=={x} for c in code):
            continue
        p = W[x]
        chain,terminal,eta,unary = Q(0),Q(0),Q(0),Q(0)
        for i in roots:
            j,L = i,0
            offsets = [0]
            while True:
                j = edges[j][k]
                L += 1
                assert L<=2*K
                if j<0:
                    break
                if ROOT in states[j][0]:
                    offsets.append(L)
            if len(offsets)==1:
                assert L<=K
                terminal += occ[i]*p**L
            if not states[i][k+1]:
                m = occ[i]*sum(p**t for t in offsets)
                chain += m
                eta += m*p**max(0,L-K)
                unary += occ[i]*p**L
        assert chain==1
        assert terminal==unary
        assert unary >= (1-p)*p**K*eta
        bound += unary
    assert bound<=delta
    return len(states),bound/delta


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--samples',type=int,default=300)
    args=ap.parse_args()
    words=[''.join(w) for n in range(1,5) for w in product('ab',repeat=n)
           if 'b' in w]
    cnt=mx=0
    for n in range(1,4):
        for code in combinations(words,n):
            if ud(code):
                for c in (code,tuple(w[::-1] for w in code)):
                    m,_=audit(c);cnt+=1;mx=max(mx,m)
    rng=random.Random(461210)
    for _ in range(args.samples):
        while True:
            code=tuple(sorted(set(''.join(rng.choices('ab',k=rng.randint(1,8)))
                                  for _ in range(rng.randint(1,6)))))
            if all('b' in c for c in code) and ud(code):
                break
        for c in (code,tuple(w[::-1] for w in code)):
            m,_=audit(c);cnt+=1;mx=max(mx,m)
    for K in (2,4,8):
        code=tuple('a'*j+'b' for j in range(K))
        _,ratio=audit(code)
        assert ratio==1  # prefix-free spine is sharp for unary sum
    print(f'PASS: {cnt} oriented UD codes; max {mx} nondead states; 3 sharp spines')


if __name__=='__main__':
    main()
