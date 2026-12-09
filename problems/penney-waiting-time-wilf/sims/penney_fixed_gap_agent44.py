#!/usr/bin/env python3
"""Exact replay of equal-gap collision enumeration and third-cluster separation.
Run: python3 penney_fixed_gap_agent44.py ./gap [max_D], default max_D=8.
The executable must be built from penney_fixed_gap_agent44.cpp.
"""
from math import comb, isqrt
from subprocess import check_output
import re
import sys


def c2(a, d, c):
    return comb(2*a+d, a)*comb(2*c+d, c)


def c3(a, d, c):
    left = [comb(2*a+d+t, a)*comb(a+d+t,t) for t in range(a+1)]
    right = [comb(3*c+d-r,c)*comb(2*c+d-r,c-r) for r in range(c+1)]
    out = 0
    for t, l in enumerate(left):
        h = d-1+a-t
        term = 1
        subtotal = 0
        for r, v in enumerate(right):
            subtotal += term*v
            term = term*(r+h+1)//(r+1)
        out += l*comb(h,a-t)*subtotal
    return out


def adjacent(d):
    k = (d+1)*(d-2)//2
    n = d*d*(d*d-1)//4
    return {(k+u,d,k+n//u+1,k+u+1,d,k+n//u)
            for u in range(1,isqrt(n)+1) if n%u==0 and u<n//u}


def main():
    exe=sys.argv[1]
    end=int(sys.argv[2]) if len(sys.argv)>2 else 8
    for d in range(2,end+1):
        text=check_output([exe,str(d)],text=True)
        lines=text.splitlines()
        rows=set()
        for line in lines[1:]:
            vals=list(map(int,re.findall(r'\d+',line)))
            assert len(vals)==7,line
            m,a,D,c,b,E,x=vals
            assert D==E==d and a+d+c==b+d+x==m
            assert a<b<=x and a<=c
            assert c2(a,d,c)==c2(b,d,x)
            assert c3(a,d,c)<c3(b,d,x),line
            rows.add((a,d,c,b,d,x))
        expected=adjacent(d)
        if d==2:expected.add((0,2,13,2,2,11))
        assert len(rows)==len(lines)-1
        assert rows==expected,(d,rows^expected)
        assert f'collisions={len(rows)}' in lines[0]
        print(lines[0], 'all c3 strictly separated; exact divisor set matched',flush=True)

if __name__=='__main__':main()
