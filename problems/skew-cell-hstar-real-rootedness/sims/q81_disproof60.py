"""Exact disproof of FMP Question 8.1 by (51,44)/(6)."""
from math import comb
from fractions import Fraction

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def hstar(s,b,c):
    return [C(s,k)*C(b,k)-C(s+c-1,k-1)*C(b-c+1,k+1) for k in range(b+1)]

def word(s,b,c):
    D={(0,0,-1,0):1}
    for _ in range(s+b):
        E={}
        for (u,v,last,k),cnt in D.items():
            if u<s:
                key=(u+1,v,0,k+(last==1)); E[key]=E.get(key,0)+cnt
            if v<b and v+1<=u+c:
                key=(u,v+1,1,k); E[key]=E.get(key,0)+cnt
        D=E
    return [sum(n for (u,v,l,j),n in D.items() if j==k) for k in range(b+1)]

def determinant_hstar(s,b,c):
    N=s+b
    vals=[C(m+s,s)*C(m+b,b)-C(m+s+c,s+c+1)*C(m+b-c,b-c-1) for m in range(b+1)]
    return [sum((-1)**j*C(N+1,j)*vals[k-j] for j in range(k+1)) for k in range(b+1)]

def eval_direct(a,p,q):
    b=len(a)-1
    return tuple(sum(a[k]*(-p)**(k-j)*q**(b-k)*
                     (1 if j==0 else k if j==1 else k*(k-1))
                     for k in range(j,b+1)) for j in range(3))

def eval_horner(a,p,q):
    v=a[-1];u=0;w=0;Q=1
    for co in reversed(a[:-1]):
        w=-p*w+2*u
        u=-p*u+v
        Q*=q
        v=-p*v+co*Q
    return v,u,w

def main():
    s,b,c=45,44,6;H=hstar(s,b,c)
    assert H==word(s,b,c)==determinant_hstar(s,b,c)
    assert H[0]==1 and H[-1]==45 and len(H)==45
    a=H[::-1]
    V,U,W=eval_direct(a,1,36)
    assert (V,U,W)==eval_horner(a,1,36)
    assert V==-6834552339493441306813169771159283676611658471155612342977337887771
    assert U==268380440155532380338512593579809202456734991413949957592642134556008
    assert W==-52098984675685608737652586390498533470544392988778080478138245813022756
    D=U*U-V*W
    assert D==-284045176942362727345386895397107439925807698361549550014582109979811449061611548544372676984013490571053562599893573031471905362508220812
    assert D<0
    print('Three independent coefficient computations agree; exact Laguerre defect:',D)
    try:
        import sympy as S
    except ImportError:
        print('Optional SymPy Sturm check not run')
    else:
        z=S.symbols('z')
        P=S.Poly(sum(co*z**k for k,co in enumerate(H)),z)
        assert P.count_roots(-S.oo,0)==42 and S.gcd(P,P.diff()).degree()==0
        print('42 simple negative real roots; exactly one nonreal conjugate pair')
if __name__=='__main__':main()
