"""Finite corroboration of Agent43's irrational exceptional-density theorem.

The unbounded proof is by a Lucas factor and a modular residue obstruction;
this diagnostic is deliberately not a replacement for that proof.
"""
from math import gcd
from fractions import Fraction

def outside_support(n,b):
    while True:
        d=gcd(n,b)
        if d==1: return n
        n//=d

def lucas(a,b,N):
    U=[0,1]
    P,Q=b+2*a,a*a
    for _ in range(2,N+1):
        U.append(P*U[-1]-Q*U[-2])
    return U

def paths(a,b,N):
    V=[1,a+b]
    for _ in range(2,N+1):
        V.append(b*V[-1]+a*b*V[-2])
    return V

def main():
    supports=identities=prime_factors=three_factors=modular=clearing=0
    primes=(2,3,5,7,11,13,17,19,23,29,31)
    for a in range(1,25):
        for b in range(1,25):
            if gcd(a,b)!=1: continue
            U=lucas(a,b,45)
            V=paths(a,b,86)
            for k in range(1,43):
                assert V[2*k]==b**k*U[k+1]
                identities+=1
            for n in range(5,44,2):
                assert outside_support(U[n],b)>1
                supports+=1
            for r in primes[2:]:
                # U_r > r and all possible primes of b dividing U_r
                # are r; even r itself has valuation exactly one.
                assert U[r]>r
                for l in primes:
                    if b%l: continue
                    assert U[r]%l==(r*pow(a,r-1,l))%l
                if b%r==0: assert U[r]%r==0 and U[r]%(r*r)!=0
                for n in range(r,44,r): assert U[n]%U[r]==0
                prime_factors+=1
            W=U[9]//U[3]
            assert U[9]%U[3]==0
            assert W==((b+2*a)**3-3*a*a*(b+2*a))**2-a**6
            assert W>3
            if b%3==0: assert W%9==(3*a**6)%9!=0
            for l in primes:
                if b%l==0: assert W%l==(3*pow(a,6,l))%l
            three_factors+=1
            for k in range(4,42,2):
                for l in primes:
                    if b%l and V[2*k]%l==0:
                        assert a%l!=0
                        assert V[2*k-1]%l!=0 and V[2*k-2]%l!=0
                        assert V[2*k+1]%l!=0 and V[2*k+2]%l!=0
                        modular+=1
            # Verify clearing of the local numerator at an arbitrary
            # positive rational z=(a+b)/T, not necessarily a candidate.
            for k in (4,6,8):
                for T in (2,3,7):
                    dm=Fraction(b*V[k-2],T**(k-1))
                    dp=Fraction(b*V[k],T**(k+1))
                    cm=Fraction(V[2*k-2],T**(2*k-2))
                    cp=Fraction(V[2*k+2],T**(2*k+2))
                    H=(dm+cm)*(1-cp)+(1+dp)*(1-cm)
                    cleared=(T**(4*k)-V[2*k-2]*V[2*k+2]
                        +b*V[k-2]*T**(3*k+1)
                        -b*V[k-2]*V[2*k+2]*T**(k-1)
                        +b*V[k]*T**(3*k-1)
                        -b*V[k]*V[2*k-2]*T**(k+1))
                    assert H*T**(4*k)==cleared
                    clearing+=1
    print(f"PASS: {identities} Lucas/path identities; {supports} outside-support checks; "
          f"{prime_factors} prime-index factors; {three_factors} index-nine factors; "
          f"{modular} nonvanishing adjacent residue cases; {clearing} denominator identities")

if __name__=="__main__": main()
