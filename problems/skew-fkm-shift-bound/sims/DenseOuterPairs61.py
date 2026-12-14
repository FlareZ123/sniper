#!/usr/bin/env python3
"""Dense outer-pair four-row theorem, exact coefficient/mass certificates."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial, prod
from DenseFour61 import blocks
from DenseFourComplete61 import mul, factors, carry


def shape(m,x,y,z):
    xx=(x,y,z); width=lambda i,j:(j-i)*m-sum(xx[i:j-1])
    words,M={},{}
    for C in range(8):
        bs=blocks(C)
        hs=[width(i,j) for i,j in bs]+[xx[i] for i in range(3) if not C>>i&1]
        fs=[width(i,j)+j-i-1 for i,j in bs]+[xx[i]-1 for i in range(3) if not C>>i&1]
        assert sum(fs)==4*m
        words[C]=hs;M[C]=factorial(4*m)//prod(factorial(f) for f in fs)
    return words,M


def quotient(m,x,z,t,s0,s1):
    words,M=shape(m,x,1,z);common=factors([m,x,z]);d=3*m-x-z+2
    p=[0]*(d+1)
    for C in range(8):
        fs=factors(words[C]);assert all(fs[h]>=a for h,a in common.items());fs.subtract(common)
        pol=[M[C]*t**C.bit_count()]
        for h,a in fs.items():
            for _ in range(a):pol=mul(pol,[t+h*s0,h*s1])
        for i,j in blocks(C):
            for h in range(1,j-i):pol=mul(pol,[h*s0-t,h*s1])
        assert len(pol)==d+1-C.bit_count()
        for j,v in enumerate(pol):p[j]+=v
    return p


def literal(m,x,y,z,t):
    xx=(x,y,z);la=[0]*4;me=[0]*4;la[3]=m
    for i in range(2,-1,-1):me[i]=la[i+1]-xx[i];la[i]=me[i]+m
    mat=[]
    for i in range(4):
        row=[]
        for j in range(4):
            b=la[i]-me[j]-i+j;a=t+la[i]-me[j]-1
            row.append(comb(a,b) if 0<=b<=a else 0)
        mat.append(row)
    return factorial(4*m)*sum((-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))*prod(mat[i][p[i]] for i in range(4)) for p in permutations(range(4)))


def small(m,x,z):
    A=4*m-x-z-2;d=3*m-x-z+2
    c=quotient(m,x,z,1,-1,1);a,ok=carry(c,A)
    for t in (2,4):
        v=sum(v*t**(d-b-j)*(t+1)**b*(t+A)**j for (b,j),v in a.items())
        common=prod(prod(range(t+1,t+h)) for h in (m,x,z))
        assert t*common*v==literal(m,x,1,z,t),(m,x,z,t)
    return ok


def scalar_checks():
    # p=24 large roots, A>=78. Check the coefficient inequalities
    # at A=78; dividing by A powers gives nondecreasing lower bounds.
    A=78;p=24
    roots=[F(A,i)-1 for i in range(1,p+1)]
    e=[F(1)]
    for r in roots:e=mul(e,[r,1]) # ascending coefficients; roots product e[0]
    h=F(3**p,e[0]);assert A*A*h<F(1,1000)
    assert all(F(29,100*A)*e[j-1]>=comb(p,j)*3**(p-j) for j in range(1,p+1))
    assert all(F(1,5*A*A)*e[j-2]>=comb(p,j)*3**(p-j) for j in range(2,p+1))
    # Normalized constant, linear and quadratic kernel budgets.
    assert F(40,158)<F(127,500)
    assert F(40,79)**4<F(33,500)
    assert F(A+1,A)*F(127,500)+F(A+3,A)**3*F(33,500)<F(17,50)
    assert F(40**3,79*80*81)<F(63,500)
    assert (3+F(4,A))*F(126,500)-F(1,4)<F(13,25)
    assert F(80*82,16*79*81)<F(129,2000)
    assert (3+F(18,A))*F(129,2000)<F(21,100)
    assert F(9,16)/(1+F(3,160))>F(27,50)
    assert F(38,41)>F(9,10)
    assert F(81,100)-F(17,50)/1000>F(4,5)
    assert 2*F(9,10)*F(27,50)-8*F(17,50)/1000-F(13,25)/(1000*A)>F(9,10)
    assert F(79,100)*F(27,50)**2-F(17,50)*F(1,5)-F(13,25)*F(29,100)>F(1,100)
    # Mass tail, m>=40: 10^m >= 3200*m^4*(4m+1)^3.
    assert 10**40>=3200*40**4*161**3 and F(41,40)**7<10


if __name__=='__main__':
    scalar_checks();print('PASS exact scalar comparisons',flush=True)
    good=0;bad=[]
    for m in range(3,40):
        for x in range((2*m+2)//3,m+1):
            for z in range(x,m+1): # symmetry: reflect rows
                if small(m,x,z):good+=1
                else:bad.append((m,x,z))
    print('small symmetric cases',good,'fail',bad,flush=True)
    assert good==1467 and not bad
    # The unique dense m=2 case has sharp repaired cap 3, not width-1=2.
    c=quotient(2,2,2,1,-1,1)
    assert quotient(2,2,2,2,-1,1)[1]==-672
    a,ok=carry(c,3);assert ok
    for t in (2,4):
        v=sum(v*t**(4-b-j)*(t+1)**b*(t+3)**j for (b,j),v in a.items())
        assert t*(t+1)**3*v==literal(2,2,1,2,t)
    print('PASS exceptional m=2 sharp cap 3; cap 2 endpoint coefficient -672',flush=True)
    checks=0
    for m in (40,41,60,100):
        for x,z in ((m,m),((2*m+2)//3,m),((2*m+2)//3,(2*m+2)//3)):
            A=4*m-x-z-2;d=3*m-x-z+2
            f=quotient(m,x,z,A,-1,1)
            N=factorial(4*m)//factorial(m)**4;mu=factorial(m-1)**3//(factorial(x-1)*factorial(z-1))
            assert all(100*v>=N*mu*A for v in f[:-1]) and f[-1]>=0
            assert all(v>=d*(A-1)*A**d for v in f[:-1]);checks+=len(f)
    print('PASS analytic endpoint coefficients',checks,flush=True)
