#!/usr/bin/env python3
"""One-sided factor splitting, with the old common-track lift."""
from math import gcd


def split_factor(S,W):
    g=gcd(W,S); A=W//g
    return g,A if gcd(A//gcd(A,4),S)==1 else None


def split_ok(s,w,d):
    g=gcd(gcd(w,d),s); S=s//g
    return (split_factor(S,w//g)[1] is not None or
            split_factor(S,d//g)[1] is not None)


def get_split_perm(s,r,d,O):
    from sharp_multitrack67 import reduced_map
    from sharp_prime67 import inverse
    q=4*s; g=gcd(gcd(r,d),s); S=s//g; W=r//g; D=d//g
    _,A=split_factor(S,W)
    if A is None:
        if split_factor(S,D)[1] is None: raise ValueError((s,r,d))
        return inverse(get_split_perm(s,d,r,O))
    assert r*d<=q*s and 0<W<4*S and 0<D<4*S and D%S!=0
    local=reduced_map(S,A,D)
    out=[0]*q
    for j,x in enumerate(O[d]):
        if W%2==0 and D%2==0:
            b=(j//2)%g; a=2*((j//2)//g)+j%2
        else:
            b=j%g; a=j//g
        y=local[a]
        if W%2: y=g*y+b
        else: y=2*(g*(y//2)+b)+y%2
        out[x]=O[r][y]
    return out


def ordinary_cap(q,a,w,d):
    """Independent exact count over all source starts, target start 0.
    Other target starts just translate the mapped interval by a*u modulo q.
    """
    assert gcd(a,q)==1 and 0<w<q and 0<d<q
    bits=[0]*q
    for j in range(d): bits[a*j%q]=1
    count=sum(bits[:w]); best=count
    for v in range(1,q):
        count+=bits[(v+w-1)%q]-bits[v-1]
        best=max(best,count)
    return best


def check_three():
    from sharp_multitrack67 import widths
    for s,w,d,g,a,p in [(8190,16793,15977,7,2399,473),
                           (8806,17801,17425,7,2543,491),
                           (9471,18293,19614,11,1663,511)]:
        q=4*s; W=widths(s)
        assert (w,d) in [(r,q-1-t) for r,t in zip(W,W[1:])] or (d,w) in [(r,q-1-t) for r,t in zip(W,W[1:])]
        assert w==g*a and s%g==0 and gcd(a,q)==1 and w*d<=q*s
        assert split_ok(s,w,d) and p==2*len(W)+1
        cap=ordinary_cap(q,a,w,d)
        assert cap<=s
        print(s,w,d,g,a,cap,p)

if __name__=='__main__': check_three()
