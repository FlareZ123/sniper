"""Finite energy/spectrum regressions and non-proof partition diagnostics.
Requires Python 3; NumPy is optional (only --numeric needs it).
"""
from itertools import product, combinations
from fractions import Fraction as F
from math import comb, pi, sqrt, cos, cosh, sin, exp
import argparse

def energy(r):
    n=len(r); total=sum(r); pref=0; q=0
    for x in r:
        q+=(2*pref-total)**2
        pref+=x
    return q # 4 sum (S_t-S_n/2)^2

def check_exact():
    count=0
    for n in range(1,11):
        perms={}
        for r in product((-1,1),repeat=n):
            p=tuple(i for sign in (1,-1) for i in range(1,n+1) if r[i-1]==sign)
            X=sum(r[i]==r[k] and r[j]!=r[i] for i,j,k in combinations(range(n),3))
            literal=sum((p[i]<p[k]<p[j]) or (p[j]<p[i]<p[k]) for i,j,k in combinations(range(n),3))
            assert X==literal
            assert 24*X==n**3+2*n-3*energy(r)
            assert 4*X==comb(n,3)+sum((2*(j-i)-n)*r[i]*r[j] for i,j in combinations(range(n),2))
            assert energy(r)==energy(r[1:]+(-r[0],))
            perms[p]=perms.get(p,0)+1
            count+=1
        ident=tuple(range(1,n+1));assert len(perms)==2**n-n
        assert perms[ident]==n+1 and all(v==1 for p,v in perms.items() if p!=ident)
    for n in range(1,25):
        T=[[F(1,2) if i<=t else -F(1,2) for i in range(1,n+1)] for t in range(n)]
        # rows j<n: z_j-z_{j-1}; last row -z_0-z_{n-1}
        D=[[F((t==j)-(t==j-1)) if j<n else -F(t==0)-F(t==n-1) for t in range(n)] for j in range(1,n+1)]
        assert [[sum(D[i][t]*T[t][j] for t in range(n)) for j in range(n)] for i in range(n)]==[[F(i==j) for j in range(n)] for i in range(n)]
        assert all(sum(T[t][i]*T[t][j] for t in range(n))==F(n,4)-F(abs(i-j),2) for i in range(n) for j in range(n))
    print(f'{count} literal permutation/energy/cyclic checks, exact inverse/Gram checks n<=24 PASS')

def partition(n,s):
    """Finite sum over all fair sign walks, conditioned on final plus count.
    O(n^3) arithmetic, O(n^2) storage, no asymptotic approximation."""
    import numpy as np
    K=np.arange(n+1)[:,None];J=np.arange(n+1)[None,:]
    total=2*K-n
    z=np.zeros((n+1,n+1));z[:,0]=1.
    for t in range(n):
        valid=(J<=t)&(J<=K)&(J>=K-(n-t))
        z*=np.where(valid,np.exp(np.minimum(700,s*(4*J-2*t-total)**2/(8*n*n))),0.)
        zz=.5*z
        zz[:,1:]+=.5*z[:,:-1]
        z=zz
    return float(np.trace(z))

def numeric():
    import numpy as np
    for n in (2,3,7,24,80):
        i=np.arange(n);C=1/(4*n)-np.abs(i[:,None]-i[None,:])/(2*n*n)
        eig=1/(4*n*n*np.sin((2*i+1)*pi/(2*n))**2)
        assert np.allclose(np.sort(eig),np.linalg.eigvalsh(C),atol=1e-12,rtol=1e-10)
    print('Numerical spectrum diagnostic PASS')
    for n in (16,32,64,128,256,512):
        m0=partition(n,pi*pi)
        sub=partition(n,4.0)
        print(n, 'M(pi^2)/sqrt(n)=', m0/sqrt(n), 'M(4)=',sub,flush=True)
    print('targets:',4/sqrt(2*pi),1/cos(1.0))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--numeric',action='store_true');args=p.parse_args()
    check_exact()
    if args.numeric:numeric()
