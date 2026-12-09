"""Self-contained exact fixed-prime semiprime certificate. Python 3."""
from math import gcd,isqrt,prod
from functools import lru_cache

# Each listed q is a certified prime divisor of P-1, all exponent one;
# base 2 works for every listed q. Small leaves use trial division.
C={
2073814123:[15391,1321],
29582389:[673,37],
362832807690729499:[29582389,14563],
1451331230762917997:[362832807690729499],
230531745678717339131355984247:[1451331230762917997],
1025574403884893074161240671833830771821460528159887:[230531745678717339131355984247],
29626621:[493777],
3396403:[9931],
284688963811680998483396981:[29626621,3396403],
63200949966193181663314129783:[284688963811680998483396981],
202760503463447796283710584539108960689665633404481:[63200949966193181663314129783],
}
@lru_cache(None)
def prime(p):
    assert p>=2
    if p<=1000000:
        assert all(p%d for d in range(2,isqrt(p)+1)),p
        return True
    qs=C[p]
    F=prod(qs)
    assert len(set(qs))==len(qs) and (p-1)%F==0 and F*F>p
    assert pow(2,p-1,p)==1
    for q in qs:
        assert prime(q)
        assert gcd(pow(2,(p-1)//q,p)-1,p)==1
    return True

def fib(n,m=None):
    if n==0:return 0,1
    a,b=fib(n//2,m)
    c=a*(2*b-a);d=a*a+b*b
    if m:c%=m;d%=m
    out=(d,c+d) if n%2 else (c,d)
    return tuple(x%m for x in out) if m else out

def luc(n,m=None):
    a,b=fib(n,m);v=2*b-a
    return v%m if m else v

A=[149,733,2073814123,1025574403884893074161240671833830771821460528159887]
B=[4871,497351,180629,202760503463447796283710584539108960689665633404481]
assert all(prime(q) for q in A+B)
assert 20*prod(A)==luc(319)-9
assert 20*prod(B)==luc(317)+9
# Exact order 18 of alpha^6 in the quadratic algebra, and local residues.
def mul(x,y,p=53):
    a,b=x;c,d=y
    return ((a*c+b*d)%p,(a*d+b*c+b*d)%p)
alpha=(0,1);g=(1,0)
for _ in range(6):g=mul(g,alpha)
u=(1,0);res=[]
for r in range(18):
    assert r==0 or u!=(1,0)
    a,b=mul(u,alpha)
    if (2*a+b)%53==9:res.append(r)
    u=mul(u,g)
assert u==(1,0) and res==[11]

def chi5(q):
    assert q%5 in (1,2,3,4)
    return 1 if q%5 in (1,4) else -1
S1=sorted({q for q in A if q%18==7 and chi5(q)==1}
         |{q for q in B if q%18==7 and chi5(q)==-1})
S2=sorted({q for q in B if q%18==11 and chi5(q)==1}
         |{q for q in A if q%18==11 and chi5(q)==-1})
assert S1==[]
assert S2==[4871,497351,B[-1]]
for q in S2:
    n=53*q
    assert luc(6*n-1,20*n)==20*n-9
    print("S2 solution",n,"=",53,"*",q)
print("COMPLETE prime-53 semiprime classification")
