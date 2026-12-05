#!/usr/bin/env python3
"""Exact arithmetic companions to the parity/spectral covering proof."""
from itertools import product
from math import comb

def energy_margin(n, m):
    N = 1 << n
    E = (n+1)*m - 2*N
    return N*((3*n-1)*E-(n+1)*m)-2*(E*E-m*m)

def profiles(m, c):
    for t in (0,1):
        for z in range(37):
            for x in range(85):
                y=m-c-x-z-t
                if not 0 <= y <= 126: continue
                v=(c,x,y,z,t)
                g=(c-2,8*c+3*x-72,6*x+5*y-252,
                   4*y+7*z-168,2*z+9*t-18)
                if min(g)<0: continue
                if all(sum(v[i] for i in range(5) if mask>>i&1)
                       <= 3*sum(g[j] for j in range(5)
                                if mask>>j&1 or (j>0 and mask>>(j-1)&1))
                       for mask in range(1,32)):
                    yield v

def verify():
    expected={10:193,12:649,14:2239,16:7876,18:28120,
              20:101573,22:370382,24:1361241}
    for n,L in expected.items():
        assert energy_margin(n,L-1)<0<=energy_margin(n,L)
        print(n,L,energy_margin(n,L-1))
    K=lambda j,d:sum((-1)**i*comb(d,i)*comb(9-d,j-i)
                     for i in range(max(0,j-9+d),min(j,d)+1))
    for i in range(5):
        assert 8*(9*(i==0)+2*(i==1)) == 3+24*(i==0)+K(1,2*i)+K(2,2*i)-16*(i==4)
    assert min(4*(t+comb(t,2)+comb(9-t,2)) for t in range(1,10,2))==84
    for M,counts,cap in [(62,[89,85,66,49,24,11,0,0],7),
                         (63,[130,126,105,87,57,28,11,0],8)]:
        rows=[list(profiles(M,c)) for c in range(2,10)]
        assert [len(row) for row in rows]==counts
        assert all(v[-1]==1 for v in rows[cap-2])
        print('profiles',M,counts,'top multiplicity implies antipodal code')
    hs=[]
    for a,b,c,d,e in product(range(47),range(24),range(16),range(12),range(10)):
        if a+2*b+3*c+4*d+5*e!=46:continue
        if a+4*b+9*c+16*d+25*e<90:continue
        if 3*a+5*c+7*e<62:continue
        hs.append((a,b,c,d,e))
    assert min(c+d+e for a,b,c,d,e in hs)==2
    print('size-62 possible excess histograms:',len(hs))
    print('PASS: exact parity/spectral arithmetic')

if __name__=='__main__':verify()
