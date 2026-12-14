#!/usr/bin/env python3
"""Exact one-Z singly-private-3 coatom reduction, after safe-primary lifting."""
from itertools import product
from six_private_coatom14 import prime
from first_digit_compat14 import options, cube_witness
from large_gap_purity14 import pure_possible

def run():
    out={}
    for T in range(-64,65):
        if T in (0,35) or (T-35)%3 or T%5==0 or T%7==0:continue
        ks=[k for k in range(11,100) if prime(k) and (35-T)%k==0]
        if not ks:continue
        a=options(3,1,35,T);valid=[]
        for da,dq in product(sorted(a),[15,30]):
            if cube_witness((da,21,dq)) is None:continue
            for sa,aa in a[da]:
                if pure_possible(3,105,3*T,sa,aa):
                    valid.append((da,dq,sa,aa))
        if valid:
            out[T]=(ks,len(valid))
            print(T,ks,len(valid),valid)
    expected={-34:([23],1),-31:([11],1),-22:([19],1),-16:([17],1),-4:([13],4),2:([11],4)}
    assert out==expected,(out,expected)
    print("PASS",out)
if __name__=="__main__":run()
