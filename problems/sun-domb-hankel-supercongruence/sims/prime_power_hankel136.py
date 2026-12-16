#!/usr/bin/env python3
"""Independent exact diagnostics for the prime-power CT Hankel theorem."""
from math import comb, prod
from random import Random

def moments(poly, count, p):
    """Integer Laurent convolution reduced modulo p²; arbitrary dimension."""
    q = p*p
    dim = len(next(iter(poly)))
    zero = (0,)*dim
    v = {zero:1}
    ans = [1]
    for _ in range(1,count):
        w = {}
        for a, va in v.items():
            for b, vb in poly.items():
                c = tuple(x+y for x,y in zip(a,b))
                w[c] = (w.get(c,0)+va*vb)%q
        v = {a:va for a,va in w.items() if va}
        ans.append(v.get(zero,0))
    return ans

def det_mod_p2(seq, n, p):
    """Unit-pivot Schur complements; a residual block is p-divisible."""
    q = p*p
    A = [[seq[i+j]%q for j in range(n)] for i in range(n)]
    ans = 1
    for k in range(n):
        pos = next(((i,j) for i in range(k,n) for j in range(k,n)
                    if A[i][j]%p), None)
        if pos is None:
            return 0 if n-k>=2 else ans*A[k][k]%q
        i,j = pos
        if i!=k:
            A[k],A[i]=A[i],A[k]; ans=-ans
        if j!=k:
            for row in A:
                row[k],row[j]=row[j],row[k]
            ans=-ans
        v=A[k][k]
        ans=ans*v%q
        inv=pow(v,-1,q)
        for i in range(k+1,n):
            w=A[i][k]*inv%q
            for j in range(k+1,n):
                A[i][j]=(A[i][j]-w*A[k][j])%q
    return ans

def digits(n,p):
    d=[]
    while n:
        d.append(n%p);n//=p
    return d or [0]

def adjacent_formula(seq,n,p):
    d=digits(n,p)
    ans=prod(seq[x] for x in d)
    for i in range(1,len(d)):
        delta=seq[d[i]*p+d[i-1]]-seq[d[i]]*seq[d[i-1]]
        ans += delta*prod(seq[d[j]] for j in range(len(d))
                          if j not in (i,i-1))
    return ans%(p*p)

def check(seq,p,k):
    N=p**k
    assert len(seq)>=2*N-1
    assert seq[1]%(p*p)==0
    q=p*p
    for n,g in enumerate(seq):
        assert g%q==adjacent_formula(seq,n,p),(p,k,n,g)
    d=det_mod_p2(seq,p,p)
    D=det_mod_p2(seq,N,p)
    assert D==pow(d,(N-1)//(p-1),q),(p,k,d,D)
    return int(d%p==0)

def domb_centered(n,p):
    """Exact Rogers-centered formula; no division modulo a nonunit."""
    return sum(comb(2*k,k)**2*comb(3*k,k)*comb(k,n-2*k)*4**(n-2*k)
               for k in range((n+2)//3,n//2+1))%(p*p)

def main():
    rng=Random(136)
    cases=nonunit=digits_checked=0
    for _ in range(10):
        poly={(x,y):rng.randint(-5,5) for x in [-1,0,1] for y in [-1,0,1]
              if (x,y)!=(0,0)}
        for p,k in [(2,4),(3,3),(5,2),(7,2)]:
            seq=moments(poly,2*p**k,p)
            nonunit+=check(seq,p,k)
            cases+=1;digits_checked+=len(seq)
    print("Random integer Laurent polynomials:",cases,"cases,",
          nonunit,"nonunit cases,",digits_checked,"digit checks PASS")
    for p,k in [(2,4),(3,3),(5,2),(7,2),(13,2),(19,2),(7,3)]:
        N=p**k
        seq=[domb_centered(n,p) for n in range(2*N)]
        check(seq,p,k)
        print("Domb p,k =",p,k,"H_p =",det_mod_p2(seq,p,p),
              "H_(p^k) =",det_mod_p2(seq,N,p),"PASS")

if __name__=="__main__":
    main()
