#!/usr/bin/env python3
"""Exact rational regressions of the digit-pair, carry, and crossover lemmas.

Usage: python3 check_cantor_rotation1.py [max_m] (default 6).
No numerical quadrature or floating-point decisions.
"""
from fractions import Fraction as Q
from itertools import product
import sys


def digits(a, m):
    z = [0]*m
    for i in range(m-1,-1,-1):
        a,z[i] = divmod(a,3)
    assert a == 0
    return z


def allowed(d, sign):
    return (0,1,2) if d == 1 else ((0,1) if (d == 0) == (sign == 1) else (1,2))


def cells(a, m, sign=1):
    z=[0]
    for d in digits(a,m):
        z=[3*x+b for x in z for b in allowed(d,sign)]
    return z


def merge(intervals):
    z=[]
    for a,b in sorted(intervals):
        if z and a<=z[-1][1]:
            z[-1]=(z[-1][0],max(z[-1][1],b))
        else:
            z.append((a,b))
    return z


def wrap(a,length,L):
    a%=L
    b=a+length
    return [(a,b)] if b<=L else [(a,L),(0,b-L)]


def gaps(intervals,L):
    z=merge(intervals)
    g=[b[0]-a[1] for a,b in zip(z,z[1:])]+[z[0][0]+L-z[-1][1]]
    return [x for x in g if x]


def phase(m,sign):
    R=3**m; L=2*R
    B=[cells(a,m,sign) for a in range(R)]
    hist={}
    for j in range(R):
        a,b=j//2,(j+R)//2
        ints=[(2*x,2*x+2) for x in B[a]]
        for x in B[b]:
            ints.extend(wrap(2*x-R,2,L))
        gs=gaps(ints,L)
        for g in gs:
            hist[g]=hist.get(g,0)+1
        if sign == 1:
            # Exact carry identity for the midpoint of the jth y-cell.
            y=Q(2*j+1,4*R)
            c=0; score=Q(0); deficit=Q(0)
            for i,(d,e) in enumerate(zip(digits(a,m),digits(b,m)),1):
                y*=3
                assert y//1==d
                y-=d
                nxt=int(y>=Q(1,2))
                assert e+3*c==d+1+nxt
                w=int(d==0)+int(e==2)
                assert 3*(3 if c==0 else 1)==4*w+(3 if nxt==0 else 1)+2*int(c==nxt)
                score+=Q(w,3**i)
                deficit+=Q(int(c==nxt),2*3**i)
                c=nxt
            assert score+deficit+Q(3 if c==0 else 1,4*R)==Q(3,4)
            outer=max(Q(0),score-Q(1,2))
            assert all(Q(g,L)<=Q(1,6) or Q(g,L)==outer for g in gs)
            if outer>Q(1,6):
                assert sum(Q(g,L)==outer for g in gs)==1
    return hist


def moment(hist,m,s,tau=Q(0)):
    R=3**m; L=2*R
    return sum(n*max(Q(0),Q(g,L)-tau/2)**(s+1) for g,n in hist.items())/((s+1)*R)


def main(max_m):
    for sign in (-1,1):
        pair={(a+b,b+c) if sign==1 else (1+b-a,1+c-b) for a,b,c in product(range(2),repeat=3)}
        assert pair=={(d,e) for d in range(3) for e in allowed(d,sign)}
        assert len(pair)==7
        for k in range(1,5):
            for m in range(1,k+1):
                prefixes=set()
                for z in product(range(2),repeat=2*k+m):
                    out=tuple(z[i]+z[i+k] if sign==1 else 1+z[i+k]-z[i] for i in range(k+m))
                    prefixes.add(out)
                assert len(prefixes)==3**(k-m)*7**m
                assert all(x[k+i] in allowed(x[i],sign) for x in prefixes for i in range(m))
    old=[Q(0)]*3
    for m in range(1,max_m+1):
        hp=phase(m,1); hm=phase(m,-1)
        assert hp==hm
        assert Q(max(hp,default=0),2*3**m)<=Q(1,4)
        values=[moment(hp,m,s) for s in (1,2,3)]
        assert all(a<=b for a,b in zip(old,values))
        old=values
        assert moment(hp,m,1,Q(1,2))==0
        print(m, 'max-gap', Q(max(hp,default=0),2*3**m), 'F1,F2,F3', *values, flush=True)
    print('PASS: prefix counts, exact carries, phase reflection, gap ceiling and monotonicity')


if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 6)
