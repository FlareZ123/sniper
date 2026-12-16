from fractions import Fraction as F
from itertools import product
from math import log1p

# A51's integer last-zero recurrence, then independently the weighted bit walk.
def history_counts(nmax):
    prevprev, prev = None, [0,1]
    result = [0, 1]
    for n in range(2,nmax+1):
        cur = [0]*(n+1)
        running = 0
        for q in range(1,n+1):
            cur[q] = (n-1)*(prev[q] if q < len(prev) else 0)
            if prevprev is not None:
                running += prevprev[q-1] if q-1 < len(prevprev) else 0
                cur[q] += (n-2)*running
        result.append(sum(cur))
        prevprev, prev = prev,cur
    return result

def walk_check(nmax=65):
    history=history_counts(nmax)
    prev={(0,0): F(1)}
    fact=1
    for t in range(1,nmax):
        nex={}
        for (h,b),v in prev.items():
            for u,d in product(range(2),repeat=2):
                k=h+u-d
                if k<0 or (d and (b or t==1)): continue
                key=(k,d)
                nex[key]=nex.get(key,F(0))+v*F(1,t)**d
        prev=nex; fact*=t
        assert sum(prev.get((0,b),F(0)) for b in range(2))*fact==history[t+1]
    print('Exact weighted walk / history recurrence:',nmax-1,'orders PASS')

def gauge_check(N=8):
    r=[F(1,t+2) for t in range(N+1)]
    checked=0
    for bits in product(range(4),repeat=N):
        h=0; raw=F(1); tilted=F(1)
        for t,bit in enumerate(bits):
            u,d=divmod(bit,2)
            h+=u-d
            if h<0:break
            raw*=r[t]**(2*d)
            tilted*=r[t]**(u+d)*(r[t+1]/r[t])**h
        else:
            if h==0:
                assert raw==tilted
                checked+=1
    print('Exact rational gauge:',checked,'excursions PASS')

def spectral_check():
    from scipy.linalg import eigh_tridiagonal
    from scipy.special import ai_zeros
    import numpy as np
    airy=-ai_zeros(1)[0][0]
    print('Airy constant',airy,'coefficient',6*2**(-2/3)*airy)
    for t in [10**k for k in range(2,13,2)]:
        r=t**-.5; alpha=r/(1+r)**2; a=log1p(1/t)/2
        ell=(alpha/a)**(1/3); e=a*ell; H=int(12*ell)
        h=np.arange(H+1)
        off=alpha*np.exp(-a*(h[:-1]+.5))
        # Compute I-T directly to avoid subtracting the eigenvalue from one.
        diag=-np.expm1(-a*h)+2*alpha*np.exp(-a*h)
        loss=eigh_tridiagonal(diag,-off,select='i',select_range=(0,0),eigvals_only=True)[0]
        print(t,'height',H,'scaled energy',round(loss/e,9))

if __name__=='__main__':
    walk_check(); gauge_check(); spectral_check()
