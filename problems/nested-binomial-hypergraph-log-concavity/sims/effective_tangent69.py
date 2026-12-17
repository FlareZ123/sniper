#!/usr/bin/env python3
"""Exact scalar replay for explicit entropy tangent and small-t bulk.

Checks finite rational margins and endpoint power comparisons only.
The real-parameter analytic and Gamma/Fourier arguments remain written proofs.
"""
from fractions import Fraction as F


def exp_bounds(x, n=100):
    x=F(x)
    assert 0<=x<n+2
    term=total=F(1)
    for i in range(1,n+1):
        term*=x/i
        total+=term
    tail=term*x/(n+1)/(1-x/(n+2))
    return total,total+tail


def main():
    L=10**6
    # Entropy, two bands, and first coefficient.
    assert exp_bounds(F(69,100))[1]<2
    assert exp_bounds(F(7,10))[0]>F(1000,497)
    assert exp_bounds(F(5,3))[0]>F(26,5)
    assert exp_bounds(6)[1]<1001
    assert exp_bounds(F(21,40))[1]<F(17,10)
    assert exp_bounds(F(1,10))[1]<F(10,9)
    assert exp_bounds(4)[0]>32
    assert exp_bounds(3)[0]>10
    assert exp_bounds(1)[0]>2
    assert 2**100>6*L*L and 3*(L-100)>2*(L+1)
    assert F(1,100)*L>100 and F(1,100)>F(1,L)
    assert F(1,2)*L/(F(L,100)+1)-1>=48
    assert 2**48-1>F(4000,3)
    assert 1+F(42,37)*F(5,3)<3*F(98,100)
    assert F(42,37)/(3+F(5,7))<F(31,100)
    assert F(1000,1001)>F(999,1000)
    assert F(L,10)*F(L,100)/(F(11*L,100)+1)>F(9*L,1000)
    assert 3+F(2*L,1000)<F(3*L,1000)
    assert 2**(L//2000)>3000*L
    assert F(1,5)/(1+F(4,15))**2>F(1,10)
    assert F(5,4)*(1+F(1,1000))<F(126,100)
    assert F(L,6000)>4 and F(L,90000)>2
    assert 2**(L//5)>8*10**9*L*L
    assert F(3,40)*2**(L//10)>100*L
    assert F(1,10)>F(1,L) and F(1,5)>F(2,L)
    assert F(1,6)+F(4,5)+F(1,1000)<F(99,100)
    assert F(1,10)/(F(31,10)+F(1,L))>F(1,32)
    assert F(64,65)+F(2,1000)<F(99,100)
    assert F(9,10)/100-F(1,250)==F(1,200)
    assert F(999,1000)**2*F(142,100)>F(140,100)
    q=F(1,100)
    assert 4/(1-q)+1/(1-q)**2<6
    # Fixed-t expansion, gamma expectation, and pole sum.
    assert 47*(47**2-1)//24==4324
    assert F(47**2-1,24)==92
    assert 4324*16**2<2*10**6
    assert 752**47<10**136
    assert 92*16**2+F(2,9)*16**6+1<10**7
    assert 92*8**2+F(5,18)*8**6<10**5
    assert 2*92*8+F(5,3)*8**5<10**5
    assert F(1,2)-F(2,9)==F(5,18)
    assert 512+512**2+4*512**3<10**9
    assert 2*10001**2+3<3*10**8
    assert F(5,100)*10**12>5*10**8+100
    assert F(1,30)*10**12>10**5
    assert F(18,64)-F(1,1000)>F(1,4)
    assert F(18,10)-F(1,1000)>F(179,100)
    assert exp_bounds(F(358,100))[0]>1+F(1001,30)
    assert exp_bounds(F(275,100))[0]>2
    assert 2**27>2002
    assert F(22,7)**2<10
    # Conservative seam bounds at sqrt(M)>=10^6; monotone thereafter.
    W=10**6
    assert F(W**2,1)/(F(W,3)+60)**2>F(89,10)
    assert F(W,1)/(F(W,3)+40)>F(29,10)
    assert 36*W/(F(W,3)+40)>100
    assert F(W,3)+40<F(34*W,100)
    assert F(972,W)<F(1,1000)
    assert F(1100,10**8)/F(9,100)<F(1,1000)
    assert F(999,1000)*F(89,10)>F(88,10)
    # Exact finite algebraic regression of the t=3 log coefficient identities.
    cases=0
    for d in range(1,129):
        M=3*d
        assert 6*sum(range(d))==F(M*M,3)-M
        assert F(18*sum(j*j for j in range(d)),M**3)==F(2,9)-F(1,M)+F(1,M*M)
        cases+=1
    print(f'PASS: exact effective-tangent and fixed-small-t bulk scalars; {cases} cubic identities')

if __name__=='__main__':
    main()
