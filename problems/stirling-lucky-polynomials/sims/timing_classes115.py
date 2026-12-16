#!/usr/bin/env python3
"""Exact ordered-class forest DP for fixed large-displacement Stirling fibers.

No third-party dependencies. Coordinates and labels are zero based.
Use --check for independently generated small exact histories and class-DP tests.
"""
from bisect import bisect_left
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product, permutations
from math import comb, factorial
import argparse
import random


def carries(c):
    q = []
    h = 0
    for a in c:
        h = max(0, h + a - 1)
        q.append(h)
    q.extend(range(h - 1, -1, -1))
    q.append(0)
    return q


@lru_cache(maxsize=100000)
def moves(c):
    q = carries(c)
    first = [0] * len(q)
    b = len(q) - 1
    for j in range(len(q) - 1, -1, -1):
        if q[j] == 0:
            b = j
        first[j] = b
    top = max((j for j, a in enumerate(c) if a == 1), default=-1)
    return tuple((first[j] - j, j, c[:j] + (a - 1,) + c[j+1:])
                 for j, a in enumerate(c) if j == top or a == 2 and j > top)


@lru_cache(maxsize=100000)
def normalize(c):
    # Greedy deletion of an eligible small singleton or an entire (1,0) pair.
    while True:
        small = next(((d, j, u) for d,j,u in reversed(moves(c)) if d < 2), None)
        if small is None:
            return c
        d,j,u = small
        if c[j] == 2:
            assert d == 1
            u = u[:j] + (0,) + u[j+1:]
        c = u


@lru_cache(maxsize=100000)
def large_layouts(c, w):
    """All ordered label layouts of the large-only word; small events normalized."""
    c = normalize(c)
    if not w:
        return ((),) if not any(c) else ()
    return tuple((j,) + s for d,j,u in moves(c) if d == w[0]
                 for s in large_layouts(u, w[1:]))


def occupied(c):
    q = carries(c)
    return {j for j in range(len(q))
            if (q[j-1] if j else 0) + (c[j] if j < len(c) else 0) > 0}


def merge(X, Y, cap):
    """Count partitions of fixed ordered label sets between disjoint forests."""
    out = defaultdict(int)
    for a, x in X.items():
        for b, y in Y.items():
            z = tuple(i+j for i,j in zip(a,b))
            if any(k>c for k,c in zip(z,cap)):
                continue
            f = x*y
            for i,j in zip(a,b):
                f *= comb(i+j,i)
            out[z] += f
    return dict(out)


def forest_count(parents, allowed, cap):
    """Exact number of injective increasing forest labelings.

    parents[v] is -1 or an earlier vertex; allowed[v] is the set of ordered
    classes accepted by vertex v; cap[i] is the number of labels in class i.
    All labels in a class have the same allowed vertices; classes are totally
    ordered and labels within a class are distinct, with their ordinary order.
    """
    b, s = len(parents), len(cap)
    assert sum(cap) == b and len(allowed) == b
    zero = (0,) * s
    if not b:
        return 1
    children = [[] for _ in range(b)]
    roots = []
    for v,p in enumerate(parents):
        assert -1 <= p < v
        if p < 0: roots.append(v)
        else: children[p].append(v)
    # G[v][i] counts assignments of a fixed subset of each class to the
    # subtree rooted at v with root class >= i.  Root class s is impossible.
    G = [None] * b
    for v in range(b-1,-1,-1):
        g = [{} for _ in range(s+1)]
        for i in range(s-1,-1,-1):
            out = dict(g[i+1])
            if i in allowed[v] and cap[i]:
                C = {zero:1}
                for u in children[v]:
                    C = merge(C, G[u][i], cap)
                    if not C: break
                for x,f in C.items():
                    if x[i] == cap[i]: continue
                    y = x[:i] + (x[i]+1,) + x[i+1:]
                    # No multiplicative factor: root takes the smallest
                    # class-i label among those assigned to its subtree.
                    out[y] = out.get(y,0) + f
            g[i] = out
        G[v] = g
    X = {zero:1}
    for v in roots:
        X = merge(X, G[v][0], cap)
    return X.get(tuple(cap),0)


