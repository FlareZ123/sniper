#!/usr/bin/env python3
"""Literal checks of triangular exceptional endpoints and retained forest map.
Run: python3 exception_catalogue79.py [max_length=7] [random_trials=20000].
"""
from collections import Counter, defaultdict
from itertools import product
from math import factorial, prod, comb
import random
import sys


def forest(c):
    n = len(c)
    stack, end, par, q = [], {}, {}, []
    for i, x in enumerate(tuple(c) + (0,) * n):
        if x == 2:
            par[i] = stack[-1] if stack else None
            stack.append(i)
        elif x == 0 and stack:
            end[stack.pop()] = i
        if i < n:
            q.append(len(stack))
    assert not stack
    return end, par, q


def moves(c):
    # Independent literal first-zero recurrence (not the matching code).
    n = len(c)
    q, carry = [], 0
    for x in c:
        carry = max(0, carry + x - 1)
        q.append(carry)
    q.extend(range(carry - 1, -1, -1))
    b = [0] * len(q)
    endpoint = len(q) - 1
    for i in reversed(range(len(q))):
        if q[i] == 0:
            endpoint = i
        b[i] = endpoint
    h = max((i for i, x in enumerate(c) if x == 1), default=-1)
    for j in range(max(0, h), n):
        if (j == h and c[j] == 1) or (j > h and c[j] == 2):
            cc = c[:j] + (c[j] - 1,) + c[j+1:]
            yield j, b[j]-j, (c[j] == 2 and q[j] > 1), cc


def active_root(q, j):
    assert q[j] > 0
    r = j
    while r > 0 and q[r-1] > 0:
        r -= 1
    return r


def replay(c, events):
    """Only original c and special/inherited events (j,root,kind) are supplied.
    Reconstruct odd type table and all special/inherited numerical values.
    kind: O exceptional opening; C its close; I inherited singleton close.
    No ordinary root event or time is supplied.
    """
    end, par, q = forest(c)
    ordinary = dict(end)
    exceptional = {}
    values = []
    for j, r, kind in events:
        if kind == 'I' and q[j] == 0:
            d = 0
            assert r is None
        else:
            if kind == 'I':
                assert r == active_root(q, j)
            d = ordinary[r] - j
            assert d > 0
            chain = sorted(k for k, b in ordinary.items() if r <= k < j < b)
            assert chain and chain[0] == r
            shifted = ordinary.pop(j) if kind == 'O' else j
            for k in reversed(chain):
                ordinary[k], shifted = shifted, ordinary[k]
        if d % 2:
            assert j not in exceptional
            exceptional[j] = (d+1)//2
        values.append(d)
    for j, b in ordinary.items():
        assert (b-j) % 2 == 1
        exceptional[j] = (b-j+1)//2
    return exceptional, tuple(values)


