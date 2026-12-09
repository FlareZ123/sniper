"""Exact bounded exclusion of eligible three-prime Carmichael b^4+1.
No primality oracle for N or the cofactor. For every possible least prime,
Korselt gives the bound B^4<4*p^6 and p-1|B^4, then CRT enumerates all
fourth roots of -1 mod p. A failed universal congruence a^N=a mod N
excludes a Carmichael number rigorously. Any survivors are printed, not
assumed composite/prime or silently discarded.
"""
from math import gcd,isqrt
import argparse,time

def prime_sieve(limit):
    # index j represents odd integer 2*j+1
    n=(limit+1)//2
    bits=bytearray(b'\x01')*n; bits[0]=0
    for p in range(3,isqrt(limit)+1,2):
        if bits[p//2]:
            start=p*p//2
            bits[start::p]=b'\x00'*(((n-1-start)//p)+1)
    return bits

def fourth_root(x):return isqrt(isqrt(x))

def power_divisor(n,primes):
    r=1
    for q in primes:
        if q*q>n:break
        if n%q==0:
            e=0
            while n%q==0:n//=q;e+=1
            r*=q**((e+3)//4)
    if n>1:r*=n
    return r

def roots_minus_one(p):
    a=2
    while pow(a,(p-1)//2,p)!=p-1:a+=1
    z=pow(a,(p-1)//8,p)
    z2=z*z%p
    assert pow(z,4,p)==p-1
    return (z,z*z2%p,p-z,p-(z*z2%p))

def exclude(limit,low=17):
    sieve=prime_sieve(limit)
    small=[2]+[2*i+1 for i in range(1,(isqrt(limit)+1)//2) if sieve[i]]
    prime_count=cases=squarefree_cases=failed=0; survivors=[];witness_counts={}
    for p in range(max(low,17)+(1-max(low,17)%2),limit+1,2):
        if not sieve[p//2]:continue
        h=((p-1)&-(p-1)).bit_length()-1
        if h<4 or h%4:continue
        prime_count+=1
        R=power_divisor(p-1,small)
        assert pow(R,4,p-1)==0 and R%2==0
        Bmax=fourth_root(4*p**6)
        Kmax=Bmax//R
        # All eligible B=R*k have exact v2(B)=h/4, so k odd.
        ri=pow(R,-1,p)
        for z in roots_minus_one(p):
            k=z*ri%p
            if k%2==0:k+=p
            for k in range(k,Kmax+1,2*p):
                B=R*k;M=B**4+1
                assert M%p==0 and (B**4)%(p-1)==0 and B<=Bmax
                if M<p**3:continue
                cases+=1
                if M%(p*p)==0:continue
                squarefree_cases+=1
                # Carmichael criterion implies universal congruence including nonunits.
                for a in (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
                    if pow(a,M,M)!=a%M:
                        failed+=1;witness_counts[a]=witness_counts.get(a,0)+1
                        break
                else:survivors.append((p,B,M))
    return dict(low=low,limit=limit,eligible_least_primes=prime_count,quartic_candidates=cases,not_divisible_p_squared=squarefree_cases,failed_universal_congruence=failed,witness_counts=witness_counts,survivors=survivors)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--limit',type=int,default=10_000_000);p.add_argument('--low',type=int,default=17);args=p.parse_args()
    t=time.monotonic();print(exclude(args.limit,args.low),flush=True);print('elapsed seconds:',round(time.monotonic()-t,3))
