#!/usr/bin/env python3
"""Exact degree-preserving signed-residue certificate for (a,3,1^b)/(1).

r=a-1>=2 is the top chain length; s=b+1>=1 is the left chain length.
R=max(r,s), S=min(r,s). K=max(R,3)-1 is the sharp height cap.
The manuscript proves the budgets for R>=32; every other ordered pair is
checked here without a numerical optimizer or rational approximation.
"""
from math import comb, factorial, prod
from NearHookResidues3 import parameters, chain, evaluate


def polynomial_part(r,s):
    R,S=max(r,s),min(r,s)
    D,M,AA=parameters(R,S)
    n=r+s; p=n+2; K=max(R,3)-1
    B=comb(n,s)
    Z=p*(n+1)*B//2
    G=comb(n+2,r)
    d=p*D-Z+G
    e=p*(D+M)-Z+(s-1)*G
    c=p*(M+sum(AA))-s*G
    residues=[p*(1-k)*a for k,a in enumerate(AA)]
    return K,d,e,c,residues


def triple_rows(r,s):
    K,d,e,c,AA=polynomial_part(r,s)
    rows=[]
    for k,A in enumerate(AA):
        if not A: continue
        assert (k==0 and A>0) or (k>=2 and A<0)
        z=K if not k else k
        q,x=divmod(abs(A),z**3)
        a,x=divmod(x,z*z); b,h=divmod(x,z)
        # Offsets from k: positive if k=0, negative if k>=2.
        for m,shifts in ((q,(z,z,z)),(int(bool(a)),(z,z,a)),
                         (int(bool(b)),(z,1,b)),(int(bool(h)),(1,1,h))):
            if m:
                i,j,l=shifts if not k else tuple(k-j for j in shifts)
                rows.append((k,i,j,l,m))
    got=[0]*len(AA)
    for k,i,j,l,m in rows:
        assert 0<=min(i,j,l)<=max(i,j,l)<=K and m>0
        got[k]+=m*(i-k)*(j-k)*(l-k)
        d-=m
        e-=m*(i+j+l-k)
        c-=m*(i*j+i*l+j*l-k*(i+j+l)+k*k)
    assert got==AA
    return K,d,e,c,rows


def quadratic_rows(K,U,E,C):
    assert min(U,E,C)>=0, (K,U,E,C)
    # Spend the constant term first; then use words with one zero shift.
    q,x=divmod(C,K*K); a,b=divmod(x,K)
    rr=[]
    for m,i,j in [(q,K,K),(int(bool(a)),K,a),(int(bool(b)),1,b)]:
        if m: rr.append((m,(i,j)))
    m=sum(m for m,_ in rr); ee=sum(m*sum(w) for m,w in rr)
    assert 0<=E-ee<=K*(U-m),(K,U,E,C,m,ee)
    if U-m:
        d,e=divmod(E-ee,U-m)
        if U-m-e: rr.append((U-m-e,(0,d)))
        if e: rr.append((e,(0,d+1)))
    assert sum(m for m,_ in rr)==U
    assert sum(m*sum(w) for m,w in rr)==E
    assert sum(m*prod(w) for m,w in rr)==C
    assert all(m>0 and len(w)==2 and 0<=min(w)<=max(w)<=K for m,w in rr)
    return rr


def certificate(r,s):
    R,S=max(r,s),min(r,s)
    K,U,E,C,rows=triple_rows(r,s)
    long=tuple(range(R)); short=tuple(range(S))
    cert=[(m,long+short[:k]+short[k+1:]+(i,j,l)) for k,i,j,l,m in rows]
    cert += [(m,long+short+w) for m,w in quadratic_rows(K,U,E,C)]
    assert all(m>0 and len(w)==r+s+2 and 0<=min(w)<=max(w)<=K for m,w in cert)
    return cert


def literal(t,r,s):
    """Independent count by the actual labels x<=y of the two interior cells."""
    fr=chain(t,r); fs=chain(t,s)
    f=[chain(t-x,r) for x in range(t+1)]
    g=[chain(t-x,s) for x in range(t+1)]
    h=[chain(t-y,r-1) for y in range(t+1)]
    return factorial(r+s+2)*sum(
        (fr-f[x]-x*h[y])*(fs-g[x])
        for x in range(1,t+1) for y in range(x,t+1))


def collapsed(t,r,s):
    fr=chain(t,r);fs=chain(t,s)
    return factorial(r+s+2)*sum(
        ((u+1)*fr-(t+1)*chain(u,r))*(fs-chain(u,s))
        for u in range(t))


def main():
    shapes=evals=direct=0
    for r in range(2,32):
        for s in range(1,32):
            cert=certificate(r,s)
            n=r+s+2
            for t in range(n+1):
                assert evaluate(cert,t)==literal(t,r,s),(r,s,t)
                evals+=1
            shapes+=1
            if r<=7 and s<=7:
                for t in range(n+1):
                    assert collapsed(t,r,s)==literal(t,r,s)
                    direct+=1
    print(f'{shapes} finite boundary pairs; {evals} exact literal evaluations; '
          f'{shapes} whole-polynomial comparisons; {direct} extra collapsed-count comparisons')
    stresses=0
    for R in (32,40,64,100,200,500,1000):
        for S in sorted({1,2,3,5,R//2,R-1,R}):
            for r,s in {(R,S),(S,R)}:
                if r<2: continue
                K,U,E,C,rows=triple_rows(r,s)
                quadratic_rows(K,U,E,C)
                stresses+=1
    print(f'{stresses} large exact budget checks, in both orientations where defined')
    # Explicit nontrivial orientations beyond the finite boundary.
    for r,s in ((40,2),(2,40),(40,3),(3,40),(40,40),(70,7),(7,70)):
        cert=certificate(r,s)
        for t in (0,1,2,3,6,9):
            assert evaluate(cert,t)==literal(t,r,s)
    print('42 further exact literal evaluations; all degree/cap/residue checks PASS')

if __name__=='__main__':
    main()
