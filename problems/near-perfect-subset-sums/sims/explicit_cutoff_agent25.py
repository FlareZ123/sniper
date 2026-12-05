"""Exact certificate for the explicit cutoff's central and adjacent slices.
Run from anywhere with Python 3 and a C++17 compiler (g++).
Analytic bound and uniformization/mixed-moment implications are in the manuscript.
"""
from collections import Counter
from fractions import Fraction as F
from math import comb
from pathlib import Path
import subprocess
import tempfile
from central_augmentation_agent25 import prime_test, carries, central_test, primes_up_to


def check_constants():
    assert F(283,284)**2 > F(109,110)
    assert 1-F(567,568)**2 > F(1,300)
    assert F(1,568)-F(3,400000) > F(1,600)
    assert 5-F(1535,24)+F(121,4) < -28
    assert 62*1650 < 2**28


def block_sweep():
    with tempfile.TemporaryDirectory() as d:
        exe = Path(d)/'sieve'
        src = Path(__file__).with_name('central_explicit_sieve_agent25.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        def sweep(n):
            proc = subprocess.run([str(exe),str(n)],check=True,text=True,capture_output=True)
            print(proc.stderr.strip())
            return [tuple(map(int,s.split())) for s in proc.stdout.splitlines()]
        short = sweep(150)
        direct=[]
        for L in range(1,151):
            for j in range(L+1):
                r=2**L+2**j-1
                if prime_test(2*r,r,3) and (r%3==2 or not carries(2*r,r,3)):
                    direct.append((L,j))
        assert short==direct
        result=sweep(3070)
        assert len(result)==56 and max(L for L,j in result)==53
        assert all(prime_test(2*r,r,3) and (r%3==2 or not carries(2*r,r,3))
                   for L,j in result for r in [2**L+2**j-1])
        return result


def main():
    check_constants()
    primes=primes_up_to(10000)
    result=block_sweep()
    cen=[]; failed=Counter()
    for L,j in result:
        r=2**L+2**j-1
        p=central_test(r,primes)
        if p: failed[p]+=1
        else: cen.append(r)
    assert sorted(cen)==[2,3,4,5,8,9,11,23,32,39]
    assert failed=={5:28,7:16,11:1,13:1}
    print('central radii:',sorted(cen),'additional exclusions:',dict(failed))
    adj=[]; failed=Counter()
    for k in range(1,3072):
        r=2**k-1;m=2*r+1
        p=next((p for p in primes if not prime_test(m,r,p)),0)
        if p: failed[p]+=1
        else: adj.append(k)
    assert adj==[1,2,3,5]
    assert failed=={3:3061,5:3,7:3}
    print('adjacent exponents:',adj,'exclusions:',dict(failed))
    for m,r,q,p in [(7,3,7,5),(15,7,5,13),(63,31,3,43)]:
        N=comb(m,r);M=m//q;j=m-p;K=M+j-1
        assert N%p==N%q==0 and N%(p*p)!=0 and p>r and q!=p
        assert m%q==0 and r%q!=0 and 1<=j<r and M<p and K<p-1
        u=comb(M-1,r//q)%q
        assert u!=0
        mu=[sum((-1)**l*comb(M,l)*pow(r-l*q,k-1,p) for l in range(r//q+1))%p
            for k in range(1,M+1)]
        lam=[sum((-1)**l*comb(j,l)*pow(r-l,k-1,p) for l in range(j+1))%p
             for k in range(j+1,K+1)]
        assert all(mu) and all(lam)
        print('mixed exclusion',m,r,q,p,M,j,K,'uniformization residue',u)
    print('PASS: absolute central list and complete adjacent-half exclusions')

if __name__=='__main__':main()
