"""Exact continuant/resultant diagnostics for reciprocal-density units."""
from fractions import Fraction
from math import factorial

def cheb(x,n):
    V=[1,x]
    for j in range(2,n+1):
        V.append(x*V[-1]-V[-2])
    return V[:n+1]

def det_bareiss(a):
    a=[row[:] for row in a]
    n=len(a)
    sign=1
    prev=1
    for j in range(n-1):
        if not a[j][j]:
            pivot=next((i for i in range(j+1,n) if a[i][j]),None)
            if pivot is None:
                return 0
            a[j],a[pivot]=a[pivot],a[j]
            sign=-sign
        p=a[j][j]
        for i in range(j+1,n):
            for h in range(j+1,n):
                num=a[i][h]*p-a[i][j]*a[j][h]
                q,r=divmod(num,prev)
                assert r==0
                a[i][h]=q
            a[i][j]=0
        prev=p
    return sign*a[-1][-1]

def pole_polynomial_at(k,x):
    """-Res_s(s^k-V_k, (x-2)s^(k-1)(V_(m-1)s-V_m)^2-1)."""
    assert k>=4 and k%2==0 and isinstance(x,int)
    m=k//2
    V=cheb(x,k)
    A,B,G=V[m],V[m-1],V[k]
    # Multiplication by Q in Z[s]/(s^k-G).
    coeff=((0,-2*(x-2)*A*B*G-1),
           (1,(x-2)*B*B*G),
           (k-1,(x-2)*A*A))
    matrix=[[0]*k for _ in range(k)]
    for j in range(k):
        for i,c in coeff:
            e=i+j
            if e>=k:
                e-=k
                c*=G
            matrix[e][j]+=c
    return -det_bareiss(matrix)

def path(p,n):
    q=1-p
    a=[Fraction(1),Fraction(1)]
    for j in range(2,n+1):
        a.append(q*a[-1]+p*q*a[-2])
    return a[:n+1]

def regression():
    identities=0
    for den in range(2,26):
        for num in range(1,den):
            p=Fraction(num,den)
            q=1-p
            a=path(p,164)
            x=1+1/p
            V=cheb(x,82)
            for k in range(4,82,2):
                m=k//2
                t=(p*q)**k
                assert a[2*k]==(p*q)**k*V[k]
                assert a[k]==(p*q)**m*V[m]
                assert a[2*k]**2-a[2*k-2]*a[2*k+2]==t*t
                assert a[k]*a[2*k]-a[k-2]*a[2*k+2]==t*a[k]
                assert a[k-2]*a[2*k]-a[k]*a[2*k-2]==-t*a[k-2]
                # Check the exact algebraic change of coordinates at arbitrary
                # positive z, not just numerical roots.
                z=Fraction(5,3)
                s=1/(p*q*z*z)
                E=p**k*q**(k-1)*z**(k+1)+a[k]*z*z-a[k-2]
                assert E*s**m/(p**(m-1)*q**(m-1))==p*z-s**(m-1)*(V[m-1]*s-V[m])
                identities+=6
    polynomials=0
    for k in (4,6,8,10,12):
        degree=2*k*k-4
        vals=[pole_polynomial_at(k,j) for j in range(degree+2)]
        assert vals[2]==-1
        assert vals[0]==(-1)**(k//2)*2**k-1
        assert vals[1]=={0:0,2:-1,4:-2}[k%6]
        # An exact independent leading-coefficient/degree regression.
        # The analytic proof establishes the upper degree for every k.
        for _ in range(degree):
            vals=[b-a for a,b in zip(vals,vals[1:])]
        assert vals==[factorial(degree),factorial(degree)]
        polynomials+=1
    print(f"PASS: {identities} exact continuant/change-of-variable identities; "
          f"{polynomials} monic resultant degree and specialization regressions")

if __name__=="__main__":
    regression()
