#!/usr/bin/env python3
"""Exact diagnostics for gap-relation rank encoding; no asymptotic inference."""
from fractions import Fraction as Q
from collections import defaultdict, Counter
from itertools import combinations, product
import random
import numpy as np


def rref(rows, d):
    A = [[Q(x) for x in row] for row in rows if any(row)]
    p = []
    k = 0
    for j in range(d):
        i = next((i for i in range(k, len(A)) if A[i][j]), None)
        if i is None:
            continue
        A[k], A[i] = A[i], A[k]
        v = A[k][j]
        A[k] = [x/v for x in A[k]]
        for i in range(k+1, len(A)):
            if A[i][j]:
                v = A[i][j]
                A[i] = [x-v*y for x,y in zip(A[i],A[k])]
        p.append(j)
        k += 1
    A = A[:k]
    for i in range(k-1,-1,-1):
        for j in range(i):
            v = A[j][p[i]]
            if v:
                A[j] = [x-v*y for x,y in zip(A[j],A[i])]
    return A,p


def labels(t, ell):
    d = len(t)
    rows = set()
    def add(*terms):
        row = [0]*d
        for i,c in terms:
            row[i] += c
        if any(row):
            rows.add(tuple(row))
    for i,x in enumerate(t):
        if x <= d+1 or x >= ell-d-2:
            add((i,1))
    for i,j in combinations(range(d),2):
        if abs(t[i]-t[j]) <= 1:
            add((i,1),(j,-1))
    lookup = defaultdict(list)
    for i,x in enumerate(t):
        lookup[x].append(i)
    for i in range(d):
        for j in range(i,d):
            s = t[i]+t[j]
            if s in (ell-2,ell-1):
                add((i,1),(j,1))
            for k in lookup[s]+lookup[s+1]:
                add((i,1),(j,1),(k,-1))
    A,p = rref(sorted(rows),d)
    F = [j for j in range(d) if j not in p]
    v = [None]*d
    for a,j in enumerate(F):
        v[j] = tuple(Q(i==a) for i in range(len(F)))
    for row,j in zip(A,p):
        v[j] = tuple(-row[i] for i in F)
    support = {j for row in A for j in range(d) if row[j]}
    assert len(support) <= 3*len(p)
    return len(p),v,support


def plus(v,w): return tuple(x+y for x,y in zip(v,w))
def minus(v,w): return tuple(x-y for x,y in zip(v,w))


def decorated(ell, b, gaps, choices):
    # Low maximum prefix; one exceptional rank per selected interior gap.
    ranks = [('z',0)] + [('p',i) for i in range(1,b+1)]
    for j in range(1,ell+1):
        ranks.append(('a',j))
        if j in gaps:
            ranks.append(('x',j))
    index = {x:i for i,x in enumerate(ranks)}
    choice = dict(zip(gaps,choices))
    def w(x): return x[1] + (x[0]=='x' and choice[x[1]]>0)
    def add(x,y):
        if x[0]=='z': return y
        if y[0]=='z': return x
        if x[0]=='p' and y[0]=='p': return max(x,y)
        if x[0]=='p' or y[0]=='p':
            p,u = (x,y) if x[0]=='p' else (y,x)
            if u[0]=='a' or choice[u[1]]==0 or p[1]<choice[u[1]]:
                return u
            return ('a',w(u))
        return ('a',min(ell,w(x)+w(y)))
    op = np.array([[index[add(x,y)] for y in ranks] for x in ranks], dtype=int)
    return op,index[('a',1)]


