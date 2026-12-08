#!/usr/bin/env python3
"""Finite diagnostics for the analytic symmetric uniform-deck boundary proof."""
from collections import defaultdict, deque

def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for a in range(n + 1):
            for tail in comps(n - a, k - 1):
                yield (a,) + tail

def quota(x, b):
    return sum(a // b for a in x)

def move(x, i, j, d):
    y = list(x)
    y[i] -= d
    y[j] += d
    return tuple(y)

def pairs(x, b):
    return ((i, j) for i, a in enumerate(x) if a >= b
            for j, c in enumerate(x) if i != j and c > 0)

def reserve(x, i, j, a, c):
    y = list(x)
    y[i] -= a
    y[j] -= c
    assert min(y) >= 0
    return y

def merge_fits(y, z, b, q):
    return any(a >= z and quota(y, b) - a // b + (a-z)//b >= q
               for a in y)

def signature(x, d):
    return tuple((a-1) % d + 1 if a else 0 for a in x)

def high_edge(x, i, j, b, t):
    return quota(reserve(x, i, j, b, 1), b) >= t

def audit_shape(b, k, t):
    d = b-1
    m = d*k
    n = b*t+m
    groups = defaultdict(list)
    counts = [0]*5
    dense = b == 3 and m in (t+1, t+2)
    for x in comps(n,k):
        Q=quota(x,b)
        assert Q >= t
        if Q == t:
            assert all(a%b == d for a in x)
        else:
            groups[signature(x,d)].append(x)
        for i,j in pairs(x,b):
            y=reserve(x,i,j,b,1)
            assert merge_fits(y,2,b,t-1)
            counts[0]+=1
            w=move(x,i,j,d)
            if Q>t and quota(w,b)>t:
                if not high_edge(x,i,j,b,t):
                    assert any(h != i and h != j and x[h] > 0
                               and high_edge(x,i,h,b,t)
                               and high_edge(move(x,i,h,d),h,j,b,t)
                               for h in range(k))
                counts[1]+=1
            if dense:
                assert merge_fits(y,4,3,t-2)
                if not merge_fits(y,6,3,t-3):
                    assert (k,t,quota(y,3)) == (3,4,3)
                counts[2]+=1
                if x[i]>=4 and x[j]>=2:
                    if quota(reserve(x,i,j,4,2),3) < t-1:
                        assert any(h!=i and h!=j and x[h]>=2
                                   and quota(reserve(x,i,h,4,2),3)>=t-1
                                   and quota(reserve(move(x,i,h,2),h,j,4,2),3)>=t-1
                                   for h in range(k))
                    counts[3]+=1
    for xs in groups.values():
        unvisited=set(xs)
        queue=deque([unvisited.pop()])
        while queue:
            x=queue.popleft()
            for i,j in pairs(x,b):
                y=move(x,i,j,d)
                if y in unvisited:
                    unvisited.remove(y)
                    queue.append(y)
        assert not unvisited
        counts[4]+=1
    return counts

def audit_attachment(b,k,t):
    d=b-1; m=d*k
    if m<t+b: return 0
    checks=0
    for quota_vec in comps(t,k):
        for a in range(3):
            for j in range(a+1):
                for q in range(t-a+1):
                    r=q+a-j; e=t-a-q; u=m-2-q+j
                    if not r or u<=0: continue
                    if max(quota_vec)>=a or (q>0 and max(quota_vec)>=j):
                        source=a if max(quota_vec)>=a else j
                        h=next(i for i,v in enumerate(quota_vec) if v>=source)
                        units=[d]*k; units[h]-=2-source
                        assert sum(units)==m-2+source
                        assert sum(v>0 for v in units)>=2
                        assert d%b!=0
                    elif j<=1:
                        assert a==2 and max(quota_vec)==1 and q==0
                        assert sum(quota_vec)>=2
                        assert t-j>=r and r>=1
                        assert d%b!=0
                    else:
                        assert a==j==2 and t<=k and m>=2*t-2
                    checks+=1
    return checks

if __name__ == '__main__':
    shapes=[(b,k,t) for b in (3,4,5) for k in (3,4)
            for t in (2,3,4) if (b-1)*k>=t+1]
    shapes += [(3,3,5),(3,4,6),(3,4,7),(3,5,2)]
    total=[0]*5; attach=0
    for b,k,t in shapes:
        counts=audit_shape(b,k,t)
        total=[a+c for a,c in zip(total,counts)]
        attach+=audit_attachment(b,k,t)
    print('PASS',len(shapes),'shapes;',
          dict(zip(('zero-merge transfers','high-state transfers','dense merges',
                    'grouped transfers','high components'),total)),
          '; low-attachment cases',attach)
