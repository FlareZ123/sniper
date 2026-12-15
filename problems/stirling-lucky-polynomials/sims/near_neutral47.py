"""Exact scalar gates for the near-neutral cover and adaptive fair-fiber proof."""
from fractions import Fraction as F
from itertools import product

def cover_gates():
    ncheck=0
    for m in range(32,257):
        for n in (m+1, 2*m, 3*m, 4*m):
            for d in (F(1,100),F(1,1000),F(1,10000)):
                h=3*d*n/(m+2)**2
                assert F(5,2)*d <= m*h <= 12*d
                assert 0 < h <= F(3,800)
                assert 1/(1+h) >= F(99,100)
                assert 1/(1-h) <= F(5,4)
                assert 2/(1-2*h) <= F(5,2)
                assert m*h*F(99,100)>=d+F(101,100)*F(5,4)*h
                assert m*(1-2*m*h)*h*F(99,100)>=d+F(5,4)*h
                assert F(100,99)/(1-2*m*h)<F(4,3)
                assert h+F(10,3)*h/(2*m+1)<=3*d*n/(m+1)**2
                ncheck+=1
    return ncheck

def fair_gates():
    rho=F(1,2**20); alpha=F(1,2**30); beta=F(1,2**32)
    assert rho<F(2,3)**2*F(3,1280)*F(3,2560)
    assert rho/640>=alpha and rho/2560>=beta
    checks=0
    for n in range(1024,12000):
        r=n//4; d=n-r
        assert r>=n*F(1,5)
        assert F(4,3)*F(2*r-1,2*n-1)<=F(1,3)
        lo=d+(r+7)//8; hi=n-4
        evens=hi//2-(lo-1)//2
        assert evens>=F(7,16)*r-3
        assert evens-F(3,8)*r>=F(r,32)
        top=r//8-(r+15)//16+1; mid=r//32
        assert top>=F(r,32) and mid>=F(r,64)
        assert F(3,4)*F(top,2*n-1)>=F(3,1280)
        assert F(3,4)*F(mid,2*n-1)>=F(3,2560)
        assert 1+mid<(r+15)//16+1
        checks+=1
    return checks

def excursion_gate():
    checked=0
    for r in range(1,17):
        for seq in product((0,1), repeat=r):
            for parity in (0,1):
                x=0; pos=0
                for i,b in enumerate(seq):
                    if (i+parity)%2==0 and x:pos+=1
                    x=max(0,x+(1 if b else -1))
                assert pos<=sum(seq)
                checked+=1
    return checked

def fourier_gates():
    log2lo=F(56,81); log2hi=log2lo+F(1,540)
    assert F(1,16)<=3*log2lo-2<=3*log2hi-2<=F(1,8)
    assert F(3,4)<F(7,8)**2
    assert F(3,16)*2/10>F(1,80)
    assert F(100,99)*F(25,19)<F(4,3)
    assert F(99,100)*F(3,4)*F(5,2)>F(3,2)
    return 5

if __name__=='__main__':
    print('near-neutral exact gates',cover_gates(),fair_gates(),excursion_gate(),fourier_gates())
    print('PASS')
