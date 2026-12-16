#!/usr/bin/env python3
"""Exact rank-4/5 PF witness and first two Gaussian rank corrections."""
from fractions import Fraction as F

def mul(p,q,cap=None):
    c=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):c[i+j]+=x*y
    return c if cap is None else c[:cap]

def coeffs(q,A,J=12):
    E=A+1; br=lambda j:(q**j-1)/(q-1)
    fac=[F(1)]
    for j in range(1,J+1):fac.append(fac[-1]*br(j))
    f=[F(1),A]
    for j in range(2,J+1):f.append(A*q**(j-1)*f[-1]+E*q**(j-2)*(q**(j-1)-1)*f[-2])
    out=[]
    for j in range(J+1):
        s=[F(0)]*3
        for h in range(min(2,j//2)+1):
            t=j-2*h;n=j-h;p=[F(1)]
            for ell in range(n):p=mul(p,[q**(1-ell),-1],3-h)
            scale=f[t]/((q-1)**n*fac[t]*fac[h])
            for i,x in enumerate(p):s[i+h]+=x*scale
        out.append(s)
    return out

def check(q,A,J=12):
    E=A+1;a=coeffs(q,A,J);c=[p[0] for p in a]
    for j in range(J+1):
        c1=-(A/(q-1))*c[j-1] if j>=1 else 0
        if j>=2:c1+=(q-E)/(q-1)*q**(2-j)*c[j-2]
        assert a[j][1]==c1,(q,A,j,a[j][1],c1)
        c2=(q**(2*j)-(q+1)*q**j+q)*c[j]/(q*q*(q-1)**2*(q+1))
        if j>=2:c2-=(q-q**(2-j))*c[j-2]/(q-1)**2
        if j>=4:c2+=q**(9-2*j)*c[j-4]/((q-1)**2*(q+1))
        assert a[j][2]==c2,(q,A,j,a[j][2],c2)
        c2s=F(0)
        if j>=2:c2s+=(q*(A*A+E-q-1)*c[j-2]+(q+1-E)*q**(2-j)*c[j-2])/((q-1)**2*(q+1))
        if j>=3:c2s+=A*E*q**(4-j)*c[j-3]/((q-1)**2*(q+1))
        if j>=4:c2s+=q**(9-2*j)*c[j-4]/((q-1)**2*(q+1))
        assert a[j][2]==c2s,(q,A,j,a[j][2],c2s)

def witness():
    q=F(2);A=F(5,2);E=A+1;P0=[F(1)];P1=[F(1),A,F(1)]
    expected={4:[F(3325,4),F(104475,8),F(2137597,16),F(2868075,32),F(-2210369875,64)],
              5:[F(13981,4),F(883035,8),F(35563293,16),F(-20049525,32),F(-161588970547,64)]}
    for D in range(2,6):
        P=mul(P1,[1,A*q**(D-1),1]);b=(q**(D-1)-1)*(1+E*q**(D-2))
        for i,m in enumerate(P0):P[i+2]+=b*m
        P0,P1=P1,P
        if D>=4:
            h=[F(1)]
            for j in range(1,7):h.append(sum((-1)**(i-1)*P[i]*h[j-i] for i in range(1,min(j,len(P)-1)+1)))
            assert h[2:]==expected[D] and h[1]>0
    print('PASS exact rank counterexample (PF5 at D=4, PF4 at D=5)')

if __name__=='__main__':
    witness()
    for q in map(F,['2','5/2','3','7/2','4','7']):
        for A in [F(1),F(5,2),q-1,F(5),F(7,3)]:check(q,A)
    print('PASS 390 exact first and second rank coefficient identities')
