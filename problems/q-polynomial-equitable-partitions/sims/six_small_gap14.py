#!/usr/bin/env python3
"""Exact small-gap two-Z coatom compatibility after exclusion of double-private 3."""
from itertools import product
from six_private_coatom14 import PAIRS, vp
from first_digit_compat14 import options, cube_witness
from large_gap_purity14 import pure_possible

def run():
    totals={}
    for r,X,q in [(5,7,7),(5,11,11),(7,5,5)]:
        M=32//r; delta=3*r*X; m=3*r
        print("PROFILE",r,X,q)
        for T in range(-2*M,2*M+1):
            if T in (0,X) or (T-X)%3 or T%q==0:
                continue
            a=options(3,r,X,T); b=options(r,3,X,T)
            vals=(0,X,T)
            tv={sum(vals[i] for i in z) for z in PAIRS}
            S=1+max(vp(v-w,r) for v in tv for w in tv if v!=w)
            # If C does not occur on L_r, all lower pairs are fixed.
            for pair,c in [((0,1),1),((1,1),2)]:
                if c*3*X<=32 and (pair!=(1,1) or delta<=32*r):
                    b.setdefault(c*3*X,[]).append(((pair,)*S,(c*3*X,)+(0,)*(S-1)))
            valid=[]
            for da,db,dq in product(sorted(a),sorted(b),[m]+([2*m] if 2*m<=32 else [])):
                if cube_witness((da,db,dq)) is None:continue
                for sa,aa in a[da]:
                    if not pure_possible(3,delta,3*r*T,sa,aa):continue
                    for sb,bb in b[db]:
                        valid.append((da,db,dq,sa,sb,pure_possible(r,delta,3*r*T,sb,bb)))
            if valid:
                totals[(r,X,T)]=(len(valid),not any(x[-1] for x in valid))
                print("T",T,"combinations",len(valid),"r double-private",not any(x[-1] for x in valid))
                for x in valid:print(" ",x)
    expected={(5,7,-5):(4,True),(5,7,-2):(14,True),(5,7,1):(8,True),(5,7,4):(2,True),
              (7,5,-4):(2,False),(7,5,-1):(5,False),(7,5,2):(3,False)}
    assert totals==expected,(totals,expected)
    print("PASS",totals)
if __name__=="__main__":run()
