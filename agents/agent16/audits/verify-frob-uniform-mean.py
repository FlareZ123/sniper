#!/usr/bin/env python3
"""Independent exact finite audit of the all-modulus Frobenius mean theorem."""
from math import sqrt

def factors(n):
    out=[]; q=2
    while q*q<=n:
        if n%q==0:
            a=0
            while n%q==0:
                n//=q; a+=1
            out.append((q,a))
        q=3 if q==2 else q+2
    if n>1: out.append((n,1))
    return out

def local_max(q,a):
    if q==2: return 1 if a==0 else 2 if a==1 else 2**((a+1)//2)
    return q**(a//2) if a%2==0 else 2*q**((a-1)//2)

def scan(p):
    vals=[]; pairs=set()
    for r in range(p):
        target=(r*r-r-1)%p
        for i in range(p):
            j=(target-i*r)%p
            if j<=i:
                vals.append(i); pairs.add((i,j)); break
        else: raise AssertionError(("no terminal hit",p,r))
    return vals,pairs

def main():
    for t in range(101):
        ds=[(i+1)**2+4*(j+1) for i in range(t+1) for j in range(i+1)]
        assert len(ds)==len(set(ds)),t
    for p in range(3,501):
        vals,pairs=scan(p)
        assert sum(vals)<=p*(5+2*sqrt(84*p))+1e-8
        M=1
        for q,a in factors(p): M*=local_max(q,a)
        observed=max(sum((u*u+d*u-z)%p==0 for u in range(p))
                     for d in (0,1) for z in range(p))
        assert observed==M,(p,observed,M)
        assert len(pairs)*M>=p
        assert 16*len(pairs)**2>=6*p
        for t in range(4,p):
            tail=sum(v>t for v in vals)
            assert tail*t*t<=84*p*p,(p,t,tail)
    print("PASS: discriminant injection t<=100; exact scan, tail, CRT root and branch checks p=3..500")

if __name__=="__main__": main()
