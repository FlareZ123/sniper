#!/usr/bin/env python3
"""Exact finite boundary of A67 semiprime short-band orbit-Fourier obstruction."""
from collections import defaultdict

def prime(n):
    return n >= 2 and all(n%d for d in range(2, 1+int(n**0.5)))

def residues(p,q,k,X):
    W=defaultdict(lambda:[0]*p)
    for i in range(1,k):
        if i%p==0 or i%q==0:
            continue
        for j in range(1,k-i+1):
            if j%p==0 or j%q==0 or (i+j)%q==0:
                continue
            D=i*pow(j,-1,p)%p
            d=i*pow(j,-1,q)%q
            iv=pow(j,-1,p)
            for h in range((k-i-j+1)%p):
                W[D,d][iv*(X-h)%p]+=1
    for D in range(1,p):
        base=None
        for d in range(1,q-1):
            V=W[D,d]
            row=tuple((c-V[-1])%q for c in V[:-1])
            if base is None:
                base=row
            elif base!=row:
                return False
    return True

def finite_boundary():
    pq=[(5,q) for q in range(7,21) if prime(q)]
    pq += [(p,q) for p in (7,11) for q in range(p+1,2*p) if prime(q)]
    tested=0
    survivors=[]
    for p,q in pq:
        for k in range(q,q+p):
            for X in range(p):
                tested+=1
                if residues(p,q,k,X):
                    survivors.append((p,q,k,X))
    return pq,tested,survivors

if __name__=='__main__':
    pairs,tested,survivors=finite_boundary()
    print('Prime pairs:',pairs)
    print('Profiles checked:',tested)
    print('Survivors:',survivors)
    assert not survivors
