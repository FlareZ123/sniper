#!/usr/bin/env python3
"""Independent exact folds, right-boundary correction and tropical diagnostics."""
from fractions import Fraction as Q
from functools import lru_cache
from math import log

F = [0, 1]
for _ in range(40):
    F.append(F[-1] + F[-2])
R = [f-1 for f in F]

def weights(items):
    return tuple(sorted((i, Q(w)) for i, w in items if i >= 3 and w != 1))

@lru_cache(None)
def per(n, w=()):
    W = dict(w)
    def get(i): return W.get(i, Q(1))
    if n == 0: return Q(1)
    if n == 1: return get(3)
    if n == 2: return get(4)**2
    if n == 3: return get(3)*get(5)**2
    j = max(i for i, f in enumerate(F) if f <= 2*n)
    assert j >= 6 and j+1 < len(F)
    f,g,h,i,e = F[j],F[j-1],F[j-2],F[j-3],F[j-4]
    W[j-3] = get(j-3)+get(j-1)**2/get(j)
    if n >= g:
        t = f-n-1
        return get(j)**(n-t)*per(t, weights(W.items()))
    a = n-h
    W[j-4] = get(j-4)+get(j-2)**2/get(j-1)
    return get(j-1)**(g-2*a-1)*get(j)**(2*a-i+1)*per(a,weights(W.items()))

# States for exact rational tests; deliberately limited in depth.
states = [(Q(1),Q(1),Q(1))]
for _ in range(12):
    A,B,C = states[-1]
    states.append((C,1+B*B/A,1+C*C/B))

def Z(l,m,v):
    A,B,C = states[m]
    X = states[m-1][1]
    return per(v, weights([(l+2,X),(l+1,A),(l,B)]))/(X**(F[l-1]+1)*per(R[l],weights([(l+1,A),(l,B),(l-1,C)])))

# Maximize the exponent of X under the terminal weights X, 1, X^2.
def tropical(l,u):
    v = F[l+1]-u
    @lru_cache(None)
    def go(mask):
        x = mask.bit_count()+1
        if x > v: return 0
        best = -10**9
        for y in range(1,v+1):
            if mask & (1<<(y-1)) or x+y not in F: continue
            gain = 2*(x+y==F[l]) + (x+y==F[l+2])
            best = max(best, gain+go(mask|(1<<(y-1))))
        return best
    D=go(0)
    assert D>=0 and D<=2*R[l]+1
    return D

def terminal(j,u):
    l=j-3;p=0
    while l>=5 and 2*u<=F[l-1]:
        l-=2;p+=1
    assert p>=1
    assert F[l-1]<=2*u<=F[l+1]
    return l,p

def main():
    initial=folds=0
    for j in range(8,15):
        s=R[j-1]
        for u in range(1,(F[j+1]-1)//2-s+1):
            n=s+u
            l=j-3
            # Correct initial offset is u-1, not u.
            assert per(n)/per(s)==Z(l,1,F[l+1]-u),(j,u)
            initial+=1
            if l>=5 and 2*u<=F[l-1]:
                assert Z(l,1,F[l+1]-u)==Z(l-2,2,F[l-1]-u)
                folds+=1
    for l in range(5,11):
        for m in range(1,5):
            A,B,C=states[m];X=states[m-1][1]
            for u in range(1,F[l-1]//2+1):
                assert Z(l,m,F[l+1]-u)==(A/X)**(2*u)*Z(l-2,m+1,F[l-1]-u),(l,m,u)
                folds+=1
    # The earlier second-best theorem needs the fourth fold for u=1.
    assert F[6]>=2 and (states[4][0]/states[3][1])**2 < Q(1,10)
    assert states[3][0]/states[2][1]==Q(3,5)
    assert tropical(3,1)==0 and tropical(4,1)==1
    # Compare exact log losses against the new asymptotic. These float ratios
    # are illustrative diagnostics, not the proof or a finite-size bound.
    b=log(states[12][1].numerator)-log(states[12][1].denominator)
    kappa=b/2**12
    print('PASS',initial,'exact initial-offset identities;',folds,'corrected lower-fold identities')
    print('kappa diagnostic',kappa)
    for u in range(1,5):
        for j in (20,21,24,25):
            l,p=terminal(j,u)
            D=tropical(l,u)
            C=R[l+2]+2*u-D
            a,b=per(R[j-1]),per(R[j-1]+u)
            loss=(log(a.numerator)-log(a.denominator))-(log(b.numerator)-log(b.denominator))
            pred=kappa*2**p*C
            print(f'u={u} j={j} L={l} p={p} C={C} loss/pred={loss/pred:.8f}')
    print('PASS tropical endpoint diagnostics (illustrative)')

if __name__=='__main__': main()
