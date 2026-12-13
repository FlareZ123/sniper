"""Exact certificate for the unbounded one-sided peel theorem.
Python 3 + SymPy. All checks use integers; no sampling.
"""
from itertools import product
from math import comb, factorial
from sympy.polys.rings import ring
from sympy import ZZ

R, X, Y, W, V = ring('X,Y,W,V', ZZ)

def check(z, i, j, v):
    p = z+j
    q = p+i
    r = z+i+v
    a = q+v
    A = a-1
    y = q-j
    den = a*(a+1)*(a+2)
    n1, n2 = q*r*(q+1), p*r*(z-1)
    P = [(A-1)*A*((i+1)*A-p), A*((i+1)*A+p*(A-2)), A*p]
    S = [-(A*A-1)*((i+v+2)*A-2*p),
         -2*(A*A*p+(i+v+2)*A-3*p), (i+v+2)*A-6*p]
    R1 = A*((A+2)*(q-v)-(v+1)*A)
    R2 = -A*(q-v)
    C0 = den*P[0]
    checks = [(A-y)*C0]
    for e1 in (0,1):
        C1 = den*P[1]+e1*n2*R1
        checks.append(y*(C0+n1*S[0])+(A-y)*C1)
        for e2 in (0,1):
            C2 = den*P[2]+e2*n2*R2
            checks.append(y*(C1+n1*S[1])+(A-y)*C2)
    for e2,e3 in product((0,1), repeat=2):
        C2 = den*P[2]+e2*n2*R2
        checks.append(y*(C2+e3*n1*S[2]))
    checks = [f-A**4 for f in checks]
    for f in checks:
        assert f[(0,0,0,0)] > 0
        assert all(c > 0 for c in f.values())
    print('sign region:',len(checks),sum(len(f) for f in checks),min(f[(0,0,0,0)] for f in checks),flush=True)

z=W+2
j=Y+1
check(z,z+j+X,j,j+V)
v=V+2
check(z,z+v+X,v+Y,v)
# Monotonicity of D/A^(2j+5) for v>=j>=8.
j=Y+8
q=2*z+2*j+X
a=q+j
A=a-1
u=2*a+2*z+q+1
w=2*a+z
f=2*A*q*w+2*A*(z+1)*u-(j+6)*u*w
assert all(c>0 for c in f.values()) and f[(0,0,0,0)]>0
print('monotonicity:',len(f),f[(0,0,0,0)],flush=True)
# q>=512: coarse exponential bound; prove by stepping q -> q+6.
assert all(2**(q//6) >= 2**13*q**7 for q in range(512,518))
assert 518**7 < 2*512**7
# 80<=q<512: tighter binomial lower bound (independent of v).
count=0
for q in range(80,512):
    B=comb(2*q-6,q-6)
    binom=fact=1
    for k in range(1,(q-4)//2+1):
        binom=binom*(q+k)//k
        fact*=k
        b=min(q-4-k,(q-2+k)//2)
        assert B*k**(k-1) >= (64*q**6*binom*fact) << (b-2), (q,k,b)
        count+=1
print('middle size inequalities:',count,flush=True)
# q<80, j>=8, v>=2. v<j finite; v>=j reduced to its first value.
finite=tail=0
for q in range(14,80):
    for z in range(2,q):
        for j in range(8,q-z):
            i=q-z-j
            if i<z+2: continue
            p=z+j
            for v in range(2,min(j,i-z)+1):
                k=min(j,v)
                b=min(j,i+v)
                d=k+b+3
                r=z+i+v
                a=q+v
                A=a-1
                den=a*(a+1)*(a+2)
                L=comb(q+a+z,q)*comb(a+z,p)*k**(k-1)*factorial(b)
                if v<j:
                    assert L >= d*(A-1)*(q+1)*den*A**(k+b-1), (z,i,j,v,1)
                    assert L*2*p*q*r*k >= den*A**(k+b+3), (z,i,j,v,2)
                    finite+=1
                else:
                    assert L >= d*(q+1)*den*A**(2*j), (z,i,j,v,3)
                    assert L*p*q*j >= den*A**(2*j+2), (z,i,j,v,4)
                    tail+=1
print('small-size finite cases:',finite,'unbounded tails:',tail,flush=True)
print('PASS: all one-sided peel regions with i>=z+min(j,v)')
