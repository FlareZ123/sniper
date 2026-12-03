#!/usr/bin/env python3
"""Finite diagnostics for the eventual-exact chromatic threshold proof."""
from math import gcd

def run():
    nrect=npoints=nparity=0
    for a in range(1,13):
        for b in range(a+1,15):
            if gcd(a,b)>1:continue
            f=a*b-a-b
            for L in range(b-1,24):
                W={a*u+b*v for u in range(L+1) for v in range(L+1)}
                assert set(range(f+1,L*(a+b)-f))<=W
                nrect+=1
    for k in range(3,25):
        l=k-1;L=3*l
        E={(r,s) for r in range(k) for s in range(k) if r!=s}
        E2={(r+u,s+v) for r,s in E for u,v in E}
        E3={(r+u,s+v) for r,s in E2 for u,v in E}
        for u in range(L+1):
            for v in range(L+1):
                if abs(u-v)>=6 or (3<=u<=L-3 and 3<=v<=L-3):
                    assert (u,v) in E3,(k,u,v)
                    npoints+=1
    for k in range(5,501):
        # Largest gap of the parity required by odd D (complement in rectangle).
        parity=k%2  # 0 for even k, 1 for odd k
        f=max((k*q+r for r in range(1,k) for q in range(max(0,r-2),r)
               if (k*q+r)%2==parity), default=-1)
        target=k*k-2*k-2 if k%2==0 else k*k-k-1
        assert f==target,(k,f,target)
        nparity+=1
    print('PASS',nrect,'bounded rectangles;',npoints,'triple-clique points;',nparity,'parity-gap maxima')
if __name__=='__main__':run()