def check(c, seq):
    end, par, q = forest(c)
    t, r = len(end), sum(x == 1 for x in c)
    S = {j for j,x in enumerate(c) if x == 1}
    Z = {j for j in S if q[j] == 0}
    E = {j for j in S if q[j] > 0 and q[j] % 2 == 0}
    V = S-Z-E
    Mset = set(par.values())-{None}
    M = len(Mset)
    E0 = {end[j] for j in Mset}
    Sstar = S | {end[max(k for k,b in end.items() if k<j<b)] for j in S if q[j]>0}
    Bset, roots, odd, even = set(), {}, {}, []
    cat, ds = [], []
    intervals = defaultdict(list)
    cc = c
    M_prev = M
    debit = defaultdict(int)
    for j, d, new, nxt in seq:
        end2, par2, q2 = forest(cc)
        end3, par3, _ = forest(nxt)
        M_now = len(set(par3.values())-{None})
        assert 0 <= M_prev-M_now <= 1
        debit[j] += M_prev-M_now
        assert all(end3[k] <= end2[k] for k in end3)
        M_prev = M_now
        if d % 2:
            assert j not in odd
            odd[j] = (d+1)//2
        if new:
            Bset.add(j)
            roots[j] = active_root(q2, j)
            assert roots[j] in Mset
        if j in S:
            kind = 'I'
            root = active_root(q2, j) if d else None
            if d:
                assert root == active_root(q, j)
        elif j in Bset:
            kind = 'O' if new else 'C'
            root = active_root(q2, j)
            assert root == roots[j]
        else:
            kind = None
            if cc[j] == 2:
                assert d % 2
                s = (d+1)//2
                I = frozenset(k for k in end2 if j <= k < j+d)
                assert len(I) == s
                assert all(I.isdisjoint(J) for J in intervals[s])
                intervals[s].append(I)
        if kind:
            cat.append((j,root,kind));ds.append(d)
        if d > 0 and d % 2 == 0 and j not in S:
            even.append((j,d))
            assert roots[j] in Mset
        cc = nxt
    B=len(Bset); K=sum(s>=2 for s in odd.values()); T=t+len(V)
    assert len(even)==B and len(odd)==T
    for j in Bset:
        assert debit[j] <= 1+(odd[j]>=2)
    for j in E:
        assert debit[j]<=1
    for j in V:
        assert debit[j]<=(odd[j]>=2)
    for j in Z:
        assert debit[j]==0
    assert M<=K+B+len(E)
    for j,d in even:
        assert j+d in E0|Sstar|{k+a for k in Bset if k>j for a in (0,1)},(c,[(m[0],m[1],m[2]) for m in seq],j,d,E0,S,Bset)
    types, values = replay(c,cat)
    assert types==odd and values==tuple(ds),(c,seq,cat,types,odd,values,ds)
    m=Counter(odd.values())
    assert all(v<=t//s+B+len(V) for s,v in m.items() if s>=2)
    A=prod(range(len(E)+1,len(E)+B+1))*prod(M+2*r+2*i for i in range(B))
    D=factorial(2*B)//factorial(B+1)
    C=A*M**B*D*comb(B+r,B)
    ev_bound=A*factorial(t-B+len(Z))//factorial(len(Z))
    od_bound=C*prod(factorial(k) for k in m.values())
    # The explicit code signatures are also checked for collisions below.
    even_signature=tuple(j for j,d,_,_ in seq if d%2==0)
    odd_signature=tuple(j for j,d,_,_ in seq if d%2==1)
    key=tuple(d for j,d,_,_ in seq)
    return key,ev_bound,od_bound,even_signature,odd_signature,tuple(cat)


def run(n=7,trials=20000):
    states=histories=fibers=0
    for k in range(1,n+1):
        for c in product((0,1,2),repeat=k):
            states+=1
            found=defaultdict(list)
            def rec(cc,seq):
                nonlocal histories
                if not any(cc):
                    key,ev,od,se,so,ca=check(c,seq)
                    found[key].append((ev,od,se,so,ca));histories+=1
                    return
                for m in moves(cc):rec(m[3],seq+[m])
            rec(c,[])
            for k2,L in found.items():
                assert len(L)<=min(L[0][:2])
                assert len({x[2] for x in L})==len(L)
                assert len({x[3] for x in L})==len(L)
                assert all(x[:2]==L[0][:2] for x in L)
            fibers+=len(found)
        print('n',k,'states',states,'histories',histories,'fibers',fibers,flush=True)
    rng=random.Random(20261209)
    max_b=0
    for _ in range(trials):
        c=tuple(rng.choices((0,1,2),weights=(4,2,6),k=rng.randrange(1,81)))
        cc=c;seq=[]
        while any(cc):
            m=rng.choice(list(moves(cc)));seq.append(m);cc=m[3]
        check(c,seq);max_b=max(max_b,sum(m[2] for m in seq))
    print('PASS',states,'states,',histories,'histories,',fibers,'fibers,',trials,'seeded histories, max B',max_b)

if __name__=='__main__':run(*(int(x) for x in sys.argv[1:]))
