#!/usr/bin/env python3
"""Exact certificate for the localized third-order upper network and pivot loss.
Requires SymPy. No optimization, randomness, or floating point in the checker.
The companion proof explains why checking rows 0,...,6 proves all rows.
"""
import math
from functools import lru_cache
import sympy as sp
from sympy.polys.fields import field
from sympy.polys.domains import QQ
F,B=field('B',QQ); C=1+B
O=F.zero; I=F.one
D=4
ZERO=(O,)*D;ONE=(I,)+(O,)*(D-1)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def sc(a,b):return tuple(x*b for x in a)
def mul(a,b):return tuple(sum((a[j]*b[i-j] for j in range(i+1)),O) for i in range(D))
def inv(a):
    z=[1/a[0]]
    for i in range(1,D): z.append(-sum((a[j]*z[i-j] for j in range(1,i+1)),O)/a[0])
    return tuple(z)
def qpow(n):return tuple(F(math.comb(n,i)) if 0<=i<=n else O for i in range(D))
@lru_cache(None)
def gauss(n,k):
    if k<0 or k>n:return ZERO
    if k==0 or k==n:return ONE
    return add(gauss(n-1,k-1),mul(qpow(k),gauss(n-1,k)))
def kernel(n):
    g=[ONE]
    for h in range(1,n+1):g.append(mul(mul(g[-1],qpow(h-1)),add(qpow(h),neg(ONE))))
    K=[]
    for u in range(n+1):
        row=[ZERO]*(2*n+1); G=[ONE]*(u+1)
        for l in range(u-1,-1,-1):G[l]=mul(G[l+1],add(ONE,sc(add(qpow(l),neg(ONE)),B)))
        for l in range(u+1):
            a=sc(mul(mul(gauss(u,l),G[l]),qpow(math.comb(l,2))),B**l)
            for h in range(min(l,u-l,D-1)+1):
                d=mul(mul(mul(a,g[h]),gauss(l,h)),gauss(u-l,h))
                for t in range(l+1):
                    v=u-h+t;w=mul(mul(d,gauss(l,t)),qpow((u-h)*(l-t)))
                    row[v]=add(row[v],w)
        K.append(row)
    return K
def upper(n):
    J=kernel(n)
    for u in range(n+1):
        for z in range(u):
            f=mul(J[u][z],inv(J[z][z]))
            for v in range(z,2*z+1):J[u][v]=add(J[u][v],neg(mul(f,J[z][v])))
        assert all(x==ZERO for x in J[u][:u]),u
    return J

# Each row: time increment, height increment, h-binomial degree,
# y-binomial degree, then numerator coefficients in ascending B-degree.
# Denominators C^8 (order 2) and C^11 (order 3).
DATA={
2:"""
1 1 0 1 : 0 5/2 13 4983/191 7211/191 32 17 172267/30222 4/3
1 1 0 2 : 0 0 7 4949/191 6923/191 28 15 190397/30222 2/3
1 1 1 0 : 0 5/2 24 15072/191 25450/191 143 90 885503/30222 11/3
1 1 1 1 : 0 0 100889/5730 7275/191 11222/191 84 50 9991/1314 135/46
1 1 2 0 : 0 14 311671/5730 166 288 270 168 968563/15111 745/138
1 2 2 0 : 1 8 28 56 70 56 28 8 1
2 3 1 0 : 0 3/2
2 3 1 1 : 0 2 0 17/191 908/191 0 0 51379/30222 1/3
2 3 2 0 : 0 0 13711/5730 0 0 0 0 31681/15111 193/138
""",
3:"""
1 1 0 1 : 0 0 0 0 4385/382 0 0 15712/191 459037/10074
1 1 0 2 : 0 0 2 6286/191 9270/191 34047/191 57840/191 43598/191 791818/5037 885503/10074 261593/20148 5/3
1 1 0 3 : 0 2 9 5938/191 31035/191 35960/191 31042/191 1571202797/5772402 635445/3358 96712/5037 114842/15111 1
1 1 1 0 : 0 0 0 0 14991/191 33848/191 41795/191 604720759/5772402 188831/3358 25 563119/60444
1 1 1 1 : 0 53/4 222856/2865 137077/1910 900147/1910 2015446/2865 125474/191 88220293/125487 522688/1679 137243/3358 162145/1679
1 1 1 2 : 0 7/2 82471/5730 463959/1910 12623/191 1083704/2865 181069/191 123833475/641378 437932/5037 1439092/5037 0 152/69
1 1 2 0 : 0 0 215489/2865 105275/191 2631719/1910 14493751/5730 576014/191 313807205/125487 7384594/5037 941769/1679 400414/15111 751/46
1 1 2 1 : 0 0 1010117/5730 0 866827/955 3928159/2865 102815/191 179482192/125487 7093789/10074 0 5340011/30222
1 1 3 0 : 0 49/2 6992/955 686407/955 3028237/1910 5534839/1910 4265 14751914/5037 2999425/1679 1091868/1679 0 675/23
1 2 2 1 : 1/2 11/2 55/2 165/2 165 231 231 165 165/2 55/2 11/2 1/2
2 3 1 1 : 0 1/2 15/2 3455/191
2 3 2 1 : 0 9/2
2 3 3 0 : 1/2 0 0 0 0 0 0 0 0 0 173155/5037
2 2 1 0 : 0 1 3 31/2 0 3819/191 10056/191 119579693/5772402 0 129953/10074 35267/60444
2 2 1 1 : 0 0 0 0 0 0 0 0 0 0 66377/6716 1/3
2 2 1 2 : 0 0 0 12 4 102/191 5482/191 0 0 51379/5037 0 2/3
2 2 2 0 : 0 15/4 0 0 0 0 16514/191 0 0 0 1225435/30222 296/23
2 2 2 1 : 0 0 0 0 0 0 0 0 0 0 98365/3358
2 2 3 0 : 0 0 0 123399/1910 0 0 0 0 0 316887/3358 0 965/46
"""}
POWER={2:8,3:11}
T={}
for order,data in DATA.items():
    for line in data.strip().splitlines():
        left,right=line.split(':');ds,dy,i,j=map(int,left.split());coeff=list(map(sp.Rational,right.split()))
        assert i+j<=order and ds+i+j<=2*order
        assert len(coeff)<=POWER[order]+1 and min(coeff)>=0
        T[order,ds,dy,i,j]=sum((F(x)*B**d for d,x in enumerate(coeff)),O)
