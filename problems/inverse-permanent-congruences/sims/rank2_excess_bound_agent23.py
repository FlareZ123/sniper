#!/usr/bin/env python3
"""Independent exact/modular checks of transformed-coefficient upper witnesses."""
from math import comb, factorial
from random import Random
from rank2_digit_profile_agent23 import D,J,s,envelope
from rank2_near_power_agent23 import per3,v2

def mul(A,B,L,mask):
    out=[0]*(L+1)
    for i,a in enumerate(A[:L+1]):
        if a:
            for j,b in enumerate(B[:L+1-i]):
                out[i+j]=(out[i+j]+a*b)&mask
    return out

def power(A,e,L,prec):
    # Any integral series with constant 1, truncated degree L, has period
    # dividing 2^(prec+floor(log2 L)) modulo 2^prec.
    e%=1<<(prec+max(0,J(max(L,1))))
    mask=(1<<prec)-1
    out=[1]+[0]*L
    A=A[:L+1]
    while e:
        if e&1:out=mul(out,A,L,mask)
        e>>=1
        if e:A=mul(A,A,L,mask)
    return out

def inverse(poly,L,mask):
    assert poly[0]==1
    ans=[1]+[0]*L
    for k in range(1,L+1):
        ans[k]=-sum(poly[j]*ans[k-j] for j in range(1,min(k,len(poly)-1)+1))&mask
    return ans

def transformed_coeff(a,b,c,prec):
    # [u^a v^b w^c] F'(u,v,w) mod 2^prec via the exact bivariate expansion.
    if a>b:a,b=b,a
    d=b-a; mask=(1<<prec)-1
    L=c-2*d
    if L<0:return 0
    A=[1,0,1,-2]; B=[1,2]
    AB=[1,2,1,0,-4]
    G=mul(power(B,a,L,prec),power(inverse(A,L,mask),b+1,L,prec),L,mask)
    result=0
    for j in range(min(a,L//4,(prec-1-d)//2)+1):
        q=d+2*j
        multinomial=comb(b+j,q)*comb(q,j)
        result=(result+(-2)**q*multinomial*G[L-4*j])&mask
        G2=[0]*(L+1)
        for k in range(L+1):
            G2[k]=(G[k]-sum(AB[i]*G2[k-i] for i in range(1,min(k,4)+1)))&mask
        G=G2
    return result

def literal_derivative(a,b,c,f):
    ans=0;n=a+b+c
    for i in range(c+1):
        for j in range(c-i+1):
            ans+=(-1)**(i+j)*comb(c,i)*comb(c-i,j)*per3(a+i,b+j,c-i-j,f)
    return ans

def test():
    rng=Random(23017)
    f=[factorial(i) for i in range(65)]
    for _ in range(300):
        a,b,c=(rng.randrange(20) for _ in range(3));prec=40
        assert transformed_coeff(a,b,c,prec)*f[a]*f[b]*f[c]%(1<<prec)==literal_derivative(a,b,c,f)%(1<<prec)
    borrowed=unique_even=large=0
    # Exhaustively check transformed coefficient valuations on smaller h.
    for h in range(2,161):
        M,xs=envelope(h);j=J(h);P=1<<j;m=P-1;E=h-m
        if xs[0]<h:
            u=h-xs[0];t=j if xs[0]==m else v2(E-u)
            for eps in (0,1):
                a,b,c=m-2*u,m,2*(E+u)+eps
                expect=2*u+j-t+eps
                coeff=transformed_coeff(a,b,c,expect+1)
                assert v2(coeff)==expect,(h,u,t,eps,v2(coeff),expect)
                assert s(a)+s(b)+s(c)-expect==M-s(u)
                borrowed+=1
        elif h%2==0 and j>=2:
            a,b,c=P-3,P-2,2*E+4
            expect=j+2-v2(E+1)
            assert v2(transformed_coeff(a,b,c,expect+1))==expect,(h,expect)
            assert s(a)+s(b)+s(c)-expect==M-2
            unique_even+=1
    # Near-power huge orders with small c: no enumeration in n.
    for _ in range(80):
        j=rng.randrange(10,201);u=rng.randrange(1,min(11,j//2+1));h=(1<<j)+u-1
        M,xs=envelope(h);v=h-xs[0]
        if v==0:continue
        assert v==u
        for eps in (0,1):
            a,b,c=(1<<j)-1-2*u,(1<<j)-1,4*u+eps
            expect=2*u+eps
            assert v2(transformed_coeff(a,b,c,expect+1))==expect
            assert s(a)+s(b)+s(c)-expect==M-s(u)
            large+=1
    print(f'PASS 300 exact derivative comparisons; {borrowed} small borrowed witnesses; {unique_even} unique-even witnesses; {large} huge-order witnesses')

if __name__=='__main__':test()
