#!/usr/bin/env python3
"""Exact increasing-concave-order induction checks for Huffman-shaped trees.
The universal power-of-two theorem is analytic; this only certifies a finite
range of arbitrary leaf counts at each specified rational p.
"""
import argparse
from itertools import accumulate
from math import gcd


def combine(a,b,pnum,pden):
    n=len(a)+len(b)-2
    # Nonnegative polynomial coefficients; each convolution coefficient is
    # at most the product of the two total counts. Byte blocks prevent carry.
    width=max(1,(sum(a).bit_length()+sum(b).bit_length()+7)//8)
    aint=int.from_bytes(b''.join(x.to_bytes(width,'little') for x in a),'little')
    bint=int.from_bytes(b''.join(x.to_bytes(width,'little') for x in b),'little')
    raw=(aint*bint).to_bytes(width*(n+1),'little')
    c=[pnum*int.from_bytes(raw[i*width:(i+1)*width],'little') for i in range(n+1)]
    ta=sum(a);tb=sum(b)
    for i in range(min(len(a),len(b))):
        nxt=(ta-a[i])*(tb-b[i])
        c[i]+=(pden-pnum)*(ta*tb-nxt)
        ta-=a[i];tb-=b[i]
    assert sum(c)==pden*sum(a)*sum(b)
    return tuple(c)


def cap(a):
    return tuple(accumulate(reversed(tuple(accumulate(reversed(a[1:]))))))


def split(n):
    # Huffman shape for n equal deterministic leaf sizes. In a complete
    # tree, fill the lowest level consecutively from one end.
    h=1<<(n.bit_length()-1)
    if n==h:return h//2,h//2
    i=max(h//2,n-h)
    return i,n-i


def run(nmax,pnum,pden):
    assert 0<pnum<pden and gcd(pnum,pden)==1
    H=[(),(0,1)]
    checks=0;worst=None
    for n in range(2,nmax+1):
        i,j=split(n);h=combine(H[i],H[j],pnum,pden);H.append(h)
        hc=cap(h)
        for i in range(1,n//2+1):
            c=combine(H[i],H[n-i],pnum,pden);cc=cap(c);checks+=1
            for k,(x,y) in enumerate(zip(cc,hc),1):
                if x>y:
                    print(f'FAIL p={pnum}/{pden}, n={n}, split={i}+{n-i}, cap={k}, gap={x-y}, mean_gap={cc[-1]-hc[-1]}',flush=True)
                    return False
        if n%32==0:print(f'PASS p={pnum}/{pden}, through n={n}, splits={checks}',flush=True)
    print(f'PASS p={pnum}/{pden}, all n <= {nmax}, {checks} exact root splits',flush=True)
    return True

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--nmax',type=int,default=128);ap.add_argument('--p',nargs='+',default=['1/10','1/4','1/2','3/4','9/10']);args=ap.parse_args()
    for s in args.p:
        a,b=map(int,s.split('/'));run(args.nmax,a,b)
