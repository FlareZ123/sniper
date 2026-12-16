#!/usr/bin/env python3
"""Exact private-fort finite-state DP for substitution expressions.
A node is None (one vertex), or (quotient adjacency bitmasks, children).
No graph decomposition finder is needed for the provided expression algorithm.
The optional test uses NetworkX's atlas, plus generated expressions.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
import random

CAP = lambda x: min(2, x)

def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b

# Bit 3*e+f records feasibility with external count e and local size f,
# both saturated at two. Private profiles are kept as a set, not a multiset.
EMPTY = (1 | (1 << 6) | (1 << 1) | (1 << 4) | (1 << 7), (), False)
SELECTED = (1 | (1 << 6), ((1 << 1) | (1 << 4) | (1 << 7),), True)

@lru_cache(maxsize=128)
def patterns(q):
    neigh = tuple(tuple(bits(x)) for x in q)
    ans = []
    for fv in product(range(3), repeat=len(q)):
        inn = tuple(sum(fv[j] for j in v) for v in neigh)
        f = CAP(sum(fv))
        for e in range(3):
            pos = tuple(3 * CAP(e + inn[i]) + fv[i] for i in range(len(q)))
            ans.append((1 << (3*e+f), tuple(1 << x for x in pos), pos))
    return tuple(ans)

@lru_cache(maxsize=200000)
def combine(q, states):
    k = len(q)
    p0 = 0
    maps = [[0] * 9 for _ in q]
    no = tuple(s[0] for s in states)
    active = tuple(i for i,s in enumerate(states) if s[1])
    for out, flags, pos in patterns(q):
        bad = -1
        for i in range(k):
            if not (flags[i] & no[i]):
                if bad != -1:
                    bad = -2
                    break
                bad = i
        if bad == -1:
            p0 |= out
            for i in active:
                maps[i][pos[i]] |= out
        elif bad >= 0 and states[bad][1]:
            maps[bad][pos[bad]] |= out
    priv = set()
    for i in active:
        for p in states[i][1]:
            o = 0
            for b in bits(p):
                o |= maps[i][b]
            priv.add(o)
    has = sum(1 << i for i in active)
    dom = all(s[2] or (q[i] & has) for i,s in enumerate(states))
    return (p0, tuple(sorted(priv)), dom)


def mul(p,q):
    out = [0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        if a:
            for j,b in enumerate(q):
                out[i+j] += a*b
    return out


def addpoly(table,key,p):
    if key not in table:
        table[key] = list(p)
    else:
        v = table[key]
        if len(v) < len(p):
            v.extend([0]*(len(p)-len(v)))
        for i,x in enumerate(p):
            v[i] += x


def dp(expr, maximal=True):
    """Return exact histogram of subsets by state and size.
    If maximal=False, omit all one-vertex extension state sets.
    """
    if expr is None:
        if maximal:
            return {(EMPTY, frozenset([SELECTED])):[1],
                    (SELECTED, frozenset()):[0,1]}
        return {EMPTY:[1], SELECTED:[0,1]}
    q, children = expr
    tabs = [dp(c,maximal) for c in children]
    out = {}
    for items in product(*(t.items() for t in tabs)):
        keys, polys = zip(*items)
        states = tuple(key[0] for key in keys) if maximal else keys
        sig = combine(q, states)
        if maximal:
            aug = frozenset(combine(q, states[:i]+(s,)+states[i+1:])
                            for i,key in enumerate(keys) for s in key[1])
            key = (sig, aug)
        else:
            key = sig
        poly = [1]
        for p in polys:
            poly = mul(poly,p)
        addpoly(out,key,poly)
    return out


def zir(s):
    return all(p & 6 for p in s[1])


def summary(tab, maximal=True):
    ans = {k: Counter() for k in ('zir','dominating_zir','maximal_zir','maximal_dominating_zir')}
    for key,poly in tab.items():
        s,aug = key if maximal else (key, ())
        if not zir(s):
            continue
        maximal_s = maximal and not any(map(zir,aug))
        for i,x in enumerate(poly):
            if x:
                ans['zir'][i] += x
                if s[2]:
                    ans['dominating_zir'][i] += x
                if maximal_s:
                    ans['maximal_zir'][i] += x
                    if s[2]:
                        ans['maximal_dominating_zir'][i] += x
    return ans


def graph(expr):
    if expr is None:
        return (0,)
    q,cs=expr
    adj=[]; blocks=[]
    for c in cs:
        g=graph(c); start=len(adj)
        adj.extend(x << start for x in g)
        blocks.append(sum(1 << i for i in range(start,len(adj))))
    for i,b in enumerate(blocks):
        add = sum(blocks[j] for j in bits(q[i]))
        for u in bits(b):
            adj[u] |= add
    return tuple(adj)


def exact_signatures(adj):
    """Direct enumeration of all sets F and S, not the DP transition."""
    n=len(adj); N=1<<n; full=N-1
    ps=[]
    for F in range(N):
        f=CAP(F.bit_count())
        mask=0
        for e in range(3):
            if all(e+(adj[v]&F).bit_count()!=1 for v in bits(full^F)):
                mask |= 1 << (3*e+f)
        ps.append(mask)
    sigs=[]
    for S in range(N):
        p0=0
        priv={v:0 for v in bits(S)}
        for F,m in enumerate(ps):
            meet=S&F
            if not meet:
                p0 |= m
            elif not meet&(meet-1):
                priv[meet.bit_length()-1] |= m
        dom=all(adj[v]&S for v in bits(full^S))
        sigs.append((p0, tuple(sorted(set(priv.values()))),dom))
    out={}
    for S,s in enumerate(sigs):
        a=frozenset(sigs[S|(1<<v)] for v in bits(full^S))
        addpoly(out,(s,a),[0]*S.bit_count()+[1])
    return out


def closure(adj,S):
    full=(1<<len(adj))-1
    while True:
        nxt=0
        for u in bits(S):
            w=adj[u]& (full^S)
            if w and not w&(w-1):
                nxt |= w
        if not nxt:
            return S
        S |= nxt


def exact_closure_summary(adj):
    n=len(adj); N=1<<n; full=N-1
    clos=[closure(adj,S) for S in range(N)]
    good=[all(not (clos[S^(1<<v)]&(1<<v)) for v in bits(S)) for S in range(N)]
    ans={k:Counter() for k in ('zir','dominating_zir','maximal_zir','maximal_dominating_zir')}
    for S in range(N):
        if not good[S]:
            continue
        size=S.bit_count()
        d=all(adj[v]&S for v in bits(full^S))
        m=not any(good[S|(1<<v)] for v in bits(full^S))
        ans['zir'][size]+=1
        if d: ans['dominating_zir'][size]+=1
        if m: ans['maximal_zir'][size]+=1
        if m and d: ans['maximal_dominating_zir'][size]+=1
    return ans


def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return p


def check(expr, full=True):
    g=graph(expr)
    tab=dp(expr)
    if full:
        oracle=exact_signatures(g)
        assert {k:trim(v) for k,v in tab.items()}=={k:trim(v) for k,v in oracle.items()}, (expr,'profiles')
    summ=summary(tab)
    assert summ==exact_closure_summary(g), (expr,'closure',summ,exact_closure_summary(g))
    no_aug=dp(expr,False)
    for key in ('zir','dominating_zir'):
        assert summary(no_aug,False)[key]==summ[key]
    return len(g),len(tab)


def random_expr(rng,n,width):
    if n==1: return None
    k=rng.randrange(2,min(n,width)+1)
    cuts=[0]+sorted(rng.sample(range(1,n),k-1))+[n]
    q=[0]*k
    for i in range(k):
        for j in range(i):
            if rng.randrange(2):
                q[i]|=1<<j; q[j]|=1<<i
    return (tuple(q), tuple(random_expr(rng,cuts[i+1]-cuts[i],width) for i in range(k)))


def cotree(adj):
    if len(adj)==1: return None
    def comps(complement):
        todo=(1<<len(adj))-1; result=[]
        while todo:
            b=todo&-todo; block=b; todo^=b
            while b:
                new=0
                for v in bits(b):
                    new |= (adj[v] ^ (((1<<len(adj))-1)^(1<<v))) if complement else adj[v]
                b=new&todo; block|=b; todo^=b
            result.append(tuple(bits(block)))
        return result
    for join in (False,True):
        blocks=comps(join)
        if len(blocks)>1:
            cs=[]
            for b in blocks:
                sub=tuple(sum(1<<i for i,v in enumerate(b) if adj[u]&(1<<v)) for u in b)
                cs.append(cotree(sub))
            out=cs[0]
            for c in cs[1:]:
                out=((2,1) if join else (0,0),(out,c))
            return out
    raise ValueError('not a cograph')


def main():
    import networkx as nx
    n_atlas=n_random=0; sets_atlas=sets_random=0; states_max=0
    for g in nx.graph_atlas_g():
        if not len(g): continue
        adj=tuple(sum(1<<v for v in g.neighbors(u)) for u in range(len(g)))
        try: expr=cotree(adj)
        except ValueError: continue
        n,k=check(expr)
        n_atlas+=1; sets_atlas+=1<<n; states_max=max(states_max,k)
    print('atlas cographs:',n_atlas,'subsets:',sets_atlas,flush=True)
    rng=random.Random(926041)
    for i in range(150):
        n=rng.randrange(2,10); width=rng.randrange(2,5)
        nn,k=check(random_expr(rng,n,width))
        assert nn==n
        n_random+=1; sets_random+=1<<n; states_max=max(states_max,k)
    print('random substitutions:',n_random,'subsets:',sets_random,'max full states:',states_max,flush=True)
    for i in range(30):
        n=rng.randrange(10,15)
        nn,k=check(random_expr(rng,n,4),False)
        assert nn==n
    print('larger closure-only substitutions: 30 PASS',flush=True)
    for join in (False,True):
        n=250
        ex=None
        # Balanced expression (avoid deep Python recursion).
        def make(n):
            if n==1:return None
            return ((2,1) if join else (0,0),(make(n//2),make(n-n//2)))
        ex=make(n); tab=dp(ex); s=summary(tab)
        expected=n-1 if join else n
        assert max(s['zir'])==expected
        assert s['maximal_zir']==Counter({expected:n if join else 1})
        print('order',n,'clique' if join else 'independent','states',len(tab),'PASS',flush=True)
    print('ALL PASS',flush=True)

if __name__=='__main__':main()