def classes_for(B, known, release, lo, hi, time):
    """Partition sorted binary labels into consecutive indistinguishable runs."""
    classes = []
    last = None
    known = sorted(known)
    for j in B:
        key = (bisect_left(known,j), release[j])
        if key != last:
            classes.append([])
            last = key
        classes[-1].append(j)
    cap = tuple(map(len,classes))
    allowed = []
    for l,h,t in zip(lo,hi,time):
        a = set()
        for i,C in enumerate(classes):
            ok = l < C[0] < h and release[C[0]] <= t
            assert all((l<j<h and release[j]<=t)==ok for j in C)
            if ok:a.add(i)
        allowed.append(a)
    return classes, cap, allowed


def symbolic_template(c,w,H,binary_opens):
    """Return exact forest assignment instance or None for impossible template."""
    n = len(c)
    large_labels = set(H)
    B = tuple(j for j,a in enumerate(c) if a==2 and j not in large_labels)
    known_labels = {j for j,a in enumerate(c) if a==1 or j in large_labels}
    # Stack entries: (known label, None) or (None, binary vertex index).
    stack = [(j,None) for j,a in enumerate(c) if a==1]
    left = list(c)
    known = [None]*len(w)
    lo=[];hi=[];time=[];parents=[]
    hid=0
    for t,d in enumerate(w):
        if d>=2:
            j=H[hid];hid+=1
            if not (0<=j<n):return None
            if left[j]==2:
                for k,v in stack:
                    if v is None:
                        if k>=j:return None
                    else:hi[v]=min(hi[v],j)
                left[j]=1;stack.append((j,None));known[t]=j
            elif left[j]==1:
                if not stack or stack[-1]!=(j,None):return None
                stack.pop();left[j]=0;known[t]=j
            else:return None
        elif d==1 and t in binary_opens:
            v=len(parents)
            lo.append(max((k for k,u in stack if u is None),default=-1))
            hi.append(n);time.append(t)
            parents.append(next((u for k,u in reversed(stack) if u is not None),-1))
            stack.append((None,v))
        else:
            if d not in (0,1) or not stack:return None
            k,v=stack.pop()
            if v is None:
                if left[k]!=1:return None
                known[t]=k;left[k]=0
            elif d!=0:return None
    if stack or hid!=len(H) or len(parents)!=len(B):return None
    if any(left[j] for j in known_labels):return None
    # Static endpoint and parity constraints.
    q = carries(c)
    O={j for j,a in enumerate(c) if a==2 or a==1 and q[j]%2}
    events=defaultdict(list)
    ends=set()
    for t,j in enumerate(known):
        if j is None:continue
        d=w[t];b=j+d
        if b>=len(q) or b in ends:return None
        ends.add(b);events[j].append((t,d))
    for j in known_labels:
        ds=events[j]
        if len(ds)!=c[j] or sum(d%2 for t,d in ds)!=int(j in O):return None
        if len(ds)==2 and ds[0][1]<=ds[1][1]:return None
    for j in B:
        if j in ends or j+1 in ends:return None
        ends.update((j,j+1))
    if ends!=occupied(c):return None
    oddtime={j:t for j,es in events.items() for t,d in es if d%2}
    R=[h-int(j in O) for j,h in enumerate(q)]
    if min(R,default=0)<0:return None
    clear=[0 if x==0 else None for x in R]
    for t,j in enumerate(known):
        if j is None:continue
        d=w[t];a=j+(d%2);b=j+d
        if R[b]!=0 or oddtime.get(b,-1)>=t or any(R[k]<=0 for k in range(a,b)):
            return None
        for k in range(a,b):
            R[k]-=1
            if R[k]==0:clear[k]=t+1
    if any(R):return None
    release={j:max(clear[j],clear[j+1],oddtime.get(j+1,-1)+1) for j in B}
    classes,cap,allowed=classes_for(B,known_labels,release,lo,hi,time)
    # At most 4L breakpoints from clear(j),clear(j+1); at most 2(L+r)
    # from the exceptional oddtime at j+1; at most L+r from known-label cuts.
    r=sum(a==1 for a in c)
    assert len(cap)<=7*len(H)+3*r+1
    return parents,allowed,cap


