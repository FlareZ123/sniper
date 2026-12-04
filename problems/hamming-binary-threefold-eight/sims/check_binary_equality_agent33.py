from collections import Counter
from fractions import Fraction

def verify(C,n,lam,size):
    assert len(C)==size and len(set(C))==size and all(0<=x<1<<n for x in C)
    counts=Counter()
    for x in C:
        for y in [x]+[x^(1<<i) for i in range(n)]: counts[y]+=1
    hist=tuple(sum(counts[x]==j for x in range(1<<n)) for j in range(lam+1))
    assert max(counts.values())<=lam and sum(hist)==1<<n
    return hist

def shorten(C,n):
    return [x>>1 for x in C if x%2==0]

# Source's explicit 5-cube unitrade, then shorten to 4.
C5=[int(s,2) for s in '00101 01010 10100 01001 10010 00111 01110 11100 11001 10011'.split()]
# Source's explicit 10-cube even packing, then puncture to 9.
G=[int(s,2) for s in '0001111011 0010101010 0100110100 1000110111'.split()]
S=[int(s,2) for s in '0000000000 0000100001 0000100111 0000101110 0000111001 0000111100'.split()]
U=[0]
for g in G: U += [x^g for x in U]
C10=[u^s for u in U for s in S]
assert len(set(C10))==96 and all(x.bit_count()%2==0 for x in C10)
C9=[x>>1 for x in C10]
for C,n,size in [(C5,5,10),(shorten(C5,5),4,5),(C9,9,96),(shorten(C9,9),8,48)]:print(n,size,verify(C,n,2,size))

# Verify surviving-family integrality formulas (diagnostic, not a proof).
def bound(n,l):
    N=1<<n;r=n+1
    if n%4==0:return Fraction(N*(l*(n+3)-4+l%2),n*(n+4))
    if n%4==1:return Fraction(N*(l*r-2),(n-1)*(n+3))
    if n%4==2:return Fraction(N*(l*r-2+l%2),n*(n+2))
    return Fraction(N*l,r)
def pow2(x):return x>0 and x&(x-1)==0
for n in range(2,1001):
    for l in ([1,2,n] if n%4==0 else [1,2,(n+1)//2] if n%4==1 else [1,2,n] if n%4==2 else []):
        if n%4==0: good=(l==1 and pow2(n+4)) or (l==2 and n in (4,8)) or (l==n and pow2(n))
        elif n%4==1:good=(l==1 and pow2(n+3)) or (l==2 and n in (5,9)) or (l==(n+1)//2)
        else:good=(l==1 and pow2(n+2)) or (l==2 and pow2(n+2)) or (l==n and n==2)
        assert (bound(n,l).denominator==1)==good,(n,l,bound(n,l),good)
print('PASS: source finite witnesses and surviving-family integrality formulas (n<=1000)')
