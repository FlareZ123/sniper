#!/usr/bin/env python3
"""Rank-free paired extraction certificate, finite part only.
Phase 1 m>=44 and phase 2 m>=80 are proved analytically in the manuscript.
No enumeration of isomorphism types, binary ranks or actual sets.
"""
from math import isqrt


def F(m):
    return 1+(m+1)**2//4


def Q(c, L):
    assert c >= 0 and L > 0
    k, r = divmod(c, L)
    return 1+(L-r)*(F(k)-1)+r*(F(k+1)-1)


def divceil(x,y):
    return -(-x//y)


def divisors4(M):
    return sorted({h for d in range(1,isqrt(M)+1) if M%d==0
                   for h in (d,M//d) if h<M and h%4==0})


def main():
    profiles = [0,0]
    rows = [0,0]
    smallest_margin = [None,None]
    for m in range(14,80):
        for M in range(4*divceil(max(100,F(m-1)+1),4),
                       F(m)+(2*m-3)//4,4):
            D = max(1,M-F(m)+1)
            vmax2 = 2*m-3-4*D
            if vmax2 < (m%2)**2:
                continue
            v = isqrt(vmax2)
            v -= (v-m)%2
            for p in (0,1):
                if p==0 and m>=44:
                    continue
                profiles[p] += 1
                b = 4 if p==0 else (m+v)//4+2
                for h in divisors4(M):
                    q = M//h
                    L = 3*h//4 if p==0 else h//2
                    for a in range(min(m,L-(3 if p==0 else 2))+1):
                        if F(a)>=h or q*F(a)>=F(m):
                            break
                        c = max(0,m-a-b)
                        z = Q(c,L)
                        if p==1:
                            x = m-a
                            c = max(c,1,divceil(3*x-v,4)-2,divceil(2*x,3)-2)
                            c1 = max(divceil(c,2),divceil(x,2)-1)
                            c2 = max(0,c-c1)
                            z = max(c+1,Q(c,L),Q(c1,h//4)+Q(c2,h//4)-1)
                        B = max(F(a),h//2)
                        rows[p] += 1
                        if z>=q or (q-z)*(h-B)<D:
                            continue
                        margin = h*z+(q-z)*B-F(m)
                        assert margin>=0, (p,m,M,v,h,a,z,B,margin)
                        if smallest_margin[p] is None or margin<smallest_margin[p]:
                            smallest_margin[p]=margin
    print('PASS: profiles', profiles, 'lift/origin rows',rows,
          'minimum non-defect-excluded mass margins',smallest_margin)


if __name__=='__main__':
    main()