def graded(ell, gens, heights, rng):
    # Arbitrary nonterminal degree bands; generator pair outputs may be
    # off-anchor decomposables. All further sums revert to anchor sums.
    ranks = [('z',0,0)]
    for j in range(1,ell+1):
        ranks.append(('a',j,0))
        ranks += [('o',j,i) for i in range(1,heights.get(j,0)+1)]
        ranks += [('g',j,i) for i in range(1,gens.get(j,0)+1)]
    index = {x:i for i,x in enumerate(ranks)}
    shifts = {(u,v):rng.randrange(4) for u in gens for v in gens if u<=v}
    def add(x,y):
        if x[0]=='z': return y
        if y[0]=='z': return x
        s = min(ell,x[1]+y[1])
        if s<ell and x[0]==y[0]=='g' and heights.get(s,0):
            off = min(heights[s],(x[2]+y[2]+shifts[tuple(sorted((x[1],y[1])))])//3)
            if off:
                return ('o',s,off)
        return ('a',s,0)
    op = np.array([[index[add(x,y)] for y in ranks] for x in ranks],dtype=int)
    return op,index[('a',1,0)]


def check_axioms(op):
    n = len(op)
    assert np.array_equal(op[0],np.arange(n)) and np.array_equal(op,op.T)
    assert np.all(np.diff(op,axis=0)>=0)
    for x in range(n):
        assert np.array_equal(op[op[x,:],:],op[x,op])


def check_codec(op, r):
    n = len(op)-1
    T = op[r]
    anchors = [0,r]
    while T[anchors[-1]]>anchors[-1]: anchors.append(int(T[anchors[-1]]))
    ell = len(anchors)-1
    e = anchors[-1]
    off = [i for i in range(1,n+1) if i not in anchors]
    d = len(off)
    gap = [int(np.searchsorted(anchors,x)-1) for x in off]
    q,vs,active = labels(gap,ell)
    v = dict(zip(off,vs))
    core = sorted(anchors+[off[i] for i in active])
    assert all(int(op[x,y]) in core for x in core for y in core)
    for j,x in enumerate(off):
        if j in active: continue
        assert gap[j]>d+1 and gap[j]<ell-d-2
        assert all(abs(gap[j]-gap[k])>1 for k in range(d) if k!=j)
    strict = [x for x in off if not np.any(op[1:x,1:x]==x)]
    basis=[]; vecs=[]
    for x in strict:
        if len(rref(vecs+[list(v[x])],d-q)[1])>len(basis):
            basis.append(x);vecs.append(list(v[x]))
    assert len(basis)==d-q
    mult=Counter(v.values()); h=max(1,int(np.ceil(np.sqrt(d))))
    heavy=[u for u,m in mult.items() if m>=h]
    diffs={minus(u,w) for u in heavy for w in heavy}
    marked=[x for x in basis if v[x] in diffs]
    assert len(marked)<=max(0,len(heavy)-1)
    omitted=[x for x in basis if x not in marked]
    keep=[x for x in range(n+1) if x not in omitted]
    assert all(int(op[x,y]) in keep for x in keep for y in keep)
    assert all(int(T[x]) in keep and T[x]>x for x in omitted)
    recovered={(min(x,y),max(x,y)):int(op[x,y]) for x in keep for y in keep}
    def get(x,y):return recovered[min(x,y),max(x,y)]
    def put(x,y,z):recovered[min(x,y),max(x,y)]=z
    def it(x,k):
        for _ in range(k):
            x=int(T[x])
        return x
    def candidate(x,y,tx_y):
        i,j=gap[off.index(x)],gap[off.index(y)]
        lo,hi=anchors[min(ell,i+j)],anchors[min(ell,i+j+2)]
        aa=[a for a in anchors if lo<=a<=hi and T[a]==tx_y]
        bb=[z for z in off if lo<=z<=hi and T[z]==tx_y and v[z]==plus(v[x],v[y])]
        assert len(aa)<=1 or i+j in (ell-2,ell-1)
        return aa,bb
    for x in omitted:
        for i,a in enumerate(anchors):
            put(x,a,it(x,i))
        groups=defaultdict(list)
        for y in keep:
            if y in anchors:continue
            if y>e:
                k=gap[off.index(x)]
                assert it(y,k)==it(y,k+1)==op[x,y]
                put(x,y,it(y,k));continue
            groups[v[y]].append(y)
        for u,ys in groups.items():
            w=plus(u,v[x]); outs=[z for z in off if v[z]==w]
            assert not outs or min(mult[u],mult[w])<h
            # Encode the interval for each nonanchor output in the group.
            coded={}
            for z in outs:
                positions=[i for i,y in enumerate(ys) if op[x,y]==z]
                if positions:
                    assert positions==list(range(positions[0],positions[-1]+1))
                    for i in positions: coded[i]=z
            for i,y in enumerate(ys):
                aa,bb=candidate(x,y,get(int(T[x]),y))
                if i in coded:
                    z=coded[i];assert z in bb
                else:
                    assert int(op[x,y]) in aa
                    if len(aa)>1:assert plus(u,v[x])==tuple(Q(0) for _ in u)
                    z=aa[aa.index(int(op[x,y]))]
                put(x,y,z)
    seen=Counter()
    for i,x in enumerate(omitted):
        for y in omitted[i:]:
            label=plus(v[x],v[y]);seen[label]+=1
            aa,bb=candidate(x,y,get(int(T[x]),y));assert len(aa)<=1
            opts=aa+bb;assert int(op[x,y]) in opts
            put(x,y,opts[opts.index(int(op[x,y]))])
    assert all(z==1 for z in seen.values())
    assert all(get(x,y)==op[x,y] for x in range(n+1) for y in range(x,n+1))
    return d,q,len(omitted),len(marked)


def main():
    rng=random.Random(92103)
    count=0; totals=Counter()
    def run(op,r):
        nonlocal count
        check_axioms(op)
        d,q,om,mark=check_codec(op,r)
        count+=1;totals.update({'off':d,'rank':q,'omitted':om,'marked':mark,'nontrivial':int(0<q<d)})
    # Exhaustive small decorated choices (distinct gaps and low prefixes).
    for ell in (4,5,6):
        for d in range(5):
            for b in range(d+1):
                for gaps in combinations(range(1,ell-1),d-b):
                    for choices in product(range(b+2),repeat=d-b):
                        op,r=decorated(ell,b,gaps,choices);run(op,r)
    # Random long chains, both sparse and deliberately correlated gap positions.
    for _ in range(100):
        ell=rng.randrange(45,105);b=rng.randrange(5);gaps=sorted(rng.sample(range(1,ell-1),rng.randrange(1,13)))
        op,r=decorated(ell,b,gaps,[rng.randrange(b+2) for _ in gaps]);run(op,r)
    for _ in range(100):
        ell=rng.randrange(75,150)
        weights=rng.sample(range(15,ell//2),rng.randrange(2,7))
        gens={x:rng.randrange(1,5) for x in weights}
        sums=sorted({x+y for x in weights for y in weights if x+y<ell})
        heights={x:rng.randrange(1,4) for x in rng.sample(sums,min(len(sums),rng.randrange(1,6)))}
        op,r=graded(ell,gens,heights,rng);run(op,r)
    print('tables',count,'totals',dict(totals),'PASS')

if __name__=='__main__':main()
