#!/usr/bin/env python3
"""Complete arbitrary-numerator normalized-integral upper residual.
No primality assertion and no floating point rejection. Proof in dossier.
"""
from math import gcd,isqrt
from functools import lru_cache

@lru_cache(maxsize=100000)
def divisors(n):
    ds=[];other=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            ds.append(i)
            if i*i!=n:other.append(n//i)
    return ds+other[::-1]

# Uniform mathematical bounds: R in [10,64], a <= 100, z <= 194.
counts={s:0 for s in ['z_b_G','a_c','divisor','geometry','digit','integral','unit','rank','defect','denominator','square']}
survivors=[]
for z in range(2,195):
    w=z*z-1
    for b in divisors(w):
      for G in divisors(w//b):
        t=G*b;J=w//t;counts['z_b_G']+=1
        for a in range(3,101):
          g=gcd(a,4);A=a//g
          if A<2 or gcd(a,b)>1:continue
          M=a+b
          for c in divisors(M):
            if gcd(c,t)>1:continue
            counts['a_c']+=1;K=M//c;N=c*J
            for de in divisors(N):
                if de*de>=N:break
                counts['divisor']+=1
                diff=N//de-de
                if diff%2:continue
                D=diff//2
                if D<3 or D%2==0 or gcd(D,de)>1 or gcd(D,a)>1 or (D-1)*(D-2)%c:continue
                counts['geometry']+=1
                v=D*D*G*K
                if v<=200000 or v>=25*64**4:continue
                counts['digit']+=1
                if (v-1)%a:continue
                p=1+M*((v-1)//a)
                if p%2==0 or p<=v+1:continue
                counts['integral']+=1
                if gcd(p,D)>1:continue
                counts['unit']+=1
                # Necessary rank, real gap, and affine congruence.
                for R in range(max(10,(z-2+2)//3),65):
                    if v>=25*R**4 or z>3*R+2:continue
                    if 15*(v-1)*de>=D*(30+(36 if D>=5 else 40)*R*R+54*R):continue
                    if D>=5 and M>=6*D-8:continue
                    if de%M != (2*(D-2) if R%2==0 else -4*(D-1))%M:continue
                    counts['rank']+=1
                    # Full W divisibility of C-M^2.
                    if (a*(b*p-a-2*b))%pow(A,R):continue
                    counts['defect']+=1
                    # New normalized affine congruence and original D congruence.
                    s=(-1)**R;Y=D+de;J0=(Y-s*(3*D-4))//M
                    assert Y-s*(3*D-4)==J0*M
                    if (de+4*s*pow(pow(p,-1,D),R,D))%D:continue
                    for Z in [-z,z]:
                        if (s*a*J0+2*(R*(s*D*Z+2)-D))%K:continue
                        counts['denominator']+=1
                        # Exact p-residue, using modular inverse of a (p prime would make it a unit).
                        if gcd(a,p)>1:continue
                        if (pow(4*b*pow(a,-1,p)%p,R,p)*(D*M*Z-b*Y)-8*b)%p:continue
                        counts['square']+=1
                        survivors.append((a,D,c,G,K,v,p,R,Y,Z))
print(counts,flush=True)
print('survivors',survivors,flush=True)
assert not survivors
