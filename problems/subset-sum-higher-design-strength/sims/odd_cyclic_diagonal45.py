#!/usr/bin/env python3
"""Exact scalar replay for Agent45's p=3 primitive-direction theorem.

The infinite-domain proof is the Fourier/interval reduction in the manuscript.
The literal DP and the four representative tables are the finite certificate.
"""
from itertools import product
from math import comb


def filtered(h, k, alpha, x):
    out = 0
    for ell in range(1, h):
        if ell % 3 == 0:
            continue
        t, u = alpha * ell % h, (1-alpha) * ell % h
        j0 = (x-2*ell) % 3
        for v in range((k-t-u)//h + 1):
            K = k-t-u-h*v
            out += (v+1) * ((K-j0)//3+1)
    return out % 3


def literal(h, k, alpha, x):
    return sum(1 for t in range(1, k) for u in range(1, k-t+1)
               if t % 3 and u % 3 and (t-alpha*(t+u)) % h == 0
               for j in range(k-t-u+1) if (j+2*(t+u)-x)%3 == 0) % 3


def weight(b, x, r):
    return ((b-r-(x-2*r)%3)//3+1) % 3


def interval(lo, hi, b, x):
    if hi < lo:
        return 0
    return sum(((hi-r)//9-(lo-r)//9)*weight(b,x,r)
               for r in (1,2,4,5,7,8)) % 3


def fast(h,q,b,alpha,x):
    intervals = [(0,h//2)] if alpha==2 else [(j*h//4,(j+1)*h//5) for j in range(4)]
    W=interval(0,h-1,b,x)
    P=interval(0,b,b,x)
    C=sum(interval(l,r,b,x) for l,r in intervals)
    CP=sum(interval(l,min(r,b),b,x) for l,r in intervals)
    return (q*(q+1)//2*W+(q+1)*P-q*C-CP)%3


def axis(q,b,x):
    if q==0:
        return 0
    return sum((L+1)*A-L*(L+1)//2 for r in (1,2)
               for L,A in [((b-r)//3,(b-r-(x-2*r)%3)//3+1)])%3


def profiles(h,x):
    return ([0,1,2,3,(h-1)//2,h-4,h-3,h-2,h-1] if x==0 else
            [0,1,(h-3)//2,(h-1)//2,h-3,h-2,h-1] if x==1 else
            [0,1,2,(h-3)//2,h-5,h-4,h-3,h-2,h-1])


def block_dp27():
    n=27; d=[[0]*n for _ in range(12)];d[0][0]=1
    for y in range(2,n):
        for k in range(11,0,-1):
            for x in range(n):
                d[k][x]+=d[k-1][(x-y)%n]
    return d[11]


def main():
    lit=0; base=0; comp=0; transitions=0; terminals=0
    for h in (3,9,27):
        for k,x,alpha in product(range(27),range(3),range(2,h,3)):
            assert filtered(h,k,alpha,x)==literal(h,k,alpha,x)
            lit+=1
    for k,x in product(range(27),range(3)):
        for h,alpha in [(3,2),(9,2),(9,5)]:
            assert filtered(h,k,alpha,x)==filtered(h,k+27,alpha,x)
            base+=1
    for x in range(3):
        assert [k for k in range(27) if all(filtered(h,k,a,x)==0 for h,a in [(3,2),(9,2),(9,5)])]==profiles(27,x)
        t9=[k for k in (2,3) if filtered(3,k,2,x)==0]
        assert t9==([2,3] if x==0 else [] if x==1 else [2])
        t27=[k for k in range(2,12) if filtered(3,k,2,x)==0 and all(filtered(9,k,a,x)==axis(k//9,k%9,x) for a in (2,5))]
        assert t27==([2,3] if x==0 else [11] if x==1 else [2])
    for h in (27,81,243,729):
        for x in range(3):
            lift=[];terminal=[]
            for q,b in product(range(3),profiles(h,x)):
                k=q*h+b
                vs=[]
                for a in (2,5):
                    v=fast(h,q,b,a,x)
                    assert v==filtered(h,k,a,x)
                    assert v==fast(h+540,q,b if b<=3 else b+540 if b>=h-5 else b+270,a,x)
                    vs.append(v);comp+=1
                transitions+=1
                if vs==[0,0]:lift.append(k)
                if 2<=k<=(3*h-3)//2:
                    terminals+=1
                    if vs==[axis(q,b,x)]*2:terminal.append(k)
            assert lift==profiles(3*h,x)
            assert terminal==([2,3] if x==0 else [] if x==1 else [2])
    row=block_dp27()
    assert sum(row)==comb(25,11)
    assert [row[x]%60 for x in range(1,27,3)]==[29,28,28,29,29,29,30,29,29]
    print(f'PASS: literal={lit}, base_period={base}, compressed_comparisons={comp}, transition_cells={transitions}, terminal_cells={terminals}; C27 DP and 9 residues PASS')

if __name__=='__main__':main()
