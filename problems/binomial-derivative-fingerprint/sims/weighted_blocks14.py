"""Exact finite regression checks for the weighted-block transfer lemma."""
from math import comb, factorial, gcd, prod, isqrt
from fractions import Fraction

def primes(n):
    return [p for p in range(2,n+1) if all(p%d for d in range(2,isqrt(p)+1))]
    
def small_part(z,N):
    ans=1
    for p in primes(N-1):
        while z%p==0:
            z//=p
            ans*=p
    return ans

def Q(N,Z):
    result=1
    for p in primes(N-1):
        v=p
        while v<=Z:
            result*=p
            v*=p
    return result

def rise(a,n):
    return prod(range(a,a+n))

def check_transfer():
    count=0
    for a in range(1,21):
        for n in range(1,9):
            A=rise(a,n)
            for b in range(1,21):
                for v in range(1,9):
                    if not (a+n<=b or b+v<=a):
                        continue
                    B=rise(b,v)
                    C=A//gcd(A,B)
                    D=n+v-1
                    P=max(abs(a-(b+v-1)),abs(a+n-1-b))
                    assert P>=D
                    for N in range(max(n,v,2),max(n,v,2)+3):
                        rhs=factorial(n-1)*Q(N,a+n-1)
                        rhs*=C//small_part(C,N)
                        f=factorial(D)
                        rhs*=comb(P,D)*(f//small_part(f,N))
                        assert rhs%A==0,(a,n,b,v,N)
                        count+=1
    return count

def check_identities():
    count=0
    for b in range(2,8):
        for h in range(1,9):
            for j in range(1,9):
                m,M=sorted((h,j))
                k=2*b+m+M-1
                r=b+h-1
                s=b-1
                for g in range(1,9):
                    l=k+g
                    a=k-1-r
                    d=l-1-s
                    assert rise(b+j,h+g)*rise(b,m)==rise(b+M,m+g)*rise(b,h)
                    assert k*comb(k-1,r)*rise(b,h)*rise(k+1,g)==l*comb(l-1,s)*rise(b+j,h+g)
                    for t in range(1,5):
                        q=k+t
                        x=l+q-s
                        L=comb(x+r,k)
                        R=comb(x+s,l)
                        assert L*prod(x-i for i in range(a+1,d+1))==R*rise(k+1,g)*rise(x+b,h)
                        assert L*rise(l+1,h+t)==R*rise(l+k+t+1,h)*rise(k+1,t)
                        count+=1
    return count

if __name__=="__main__":
    alpha,beta,delta=Fraction(69,100),Fraction(378,1000),Fraction(1312,1000)
    assert alpha>Fraction(42,61)
    assert 1-Fraction(19,21)*alpha<beta<2*alpha-1
    assert 2-alpha<delta<Fraction(40,21)*alpha
    print("weighted transfer checks",check_transfer())
    print("factorial identity checks",check_identities())
    print("exact exponent margins PASS")