@lru_cache(None)
def correction(order,ds,dy,h,y):
    return sum((p*math.comb(h,i)*math.comb(y,j) for (k,a,b,i,j),p in T.items() if (k,a,b)==(order,ds,dy)),O)/C**POWER[order]
def first(dy,h,y):
    if dy==2:return F(h)
    return B/C+2*h*B*(2*B**2+3*B+3)/C**3+y*B**2*(B+3)/C**3
@lru_cache(None)
def edge(ds,dy,h,y):
    return (I if ds==1 else O,first(dy,h,y) if ds==1 else O,correction(2,ds,dy,h,y),correction(3,ds,dy,h,y))
def paths(u):
    dp=[[ZERO]*(2*u+1) for _ in range(u+1)];dp[0][0]=ONE
    for a in range(u):
        h=u-a-1
        for y in range(2*a+1):
            if dp[a][y]==ZERO:continue
            for ds,dy in ((1,1),(1,2),(2,3),(2,2)):
                if a+ds<=u:
                    w=sc(edge(ds,dy,h,y),C**(2*ds-dy)*B**(dy-ds))
                    dp[a+ds][y+dy]=add(dp[a+ds][y+dy],mul(dp[a][y],w))
    return dp[u]

def check_paths():
    J=upper(6)
    for u in range(7):
        P=paths(u)
        assert P==J[u][:len(P)],u
        assert all(x==ZERO for x in J[u][len(P):]),u
    print('PASS 7 exact symbolic rows (49 entries, 196 r-coefficients)')

def check_compensation():
    # degree <=3 in h-1,y-1. Verify all bivariate Newton coefficients.
    def gap(h,y):
        return C**11*(correction(3,2,3,h+1,y+1)-correction(3,2,2,h+1,y+1)
            +correction(2,2,3,h+1,y+1)*(first(2,h+1,y)+first(1,h,y+2)))
    V={(h,y):gap(h,y) for h in range(4) for y in range(4)}
    count=0
    for i in range(4):
        for j in range(4):
            x=sum(((-1)**(i-h+j-y)*math.comb(i,h)*math.comb(j,y)*V[h,y] for h in range(i+1) for y in range(j+1)),O)
            assert x.denom.degree()==0
            assert all(c/x.denom.get((0,),1)>=0 for c in x.numer.values()),(i,j,x)
            if i+j>3:assert not x
            count+=len(x.numer)
    print('PASS crossing compensation (',count,'nonzero/represented coefficient slots)')

def check_pivot_loss():
    # Agent18's second-order network, not the new order-3 network.
    b,h,m=sp.symbols('B h m');c=1+b;z=m+h+1
    p=2*b*(2*b**2+3*b+3)/c**2
    pp=b**2*(b+3)/c**2
    p2=b*(5*b**5+25*b**4+52*b**3+46*b**2+27*b+5)/c**5
    p3=2*b*(4*b**5+27*b**4+51*b**3+48*b**2+24*b+6)/c**5
    py=b*(b**5+6*b**4+2*b**3+18*b**2+3*b+2)/c**5
    choose2=lambda n:n*(n-1)/2
    A=(b+h*p+m*pp)/c
    A2=(h*p2+choose2(h)*p3+choose2(m)*py)/c
    Pp=pp/c
    Sy=h*m+h*(h+1)/2;Sh=h*(h-1)/2
    sumA=(h*b+Sh*p+Sy*pp)/c
    R1=h-A+h*Pp
    R2=h*m/2-A2+A*A-h*A+Sy*py/c-sumA*Pp+choose2(h)*Pp**2+(h-A)*h*Pp
    F1=z*(b+sp.Rational(3,2));F2=z*(7*z-4)/6+b*z*(4*z-1)/2
    E1=sp.Poly(sp.cancel(c**3*(F1+R1)),b,h,m)
    E2=sp.Poly(sp.cancel(c**7*(F2+F1*R1+R2)),b,h,m)
    assert min(E1.coeffs())>=0 and min(E2.coeffs())>=0
    assert min(sp.Poly(sp.cancel(c**3*(b+sp.Rational(3,2)-Pp)),b).coeffs())>=0
    print('PASS first/second pivot-loss polynomials (',len(E1.terms()),len(E2.terms()),'terms)')
if __name__=='__main__':
    check_paths();check_compensation();check_pivot_loss()
