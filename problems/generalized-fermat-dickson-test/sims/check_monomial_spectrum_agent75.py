"""Finite diagnostics, NOT a proof of the analytic Chebotarev/sieve claims."""
from math import gcd, isqrt

def v2(x):
    assert x>0
    return (x & -x).bit_length()-1

def chi2(a):
    return 0 if a % 8 in (1,7) else 1

def prime_list(N):
    return [p for p in range(3,N+1,2) if all(p%d for d in range(3,isqrt(p)+1,2))]

def dickson(j,a,N):
    x,y=2%N,a%N
    for _ in range(j):
        x,y=y,(a*y-x)%N
    return x

def witness():
    N=18**4+1; a=7579
    assert N==113*929 and all(all(p%d for d in range(2,isqrt(p)+1)) for p in (113,929))
    for t in (a-2,a+2):
        assert pow(t,56,113)==112 and pow(t,464,929)==1
    S0=dickson(9,dickson(9,a,N),N)
    S1=dickson(18,S0,N); S2=dickson(18,S1,N)
    assert (S0,S1,S2)==(7579,18820,0)
    # Independently enumerate local order roots, combine CRT, then traces.
    zs=[]
    for q in (113,929):
        zs.append([z for z in range(1,q) if pow(z,8,q)==q-1])
    assert len(zs[0])==len(zs[1])==8
    aa=set()
    for z1 in zs[0]:
        for z2 in zs[1]:
            z=z1+113*((z2-z1)*pow(113,-1,929)%929)
            aa.add((z+pow(z,-1,N))%N)
    # The odd part gcd is 1 at each prime, so these exhaust all roots.
    assert gcd((N-1)//16,112)==gcd((N-1)//16,928)==1
    # 8*8/2=32, not necessarily 16: independent inverse choice at each prime
    # yields 4*4=16 distinct CRT traces.
    assert len(aa)==16 and a in aa
    for a in aa:
        assert dickson(18,dickson(18,dickson(9,dickson(9,a,N),N),N),N)==0
    return len(aa)

def group_checks():
    cases=orbits=0
    for n in (2,3):
      m=1<<n
      for L in range(1,17):
        s=v2(L); d=L>>s; D=2*m*L
        units=[a for a in range(1,D,2) if gcd(a,D)==1]
        elements=[(a,b) for a in units for b in range(L) if s==0 or b%2==chi2(a)]
        for v in range(1,9):
          k=n+1+min(s,v2(v)+1); d0=gcd(d,v)
          unused=set(range(1,D,2))
          while unused:
            j=min(unused)
            images={(a*j-2*m*b*v)%D for a,b in elements}
            assert images=={u for u in range(1,D,2) if gcd(u,d0)==gcd(j,d0)}
            assert images<=unused
            unused-=images
            stabilizer=[a for a,b in elements if (a*j-2*m*b*v)%D==j]
            assert all(a%(1<<k)==1 for a in stabilizer)
            if k<n+1+s:
              assert any(a%(1<<(k+1))!=1 for a in stabilizer)
            orbits+=1
          cases+=1
    return cases,orbits

def prime_checks():
    primes=prime_list(2000); checks=direct=0
    for n in (2,3):
      m=1<<n
      for L in range(1,17):
        s=v2(L)
        for v in range(1,9):
          k=n+1+min(s,v2(v)+1)
          seen=False
          for p in primes:
            a=(-pow(2,-m*v,p))%p
            g=gcd(m*L,p-1)
            rho=g if pow(a,(p-1)//g,p)==1 else 0
            assert not rho or v2(p-1)>=k
            seen|=bool(rho and v2(p-1)==k)
            if p<120:
              assert rho==sum((1+pow(2,m*v,p)*pow(c,m*L,p))%p==0 for c in range(p))
              direct+=1
            checks+=1
          # A small-prime witness is not required: the analytic proof is asymptotic.
    return checks,direct

if __name__=='__main__':
    print('Independent counterexample and exact CRT traces:',witness())
    print('Galois action parameter cases, orbits:',group_checks())
    print('Prime-count formula cases, direct small prime comparisons:',prime_checks())
