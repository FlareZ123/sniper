#!/usr/bin/env python3
"""Forcing-frontier extended LP and exact fort/disjoint-fort DP.
SciPy is used only to propose rational primal/dual certificates. Fraction
checks certify every returned optimum; random tiny cases also use literal forts.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations, product
from random import Random
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix


def graph(k, seed_edges, word):
    n = k + len(word)
    adj = [set() for _ in range(n)]
    front = list(range(k))
    def edge(u, v):
        adj[u].add(v); adj[v].add(u)
    for i, j in seed_edges:
        assert 0 <= i < j < k
        edge(i, j)
    for v, (f, mask) in enumerate(word, k):
        assert 0 <= f < k and 0 <= mask < 1 << k and mask >> f & 1
        for i, u in enumerate(front):
            if mask >> i & 1:
                edge(u, v)
        front[f] = v
    return adj


def single_initial(k, edges, mask):
    s = [3 if mask >> i & 1 else 0 for i in range(k)]
    for i, j in edges:
        if s[i] != 3 and s[j] == 3: s[i] = min(2, s[i] + 1)
        if s[j] != 3 and s[i] == 3: s[j] = min(2, s[j] + 1)
    return tuple(s)


def single_step(s, f, mask, bit):
    t = list(s)
    count = 0
    for i, a in enumerate(s):
        if mask >> i & 1:
            count += a == 3
            if a != 3: t[i] = min(2, a + bit)
    if t[f] == 1: return None
    t[f] = 3 if bit else min(2, count)
    return tuple(t)


def build_lp(k, edges, word, singleton=False):
    # Each column = (tail, head, membership vertices, objective coefficient).
    # Source/sink omitted from flow balance. Node is (layer, state).
    cols = []
    reachable = set()
    for mask in range(1, 1 << k):
        if singleton and mask.bit_count() != 1: continue
        s = single_initial(k, edges, mask)
        reachable.add(s)
        cols.append((None, (0,s), tuple(i for i in range(k) if mask >> i & 1), 1))
    for layer,(f,mask) in enumerate(word):
        nxt = set()
        for s in sorted(reachable):
            for b in (0,1):
                t = single_step(s,f,mask,b)
                if t is None: continue
                cols.append(((layer,s),(layer+1,t),(k+layer,) if b else (),0))
                nxt.add(t)
        reachable = nxt
    for s in sorted(reachable):
        if 1 not in s:
            cols.append(((len(word),s),None,(),0))
    return cols


def exact_lp(n, cols):
    # max p*x with B*x=0,C*x<=1. Dual min sum(y), y>=0, B^T*z+C^T*y>=p.
    nodes = sorted({a for col in cols for a in col[:2] if a is not None})
    nodeid = {a:i for i,a in enumerate(nodes)}
    br,bc,bv,cr,cc,p = [],[],[],[],[],[]
    for j,(tail,head,vs,obj) in enumerate(cols):
        if tail is not None: br.append(nodeid[tail]);bc.append(j);bv.append(-1)
        if head is not None: br.append(nodeid[head]);bc.append(j);bv.append(1)
        for v in vs: cr.append(v);cc.append(j)
        p.append(obj)
    B = coo_matrix((bv,(br,bc)),shape=(len(nodes),len(cols))).tocsr()
    C = coo_matrix((np.ones(len(cr)),(cr,cc)),shape=(n,len(cols))).tocsr()
    R = linprog(-np.array(p),A_ub=C,b_ub=np.ones(n),A_eq=B,b_eq=np.zeros(len(nodes)),bounds=(0,None),method='highs')
    assert R.success,R.message
    q = lambda t:Fraction(float(t)).limit_denominator(10**7)
    x = list(map(q,R.x)); y = [q(-t) for t in R.ineqlin.marginals];z = [q(-t) for t in R.eqlin.marginals]
    assert all(t>=0 for t in x+y)
    balance = [Fraction(0)]*len(nodes);load = [Fraction(0)]*n
    for j,(tail,head,vs,obj) in enumerate(cols):
        zz = Fraction(0)
        if tail is not None: balance[nodeid[tail]] -= x[j];zz -= z[nodeid[tail]]
        if head is not None: balance[nodeid[head]] += x[j];zz += z[nodeid[head]]
        for v in vs: load[v] += x[j];zz += y[v]
        assert zz >= obj,(j,zz,obj)
    assert not any(balance) and all(t<=1 for t in load)
    val = sum(t*a for t,a in zip(x,p));assert val == sum(y)
    return val


def fort_masks(adj):
    n=len(adj);nb=[sum(1<<j for j in a) for a in adj]
    return [s for s in range(1,1<<n) if all(s>>v&1 or (s&nb[v]).bit_count()!=1 for v in range(n))]


def has_disjoint(k,edges,word,r):
    # A vertex has one color 0..r. Counts are saturated at 2; own color ignored.
    def new(c,neighbors):
        return (c,tuple(0 if i==c else min(2,neighbors.count(i)) for i in range(1,r+1)))
    def valid(a): return 1 not in a[1]
    reach=set()
    for cs in product(range(r+1),repeat=k):
        if any(c not in cs for c in range(1,r+1)):continue
        nb=[[] for _ in cs]
        for i,j in edges:nb[i].append(cs[j]);nb[j].append(cs[i])
        reach.add(tuple(new(c,nb[i]) for i,c in enumerate(cs)))
    for f,mask in word:
        nxt=set()
        for s in reach:
            for c in range(r+1):
                t=list(s);nb=[]
                for i,(old,counts) in enumerate(s):
                    if mask>>i&1:
                        nb.append(old)
                        if c and c!=old:
                            q=list(counts);q[c-1]=min(2,q[c-1]+1);t[i]=(old,tuple(q))
                if not valid(t[f]):continue
                t[f]=new(c,nb);nxt.add(tuple(t))
        reach=nxt
    return any(all(valid(a) for a in s) for s in reach)


def literal_pack(adj,forts,r):
    def rec(used, i, r):
        if not r:return True
        for j in range(i,len(forts)):
            if not (used&forts[j]) and rec(used|forts[j],j+1,r-1):return True
        return False
    # Only inclusion-minimal forts needed.
    minimal=[]
    for s in sorted(forts,key=int.bit_count):
        if not any(t&s==t for t in minimal):minimal.append(s)
    forts=minimal
    return rec(0,0,r)


def replay():
    rng=Random(10720261209);tests=0;packtests=0
    for k in range(1,5):
        for _ in range(30):
            n=rng.randrange(k+1,12);edges=[e for e in combinations(range(k),2) if rng.randrange(2)]
            word=[]
            for v in range(k,n):
                f=rng.randrange(k);mask=(1<<f)|rng.randrange(1<<k);word.append((f,mask))
            G=graph(k,edges,word);F=fort_masks(G)
            cols=build_lp(k,edges,word)
            # Direct fort LP is same generic primal/dual with no flow nodes.
            ref=[(None,None,tuple(i for i in range(n) if s>>i&1),1) for s in F]
            # Direct enumeration and compressed exact LP agree.
            a=exact_lp(n,cols);b=exact_lp(n,ref);assert a==b,(k,edges,word,a,b)
            tests+=1
            for r in range(1,k+1):
                assert has_disjoint(k,edges,word,r)==literal_pack(G,F,r)
                packtests+=1
    print('PASS',tests,'rational LP pairs;',packtests,'exact disjoint-family tests')
if __name__=='__main__':replay()
