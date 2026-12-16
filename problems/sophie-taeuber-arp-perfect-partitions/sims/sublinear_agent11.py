"""Exact strip construction for the Sophie Taeuber-Arp sublinear defect problem.
All computations are integers. The theorem is asymptotic and gives n>=16**6.
"""
from math import isqrt
from argparse import ArgumentParser


def root6(n):
    lo, hi = 0, 1 << ((n.bit_length() + 5)//6)
    while lo + 1 < hi:
        m = (lo + hi)//2
        if m**6 <= n:
            lo = m
        else:
            hi = m
    return lo


def distinct_parameters(n, k):
    assert k > 0 and k*(k+1)//2 <= n
    q, r = divmod(n-k*(k-1)//2, k)
    assert q >= 1 and 0 <= r < k
    return q, r


def distinct_sum(n, k):
    q, r = distinct_parameters(n, k)
    return list(range(q, q+k-r)) + list(range(q+k-r+1, q+k+1))


def strips(n):
    """Yield (rhombus, local strip offset, width, count, q, r).
    The heights are the distinct_sum(n,count) sequence, encoded by q,r.
    Local square coordinates (x,y) map to axial (x,-y), then rotate 120*j.
    """
    m = root6(n)
    assert m >= 16
    used = set()
    for j in range(3):
        widths = distinct_sum(n, isqrt(n)//(4*(j+1)))
        assert sum(widths) == n and len(set(widths)) == len(widths)
        off = 0
        for w in widths:
            assert w not in used
            used.add(w)
            count = w//(16*m)
            q,r = distinct_parameters(n,count)
            yield j,off,w,count,q,r
            off += w
        assert off == n


def statistics(n):
    lo,hi,cnt = 6*n*n,0,0
    max_width,min_height=0,n
    total=0
    for j,off,w,k,q,r in strips(n):
        assert k*q+k*(k-1)//2+r == n
        low,high=2*w*q,2*w*(q+k-1+bool(r))
        lo,hi=min(lo,low),max(hi,high)
        max_width=max(max_width,w)
        min_height=min(min_height,q)
        cnt+=k
        total+=2*w*n
    assert max_width < min_height
    assert total == 6*n*n
    assert (hi-lo)**6 <= 3380**6*n**5
    return cnt,lo,hi,hi-lo,max_width,min_height


def polygons(n):
    """Optional expansion into exact axial vertex lists (may be very large)."""
    def rot(p,j):
        u,v=p
        for _ in range(2*j):
            u,v=-v,u+v
        return u,v
    for j,x,w,k,q,r in strips(n):
        y=0
        for h in distinct_sum(n,k):
            yield tuple(rot(p,j) for p in ((x,-y),(x+w,-y),(x+w,-y-h),(x,-y-h)))
            y+=h
        assert y==n


if __name__=='__main__':
    p=ArgumentParser();p.add_argument('n',nargs='*',type=int,default=[16**6,16**6+12345,10**9,10**12]);a=p.parse_args()
    for n in a.n:
        print(n,statistics(n))