def count(c,w,stats=None):
    c,w=tuple(c),tuple(w)
    if len(w)!=sum(c) or any(d<0 for d in w):return 0
    large=tuple(d for d in w if d>=2)
    unit=tuple(t for t,d in enumerate(w) if d==1)
    total=0
    for H in large_layouts(c,large):
        b=sum(a==2 and j not in H for j,a in enumerate(c))
        if b>len(unit):continue
        if stats is not None:stats['layouts']+=1
        # Number of nonbinary unit closes is at most L+r; enumerate that
        # small complement rather than all choices of b binary openings.
        for closes in combinations(unit,len(unit)-b):
            op=set(unit)-set(closes)
            T=symbolic_template(c,w,H,op)
            if stats is not None:stats['templates']+=1
            if T is None:continue
            v=forest_count(*T)
            if stats is not None:
                stats['valid_templates']+=1
                stats['classes_max']=max(stats['classes_max'],len(T[2]))
            total+=v
    return total


@lru_cache(maxsize=100000)
def literal_count(c,w):
    if not w:return int(not any(c))
    return sum(literal_count(u,w[1:]) for d,j,u in moves(c) if d==w[0])


def literal_words(c):
    if not any(c):yield ();return
    for d,j,u in moves(c):
        for w in literal_words(u):yield (d,)+w


def random_history(c,rng):
    w=[]
    while any(c):
        d,j,c=rng.choice(moves(c));w.append(d)
    return tuple(w)


def forest_diagnostic(rng,trials=300):
    for z in range(trials):
        b=rng.randrange(0,9);s=rng.randrange(1,5)
        types=sorted(rng.randrange(s) for _ in range(b))
        cap=tuple(types.count(i) for i in range(s))
        parents=[rng.randrange(-1,v) for v in range(b)]
        allowed=[{i for i in range(s) if rng.random()<0.75} for v in range(b)]
        exact=sum(all(types[a[v]] in allowed[v] and (p<0 or a[p]<a[v])
                      for v,p in enumerate(parents)) for a in permutations(range(b)))
        got=forest_count(parents,allowed,cap)
        assert got==exact,(parents,allowed,cap,got,exact)
    return trials


def check():
    rng=random.Random(1154168)
    print('forest assignment diagnostic',forest_diagnostic(rng),flush=True)
    ncheck=0;hcheck=0;stats=Counter()
    # Small exhaustive ternary states (not the prior large spatial census).
    for n in range(5):
        for c in product(range(3),repeat=n):
            words=Counter(literal_words(c))
            for w,f in words.items():
                g=count(c,w,stats)
                assert f==g,(c,w,f,g)
                ncheck+=1;hcheck+=f
    print('literal state/word pairs',ncheck,'histories',hcheck,flush=True)
    # Independently sample complete words and deliberately perturb some.
    for i in range(400):
        n=rng.randrange(1,11)
        c=tuple(rng.randrange(3) for _ in range(n))
        w=random_history(c,rng)
        if w and i%3==0:
            w=list(w);k=rng.randrange(len(w));w[k]=rng.randrange(max(w)+2);w=tuple(w)
        f=literal_count(c,w);g=count(c,w,stats)
        assert f==g,(c,w,f,g)
    print('seeded word checks',400,'stats',dict(stats),flush=True)
    # A nontrivial exact case from the published three-exception dossier.
    c=tuple(2 if i in (0,1,2,4,7,8,9) else 0 for i in range(10))
    w=(12,5,4,3)+(1,0)*5
    assert count(c,w)==120
    # Add arbitrary independent 20 blocks before the nontrivial core.
    # The exact count is far beyond feasible subset DP or history enumeration.
    for g in (10,30,70):
        u=(2,0)*g+c;v=(12,5,4,3)+(1,0)*(5+g)
        s=Counter();got=count(u,v,s)
        assert got==factorial(5+g),(g,got,s)
        print('inflation family g',g,'binary-label factorial',5+g,'digits',len(str(got)),'stats',dict(s),flush=True)
    print('PASS',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--check',action='store_true')
    args=p.parse_args()
    if args.check:check()
