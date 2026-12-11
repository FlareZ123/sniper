#!/usr/bin/env python3
"""Exhaustive scalar remainder for nonprimitive directions with direct C_p.
Uses the proven monotone cutoff intervals from inactive_zero_scalar83.py.
The only insufficient scalar bounds are covered by primary_spike_tail83.py.
"""
from inactive_zero_scalar83 import C, bounds, values


def raw_bound(p, k, e):
    return sum(2*((k-h)//2+1 if e==1 else (k-h+1)//2)
               for h in range(1,k+1) if h%p)


def high_bound(p, g, k, q, e):
    if q>k:
        return raw_bound(p,k,e)
    M=p*g//q
    return q*sum(C(2*M-2,(k-h)//q)+C(M-1,(k-h)//(2*q))
                 for h in range(1,q) if h%p)


def cells():
    out=set()
    for p,g in ((3,9),(3,27),(5,25),(7,49)):
        for k in range(p+1,p*g-1,2):
            s,b=divmod(k-1,p)
            out.add((p,g,s,b+1))
    jobs=bounds()
    assert len(jobs)==237 and max(x[3] for x in jobs)==18053
    for p,s,L,R in jobs:
        g=p*p
        while g<R:
            if g>=L:
                for b in range(1+(s%2==0),p+1,2):
                    if s*p+b<p*g-1:
                        out.add((p,g,s,b))
            g*=p
    return sorted(out)


def main():
    surv=[];num=0
    cs=cells()
    for p,g,s,b in cs:
        k=s*p+b
        O,E=values(p,g,s,b)
        for e in (-1,1):
            q=p*p
            while q<=g:
                num+=1
                H=high_bound(p,g,k,q,e)
                if abs(O+e*E)<=H:
                    surv.append((p,g,s,b,e,q,O+e*E,H))
                q*=p
    print('cells',len(cs),'scalar comparisons',num,'survivors',len(surv))
    print(surv)
    assert surv==[(3,9,1,1,1,9,-8,10),
                  (3,9,3,1,-1,9,84,135),
                  (3,9,3,1,1,9,56,135)]
    print('PASS: all insufficient bounds are in previously exhausted C3 x C9')


if __name__=='__main__':
    main()
