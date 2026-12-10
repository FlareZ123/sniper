#!/usr/bin/env python3
"""Exact formula audit, not a prime cutoff proof. Stdlib only."""
from math import comb
from itertools import permutations

def C(n,r): return comb(n,r) if 0<=r<=n else 0

def coeffs(q,u,L,step):
    """Three inverse geometric factors, coefficients of 1, zeta^step, zeta^(step*u)."""
    arr=[0]*q; out=[]
    for n in range(L+1):
        for j in range(n+1):arr[(step*(n-j+u*j))%q]+=1
        out.append(arr.copy())
    return out

def conv(raw,n,q,p):
    return sum((-1)**j*C(p,j)*raw[n-j*q] for j in range(n//q+1))

def audit(p,q):
    maxk=p*q-3
    U=(0,1,(q+1)//2)
    Os={u:coeffs(q,u,maxk-1,1) for u in U}
    Es={u:coeffs(q,u,maxk//2-1,2) for u in U}
    counts=[0,0,0,0,0]
    for T in range(q):
        O={}; E={}; H={};Or={};Er={};Hr={}
        for u in U:
            Or[u]=[q*a[(T-u)%q]-C(n+2,2) for n,a in enumerate(Os[u])]
            Hr[u]=[q*(a[(T-u)%q]-a[(T-u-1)%q]) for a in Es[u]]
            Er[u]=[q*(a[(T-2*u)%q]-(Es[u][n-1][(T-2*u-1)%q] if n else 0))-(n+1) for n,a in enumerate(Es[u])]
            O[u]=[conv(Or[u],n,q,2*p) for n in range(maxk)]
            E[u]=[conv(Er[u],n,q,p) for n in range(maxk//2)]
            H[u]=[conv(Hr[u],n,q,p) for n in range(maxk//2)]
        h=(q-1)//2;v=U[-1]
        for k in range(4,maxk+1,2):
            K=k-1;l=k//2-1;s,d=divmod(K,q);t=l//q;b=d+1
            assert t==s//2
            cs,cp=C(2*p-2,s),C(2*p-2,s-1)
            if T==0 and b==q: endpoint=0
            elif T<=b: endpoint=q*(-1)**s*cs*(b-2*T)
            else: endpoint=q*(-1)**(s-1)*cp*(q+b-2*T)
            assert O[0][K]-O[1][K]==endpoint,(p,q,k,T,endpoint)
            counts[0]+=1
            D=Os[v][d][(T-v)%q]
            A=max(0,b-T)-D
            contrast=q*(-1)**s*((cs+cp)*A-cp*(h-T))
            assert O[0][K]-O[v][K]==contrast,(p,q,k,T,contrast,O[0][K]-O[v][K])
            counts[1]+=1
            assert E[0][l]-E[v][l]==H[0][l]
            assert E[1][l]-E[v][l]==-H[1][l]
            assert Er[0][l]-Er[v][l]==Hr[0][l]
            assert Er[1][l]-Er[v][l]==-Hr[1][l]
            counts[2]+=1
            assert abs(H[v][l])<=2*q*C(p-1,t)
            counts[3]+=1
            if k%(2*q)==q-1 and T==h:
                j=k//(2*q);A=(T*pow(2,-1,q))%q;B=((T-1)*pow(2,-1,q))%q
                z=max(0,h-A)-max(0,h-B)
                assert H[0][l]==q*z*(-1)**j*(C(p-2,j)-C(p-2,j-1))
                assert Hr[0][l]==q*z*(2*j+1)
                assert 4*abs(z)>=q-1
                counts[4]+=1
    return counts

if __name__=='__main__':
    totals=[0]*5
    for p,q in permutations([3,5,7,11,13],2):
        if q<5:continue
        row=audit(p,q)
        totals=[x+y for x,y in zip(totals,row)]
        print(p,q,row,flush=True)
    print('PASS',totals)
