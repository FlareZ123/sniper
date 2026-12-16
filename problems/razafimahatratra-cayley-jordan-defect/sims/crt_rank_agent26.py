#!/usr/bin/env python3
"""Deterministic exact upper rank certificates via splitting primes and CRT.

For entries in Z[C_p], bound l1 of any k-minor by k! valency**(k*power).
Reduction mod Phi_p subtracts the coefficient of z^(p-1), preserving this
bound on each coefficient. If rank <= r at every primitive root modulo each
splitting prime, every (r+1)-minor reduces to zero modulo those primes.
Once their product exceeds the bound, all minors vanish over Q(zeta_p).
Trivial frequency uses the same argument over Z with a single evaluation.
No probabilistic assertion about modular rank is made.
"""
from math import factorial
from fourier_rank_agent26 import make_blocks,mod_rank,moduli
import numpy as np
import sys

def certify(q, targets):
    p,C=make_blocks(q)
    val=int(C[0].sum())
    U=C.sum(axis=2)
    # (sector, power, proposed rank)
    bounds={t:factorial(t[2]+1)*val**((t[2]+1)*t[1]) for t in targets}
    maxbound=max(bounds.values())
    lower={t:0 for t in targets}
    prod=1;nprimes=0
    for P,z in moduli(p,count=10000):
        assert P*P*(q+3)<2**63
        prod*=P;nprimes+=1
        for k in range(p):
            mode=0 if k==0 else 1
            relevant=[t for t in targets if t[0]==mode]
            if not relevant:continue
            if mode==0:M=U%P
            else:
                phase=np.array([pow(z,k*i,P) for i in range(p)],dtype=np.int64)
                M=(C[:-1,:-1,:]@phase)%P
            for t in relevant:
                _,power,r=t
                B=M if power==1 else M@M%P
                observed=mod_rank(B,P)
                assert observed<=r,(q,t,P,k,observed)
                lower[t]=max(lower[t],observed)
        if prod>maxbound:break
    assert prod>maxbound
    assert all(lower[t]==t[2] for t in targets)
    print(f'q={q}: exact ranks {targets}; primes={nprimes}, product bits={prod.bit_length()}, bound bits={maxbound.bit_length()}',flush=True)
    return lower

if __name__=='__main__':
    cases={3:[(0,1,2),(0,2,1),(1,1,1),(1,2,0)],23:[(1,1,20),(1,2,19)]}
    for q in map(int,sys.argv[1:] or cases):certify(q,cases[q])
