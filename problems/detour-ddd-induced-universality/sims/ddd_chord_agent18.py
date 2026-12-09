#!/usr/bin/env python3
"""Exact <=14-vertex certificates for the chord-improved DDD host.
No external dependencies. All entries are integer simple-path optima.
"""
from functools import lru_cache
from itertools import product

A, B, Q = 10, 11, 9
Z = range(10)
FA = (0,1,2,2,5,5,4,3,2,2)
FB = (4,5,6,5,4,3,2,1,0,4)
PLUS = (1,0,0,0,4,3,2,1,0,0)
MINUS0 = (0,1,2,0,0,0,1,2,3,0)
MINUS1 = (0,1,2,0,0,0,1,2,2,0)
MINUSB = (0,1,2,0,0,0,1,2,1,0)
E = (0,1,1,0,0,0,1,2,1,0)
FL = (1,0,0,0,1,1,2,1,0,0)
FR = (0,1,1,0,0,0,1,2,1,0)
M = (
(-1,0,1,0,0,0,1,2,1,0),
(0,-1,0,0,1,1,2,1,0,0),
(1,0,-1,1,2,2,2,1,0,0),
(0,0,1,-1,0,1,2,1,0,0),
(0,1,2,0,-1,0,1,2,3,0),
(0,1,2,1,0,-1,0,1,2,0),
(1,2,2,2,1,0,-1,0,1,1),
(2,1,1,1,2,1,0,-1,0,1),
(1,0,0,0,3,2,1,0,-1,0),
(0,0,0,0,0,0,1,1,0,-1))


def require(p, label):
    if not p:
        raise AssertionError(label)


def graph(n, mandatory=(), optional=()):
    adj = [dict() for _ in range(n)]
    base = [(i,i+1) for i in range(8)] + [(A,0),(B,8),(Q,2),(Q,3),(2,4)]
    base += [(Q,v) for v in range(A,n)]
    for a,b in base + list(optional):
        adj[a][b] = adj[b][a] = 0
    for a,b in mandatory:
        adj[a][b] = adj[b][a] = 100
    return adj


def deficits(n, target, starts, mandatory=(), optional=(), forbid=None):
    adj = graph(n, mandatory, optional)
    @lru_cache(None)
    def dp(mask,v):
        if v == target:
            return 1
        return max((1+b+dp(mask|1<<w,w) for w,b in adj[v].items()
                    if w != forbid and not mask>>w&1), default=-100000)
    ans = tuple(n-int(forbid is not None)+100*len(mandatory)-dp(1<<w,w)
                for w in starts)
    require(all(0 <= x < 100 for x in ans), ('mandatory feasibility', ans))
    return ans


def selected_tables():
    require(deficits(12,B,Z,forbid=A) == FA, 'FA')
    require(deficits(12,A,Z,forbid=B) == FB, 'FB')
    require(max(FA+FB) <= 6, 'endpoint omission threshold')
    require(all(a != b and 6+e > max(a,b) for a,b,e in zip(FA,FB,E)), 'injectivity')
    plus, minus = [], []
    for O in (A,B):
        T = B if O == A else A
        for single,ab,xt in product((False,True),repeat=3):
            if single and xt:
                continue
            n,t,x = (13,12,O) if single else (14,13,12)
            mand = [(T,t)] if single else [(O,x),(T,t)]
            opt = ([(A,B)] if ab else []) + ([(x,T)] if xt else [])
            got = deficits(n,t,Z,mand,opt)
            want = PLUS if O == A else (MINUSB if single else (MINUS1 if ab or xt else MINUS0))
            require(got == want, ('selected',O,single,ab,xt,got,want))
            (plus if O == A else minus).append(got)
    for p,m in product(plus,minus):
        require(tuple(min(x,y+1) for x,y in zip(m,p)) == E, 'offset')
    print('PASS 20 local entries, 120 selected cut entries, all 36 offset combinations')


def maximal_tables():
    L,R = 12,13
    mand = [(B,L),(A,R)]
    options = [(A,B),(A,L),(B,R),(L,R)]
    for mask in range(16):
        opt = [e for i,e in enumerate(options) if mask>>i&1]
        dL,dR = (deficits(14,t,Z,mand,opt) for t in (L,R))
        require(tuple(min(x,y+1) for x,y in zip(dL,dR)) == FL, ('FL',mask))
        require(tuple(min(x+1,y) for x,y in zip(dL,dR)) == FR, ('FR',mask))
    require(max(FL+FR) <= 2, 'cross deficit')
    for t in Z:
        got = deficits(12,t,[w for w in Z if w != t],[(A,B)])
        require(got == tuple(M[w][t] for w in Z if w != t), ('pair',t))
    require(max(map(max,M)) < 6, 'pair omission threshold')
    # Vertex labels: u1..u9,q = 0..9; xL=12, xR=13.
    def val(w,t):
        if t==A:return FA[w]
        if t==B:return FB[w]
        if t==L:return FL[w]
        if t==R:return FR[w]
        return M[w][t]
    included = {A,B,L,R}
    seq = [(0,A,R),(1,A,R),(3,L,R),(6,B,L),(7,B,L),(8,B,L),
           (9,L,R),(2,R,0),(4,R,0),(5,R,0)]
    for w,x,y in seq:
        require(w not in included and x != y and x in included and y in included
                and val(w,x)==val(w,y), ('forcing',w,x,y))
        included.add(w)
    require(set(Z) <= included, 'closure')
    print('PASS 16 optional masks, 320 cross terminal entries, 90 pair entries, 10 forcing ties')


if __name__ == '__main__':
    selected_tables()
    maximal_tables()
