"""Exact cover of the continuous 6-density obstruction region (no floats)."""
from math import isqrt
from functools import lru_cache
D = 4096

def ceil_sqrt(x):
    r = isqrt(x)
    return r + (r*r < x)

@lru_cache(None)
def root(lo, hi):
    x = max(lo, min(D//2, hi))
    return ceil_sqrt(x*(D-x))

def empty(l, h):
    return (sum(l)>3*D or sum(h)<3*D or h[0]<l[1] or h[1]<l[2]
            or sum(l[:3])>3*D//2 or sum(h[:3])<D
            or sum(l[3:])>2*D or sum(h[3:])<3*D//2)

def rejecting_row(l, h):
    for i, a in enumerate(l):
        if a == 0:
            continue
        r = ceil_sqrt(a*(D-a))
        js = range(3,6) if i<3 else range(3)
        z = sum(max(0, 4*a*l[j]-r*root(l[j],h[j]))
                for j in js if j%3!=i%3)
        if 3*z > 8*a*D:
            return i
    return None

def run():
    # Closed boxes: both children contain the bisection point.
    todo = [((0,)*6,(D,)*6)]
    nodes = vacuous = rejected = max_depth = 0
    min_split = D
    while todo:
        l,h = todo.pop(); nodes += 1
        if empty(l,h):
            vacuous += 1; continue
        if rejecting_row(l,h) is not None:
            rejected += 1; continue
        i=max(range(6),key=lambda j:h[j]-l[j])
        w=h[i]-l[i]
        if w<=1:
            raise AssertionError(('unclosed continuous box',l,h))
        min_split=min(min_split,w)
        m=(l[i]+h[i])//2
        ll=list(l);ll[i]=m
        hh=list(h);hh[i]=m
        todo.append((tuple(ll),h));todo.append((l,tuple(hh)))
    assert nodes == 2*(vacuous+rejected)-1
    print(f'PASS D={D} nodes={nodes} empty={vacuous} row_rejected={rejected} min_split_width={min_split}')
    return nodes, vacuous, rejected, min_split

if __name__=='__main__':
    run()
