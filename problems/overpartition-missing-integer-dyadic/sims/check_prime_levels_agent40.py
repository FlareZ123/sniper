#!/usr/bin/env python3
"""Exact scalar parity periods and primitive odd-order components.
Run next to the level-165 and level-2145 checkers. All computations exact.
"""
from math import gcd
import numpy as np
import check_level2145_agent40 as L

START=12
# level, odd prime modulus, extra odd period factor, primitive root
CASES=((157,31,1,3),(331,127,3,3))

def poly_divmod(f,g):
    assert g
    q=0
    while f.bit_length()>=g.bit_length():
        k=f.bit_length()-g.bit_length()
        f^=g<<k;q^=1<<k
    return q,f

def mod(f,g):
    return poly_divmod(f,g)[1]

def mul(f,g):
    h=0
    while g:
        if g&1:h^=f
        f<<=1;g>>=1
    return h

def pgcd(f,g):
    while g:f,g=g,mod(f,g)
    return f

def cyclotomic(m):
    assert m%2
    f=(1<<m)|1
    for d in range(1,m):
        if m%d==0:
            f,r=poly_divmod(f,cyclotomic(d));assert not r
    return f

def certify(level,r,c,g):
    # The full homology Hecke trace includes the 1-dimensional cusp part.
    L.PRIMES=(level,)
    s=L.Symbols(level);H=s.matrix;n=H.shape[0];P=2*r*c
    x=2*np.eye(n,dtype=np.int64)%8;y=H.toarray()%8
    tr=[]
    assert s.cusps==2 and 7*n<2**63
    for t in range(START+P+2*n):
        v=(int(x.trace())-(1+pow(2,t,8)))%8
        assert v%2==0
        tr.append(v//2)
        x,y=y,(H@y-2*x)%8
    # 2n consecutive equalities of full traces (mod 8) imply all later
    # equalities by Cayley-Hamilton of [[H,-2I],[I,0]]. Cusp term constant.
    assert tr[START:START+2*n]==tr[START+P:START+P+2*n]
    f={}
    for t in range(START+1,START+P,2):
        if t%c:continue
        v=(pow(2,t,4)-2+tr[1]-tr[t]+2*int(pow(-7%level,(level-1)//2,level)==1))%4
        assert v%2==0
        assert t%r not in f
        f[t%r]=v//2
    assert len(f)==r
    powers=[pow(g,j,r) for j in range(r-1)]
    assert len(set(powers))==r-1 and pow(g,r-1,r)==1
    m=(r-1)//2
    phi=cyclotomic(m);phi2=mul(phi,phi)
    F=sum(f[a]<<j for j,a in enumerate(powers))
    R=mod(F,phi)
    assert R!=0
    # This verifies every possible nonsign residue is a unit modulo phi^2.
    for j in range(1,r-1):
        D=1|(1<<j)
        if j==m:
            assert mod(D,phi)==0 and mod(D,phi2)!=0
            assert mod(mul(F,D),phi2)!=0
        else:
            assert pgcd(D,phi2)==1
    assert mod((1<<(r-1))-1,phi2)==0 # constant function
    print('level',level,'relative dimension',n,'genus',s.genus,'period',P,'primitive root',g)
    print('scalar slice', ''.join(str(f[a]) for a in range(r)))
    print('Phi',m,hex(phi),'remainder',hex(R),'sign component',hex(mod(mul(F,1|(1<<m)),phi2)))
    return f

if __name__=='__main__':
    for case in CASES:certify(*case)
    print('PASS: exact recurrence and all multiplicative shift residues; primitive component survives arbitrary products of nonsign directions and one sign direction.')
