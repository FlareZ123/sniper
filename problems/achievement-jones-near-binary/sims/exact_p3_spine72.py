#!/usr/bin/env python3
"""Directed-integer finite certificates for exact multiplicities in GPW P3.

No numerical floating-point or search is used. At witness k, a specified
sparse spine gives a level-m overlap. All labelled prefixes intersecting its
middle half are exhaustively descended to K. The output supplies the number
of covering hulls and a conservative future-event measure margin.
"""
import argparse


def floor_reciprocal(P, j):
    """floor(2^P/(2^j+1)); binary expansion repeats 0^j 1^j."""
    n, r = divmod(P, 2*j)
    width, pattern, out = 2*j, (1 << j)-1, 0
    while n:
        if n & 1:
            out = (out << width) | pattern
        n >>= 1
        if n:
            pattern = (pattern << width) | pattern
            width *= 2
    return (out << r) | ((1 << max(0, r-j))-1)


class Enclosure:
    def __init__(self, P):
        self.P = P
        self.Q = 1 << P
        # All omitted even corrections after M have sum < 2^-P.
        self.M = 2*((P+2)//4)
        assert 2*self.M+4 > P
        # No O(P^2)-bit array: keep one running sum while descending.

    def deficit_ceil(self, j):
        return sum((self.Q >> i)-floor_reciprocal(self.P,i)
                   for i in range(2*(j//2+1),self.M+1,2))

    def weight(self, j):
        if j & 1:
            x = self.Q >> j
            return x,x
        x = floor_reciprocal(self.P,j)
        return x,x+1

    def tail(self, j, dceil=None):
        k = j//2+1
        dy = self.Q >> j
        if k > self.M//2:
            return dy-1,dy
        if dceil is None:
            dceil=self.deficit_ceil(j)
        count = self.M//2-k+1
        return dy-dceil-1,dy-dceil+count


def witness(k):
    assert k >= 2
    # m_s = 3*2^(s-1)-2, s=2,...,k, and m_{s+1}=2*m_s+2.
    m = 3*(1 << (k-1))-2
    K = m + 3 + (k.bit_length()+1)//2
    P = 2*K+80
    model = Enclosure(P)
    Q = model.Q
    alo,ahi = model.weight(m)
    rlo,rhi = model.tail(m)
    lo=hi=0
    j=4
    while j <= m:
        x,y = model.weight(j-1)
        lo += x; hi += y
        if j < m:
            x,y = model.weight(j)
            lo += x; hi += y
        j=2*j+2
    # Middle half of the guaranteed full overlap of the specified parent.
    left,right=hi+ahi,lo+rlo
    assert left < right
    trim=(right-left)//4
    a,b=left+trim,right-trim
    assert 0 < a < b < Q//2
    # Start with bit 1 absent; all labels with bit 1 present start >= 1/2.
    # Each element is a separately labelled path, even if enclosures coincide.
    nodes=[(0,0)]
    maxnodes=1
    dceil=model.deficit_ceil(1)
    for j in range(2,K+1):
        x,y=model.weight(j)
        if j%2==0 and j<=model.M:
            dceil-=(Q>>j)-x
        _,rhi=model.tail(j,dceil)
        new=[]
        for l,h in nodes:
            for L,H in ((l,h),(l+x,h+y)):
                # Necessary condition for the real hull to meet the open cell.
                if L < b and H+rhi > a:
                    new.append((L,H))
        nodes=new
        maxnodes=max(maxnodes,len(nodes))
    rlo,_=model.tail(K,dceil)
    assert len(nodes)==k
    assert all(H<=a and L+rlo>=b for L,H in nodes)
    # Each active depth-K hull's total descendant event length is <= 4^-K.
    # Strictly more than k times this bound remains inside the cell.
    budget=k*(Q>>(2*K))
    assert b-a > budget
    margin=(b-a)//budget
    coeff=1000000*(b-a)//(Q>>(2*m))
    print(f'k={k:2} m={m:6} K={K:6} P={P:6} '
          f'cell>={coeff}/1000000*4^-m margin={margin} '
          f'possible={len(nodes)} maxnodes={maxnodes}',flush=True)
    return m,K,P,coeff,margin


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--first',type=int,default=2)
    p.add_argument('--last',type=int,default=15)
    a=p.parse_args()
    for k in range(a.first,a.last+1): witness(k)
    print('PASS all requested exact positive-measure cardinalities')

if __name__=='__main__': main()
