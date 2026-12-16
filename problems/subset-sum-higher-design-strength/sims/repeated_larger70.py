#!/usr/bin/env python3
"""Pure-integer finite remainder for mixed complements with a larger repeated prime.
No external dependency, numerical roots, or cutoff on q. All candidate polynomials
are eliminated for every integer q>p by a coefficient-sign or finite-field witness.
"""
from fractions import Fraction
from math import comb, isqrt, gcd


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))

# Polynomials are low-to-high integer coefficient arrays.
def trim(a):
    a = list(a)
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def add(a,b):
    return trim([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b)))])

def neg(a): return [-x for x in a]
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)

def ev(a,x,mod=None):
    y=0
    for z in reversed(a):
        y=y*x+z
        if mod: y%=mod
    return y

def divide_mq2_minus2(a,M):
    a=list(a); b=[0]*(len(a)-2)
    for j in range(len(b)-1,-1,-1):
        assert a[j+2]%M==0
        b[j]=a[j+2]//M
        a[j+2]-=M*b[j]; a[j]+=2*b[j]
    assert all(x==0 for x in a)
    return trim(b)

def primitive(a):
    g=0
    for x in a:g=gcd(g,x)
    assert g>0
    return [x//g for x in a]

def shift(a,x):
    return [sum(a[j]*comb(j,i)*x**(j-i) for j in range(i,len(a)))
            for i in range(len(a))]


def floor_scaled_root(p,u,M):
    A=2*p*(p-1); B=(p-1)*(p+2*u); C=u*(u-1)
    D=M*M*(B*B-4*A*C); s=isqrt(D)
    return (M*B-s-(s*s!=D))//A


def coeffs(p,u,M,B):
    # P_p(t), t=k+1, n=M q^2. The second exact quadratic is q's
    # scalar numerator after (q+2)v=2t-q^2 B+q, clearing (q+2)^2
    # and dividing q^3. Coefficients here are polynomials in q.
    A=[2*p*(p-1)]
    b=[0,0,-(p-1)*(p+2*u)*M]
    c=[-2*p*u*(p-u),0,u*(p-u)*(p+2)*M,0,u*(u-1)*M*M]
    D=[6-8*M,2*(2*M*M-2*M+1)]
    E=neg([8*B-8*M+4,-4*B*M+4*M*M-2*M,
           -6*B*M-2*M*M+3*M,4*B*M*M-2*B*M+M])
    F=mul([-1,B],[2,2*B-2*M+2,-2*B*M+2*M*M-3*M,-B*M-M,B*M*M])
    return A,b,c,D,E,F


def resultant(p,u,M,B):
    A,b,c,D,E,F=coeffs(p,u,M,B)
    v=sub(mul(A,F),mul(c,D)); U=sub(mul(A,E),mul(b,D))
    return sub(mul(v,v),mul(U,sub(mul(b,F),mul(c,E))))


def diagnostic_identity():
    count=0
    # Deliberately independent direct substituted expression, not a proof premise.
    for q in (5,7,11,101):
        for M in (33,39,363,1234567):
            for B in (1,7,M//2,M):
                for t in (0,1,7,M*q*q//3):
                    _,_,_,D,E,F=coeffs(11,2,M,B)
                    n=M*q*q; den=q+2; vn=2*t-q*q*B+q
                    direct=(2*q*(q-1)*t*t*den*den
                            -(q-1)*(q*den+2*vn)*n*t*den
                            +vn*(vn-den)*n*n
                            +vn*(q*den-vn)*(q+2)*n
                            -2*q*vn*(q*den-vn))
                    assert direct==q**3*(ev(D,q)*t*t+ev(E,q)*t+ev(F,q))
                    count+=1
    return count


def main():
    # Exact unbounded analytic base inequalities, rank monotonicity in manuscript.
    L=35;c=L-1-L//5;h=(L-1)//2
    assert Fraction(9*L**6,100*comb(3*c-1,c))+Fraction(7*(3*L)**3,4*4**h)<1
    assert 37**6<3*35**6 and 37**3<4*35**3
    L=71;c=L-1-L//11
    assert Fraction(720**3*L**23,4*comb(3*c-1,c))+Fraction(7,44)<1
    assert 73**23<3*71**23
    profiles=0; base_profiles=0; sign_count=0; witnesses=[]; max_degree=0
    stats=[]
    primes=[q for q in range(2,62) if prime(q)]
    for p in range(11,71,2):
        if not prime(p):continue
        c=p-2
        for d in range(3,isqrt(p-2)+1,2):
            if not prime(d):continue
            U0=comb(d*(p-1)-2,c);a=0
            while Fraction(720**3*p**20*d**6,4*U0*p**(a*(c-8)))+Fraction(7,4*p)>=1:
                M=d*p**(a+1);base_profiles+=1
                for u in range(2,p):
                    if u%(d*d) and (p-u)%(d*d):continue
                    b=floor_scaled_root(p,u,M)
                    for B in range(max(2*p,b-3),min(M,b+3)+1):
                        R=resultant(p,u,M,B)
                        assert R!=[0]
                        max_degree=max(max_degree,len(R)-1);profiles+=1
                        # Mq^2-2 is strictly positive for every q>p.
                        f=primitive(divide_mq2_minus2(R,M))
                        assert len(f)<=9
                        coeff=shift(f,p+1)
                        if (coeff[0]>0 and all(x>=0 for x in coeff)) or (coeff[0]<0 and all(x<=0 for x in coeff)):
                            sign_count+=1;continue
                        for ell in primes:
                            if all(ev(f,r,ell)!=0 for r in range(ell)):
                                witnesses.append((p,d,a,u,B,ell));break
                        else:
                            raise AssertionError(('unclosed polynomial',p,d,a,u,B,f))
                a+=1
            stats.append((p,d,a))
    print('independent exact identity diagnostics:',diagnostic_identity())
    print('rank base profiles:',base_profiles,'resultant profiles:',profiles,'maximum degree:',max_degree)
    print('exclusive rank cutoffs a:',stats)
    print('coefficient-sign certificates:',sign_count,'finite-field certificates:',len(witnesses))
    print('modular witnesses (p,d,a,u,B,ell):',witnesses)
    assert (base_profiles,profiles,sign_count,len(witnesses),max_degree)==(53,620,613,7,10)
    print('all integer q>p excluded, without a q cutoff')

if __name__=='__main__':main()
