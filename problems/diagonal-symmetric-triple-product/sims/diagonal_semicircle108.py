#!/usr/bin/env python3
"""Exact witnesses for the odd connected-port theorem (no dependencies)."""
import argparse
import itertools
import random


def representative(w):
    m = len(w)
    x = [-1] * (2*m)
    for i, t in enumerate(w):
        a, b = divmod(t, 2)
        nxt = (i+1) % m
        an = w[nxt]//2
        x[2*i+a] = 2*i+b
        x[2*nxt+1-an] = 2*i+1-b
    assert sorted(x) == list(range(2*m))
    return x


def cycles(x, vertices=None):
    rem = set(range(len(x))) if vertices is None else set(vertices)
    out = []
    while rem:
        i = min(rem); c = []; j = i
        while j in rem:
            rem.remove(j); c.append(j); j = x[j]
        assert j == i
        out.append(c)
    return out


def canonical(w):
    m = len(w)
    rw = tuple(2*(1-w[-i % m]//2)+1-w[(-i-1) % m] % 2 for i in range(m))
    return w == min([w[i:]+w[:i] for i in range(m)] +
                    [rw[i:]+rw[:i] for i in range(m)])


def balanced_cut(w):
    m = len(w); z = tuple(e for t in w for e in divmod(t, 2))
    for i in range(m):
        j = 2*i
        if z[j] != z[(j+m) % (2*m)]:
            continue
        if len({z[(j+t) % (2*m)] for t in range(1,m)}) != 2:
            continue
        if len({z[(j+m+t) % (2*m)] for t in range(1,m)}) != 2:
            continue
        return i
    raise AssertionError(('cut missing', w))


def connected(x, vertices, bases):
    """Connectedness under x plus all diagonal base permutations on bases."""
    bases = set(bases); vertices = set(vertices)
    lab = lambda v: v % 2 if v//2 in bases else v+2
    labels = {lab(v) for v in vertices}
    adj = {v:set() for v in labels}
    for v in vertices:
        assert x[v] in vertices
        u,t = lab(v),lab(x[v]); adj[u].add(t);adj[t].add(u)
    todo = [next(iter(labels))]; seen = set(todo)
    while todo:
        for t in adj[todo.pop()]-seen:
            seen.add(t);todo.append(t)
    return seen == labels


def swap_right(x, a, b):
    for e in (0,1):
        i,j = 2*a+e,2*b+e
        x[i],x[j] = x[j],x[i]


def reduce_color(y, h, vertices, bases):
    """Search at most two diagonal switches per reduction, as in the lemma."""
    assert connected(y, vertices, bases)
    switches = list(itertools.combinations(bases,2))
    def apply(a,b):
        swap_right(y,a,b);h[a],h[b]=h[b],h[a]
    c = len(cycles(y,vertices));assert c % 2 == 1
    while c > 1:
        found = False
        for a,b in switches:
            apply(a,b)
            if len(cycles(y,vertices)) == c-2:
                found = True;break
            apply(a,b)
        if not found:
            for a,b in switches:
                apply(a,b)
                for d,e in switches:
                    apply(d,e)
                    if len(cycles(y,vertices)) == c-2:
                        found=True;break
                    apply(d,e)
                if found:break
                apply(a,b)
        assert found, ('reduction failed', y, vertices, bases, c)
        c -= 2


def witness(w):
    m = len(w); k = m//2; i = balanced_cut(w); x=representative(w)
    at = lambda j:(i+j)%m
    g0=list(range(m));red_bases=[at(j) for j in range(1,k+1)]
    blue_bases=[at(j) for j in range(k+1,2*k+1)]
    for j in range(k):g0[at(j)]=at(j+1)
    g0[at(k)]=i
    red = {2*b+e for b in red_bases for e in (0,1)} | {2*i+w[i]//2}
    blue = set(range(2*m))-red
    y=[2*g0[v//2]+v%2 for v in x]
    h=list(range(m));odd=None
    for vertices,bases in [(red,red_bases),(blue,blue_bases)]:
        cs=cycles(y,vertices);s=(m-len(cs))%2
        if odd is None:odd=s
        else:assert odd==s
        assert connected(y,vertices,bases)
        assert sum(len(c)>1 for c in cs)==1
        if s:
            # Keep one fixed point, freeze its base, and merge all remaining cycles.
            for c in cs:
                if len(c)!=1:continue
                f=c[0];b=f//2
                if b not in bases:continue
                vv=vertices-{f};bb=[a for a in bases if a!=b]
                if connected(y,vv,bb):break
            else:raise AssertionError(('no removable singleton',w,i,cs))
            reduce_color(y,h,vv,bb)
        else:
            reduce_color(y,h,vertices,bases)
    g=[h[v] for v in g0]
    literal=[2*g[v//2]+v%2 for v in x]
    lengths=sorted(map(len,cycles(literal)))
    assert lengths==([1,1,m-1,m-1] if odd else [m,m]),(w,lengths)
    assert all(lengths.count(n)%2==0 for n in lengths)
    return odd


def eligible(w):
    x=representative(w);m=len(w)
    r=sum((i^j)&1 for i,j in enumerate(x))//2
    return (2*m-len(cycles(x)))%2==0 and 2<=r<m


def main():
    p=argparse.ArgumentParser();p.add_argument('--max-m',type=int,default=9)
    p.add_argument('--random',type=int,default=200);a=p.parse_args()
    for m in range(7,a.max_m+1,2):
        n=odd=0
        for w in itertools.product(range(4),repeat=m):
            if canonical(w) and eligible(w):
                odd+=witness(w);n+=1
        print(f'm={m} exact connected even intermediate types={n} odd-cut={odd} even-cut={n-odd}',flush=True)
    rng=random.Random(1081209);n=odd=0
    while n<a.random:
        m=rng.randrange(7,40,2);w=tuple(rng.randrange(4) for _ in range(m))
        if eligible(w):odd+=witness(w);n+=1
    print(f'random seed=1081209 cases={n} odd-cut={odd} PASS',flush=True)

if __name__=='__main__':main()
