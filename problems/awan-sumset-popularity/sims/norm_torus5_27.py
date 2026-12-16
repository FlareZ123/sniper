#!/usr/bin/env python3
"""Fixed-5 norm torus row certificate; imports only the companion checker."""
from norm_torus27 import CERT, chi, f
from math import comb, gcd, isqrt, prod

EXTRA = {29: [2, {2: 2, 7: 1}], 31: [3, {2: 1, 3: 1, 5: 1}], 37: [2, {2: 2, 3: 2}], 47: [5, {2: 1, 23: 1}], 59: [2, {2: 1, 29: 1}], 61: [2, {2: 2, 3: 1, 5: 1}], 79: [3, {2: 1, 3: 1, 13: 1}], 193: [5, {2: 6, 3: 1}], 233: [3, {2: 3, 29: 1}], 257: [3, {2: 8}], 313: [10, {2: 3, 3: 1, 13: 1}], 317: [2, {2: 2, 79: 1}], 367: [6, {2: 1, 3: 1, 61: 1}], 467: [2, {2: 1, 233: 1}], 1613: [3, {2: 2, 13: 1, 31: 1}], 5801: [3, {2: 3, 5: 2, 29: 1}], 12479: [23, {2: 1, 17: 1, 367: 1}], 16963: [2, {2: 1, 3: 1, 11: 1, 257: 1}], 99833: [3, {2: 3, 12479: 1}], 146639: [11, {2: 1, 157: 1, 467: 1}], 422551: [3, {2: 1, 3: 3, 5: 2, 313: 1}], 42089441: [3, {2: 5, 5: 1, 29: 1, 47: 1, 193: 1}], 86968951: [3, {2: 1, 3: 1, 5: 2, 31: 1, 59: 1, 317: 1}], 366661097417: [3, {2: 3, 17: 1, 31: 1, 86968951: 1}], 383058466001: [3, {2: 4, 5: 3, 7: 1, 1613: 1, 16963: 1}], 1528618047765967: [3, {2: 1, 3: 2, 5801: 1, 146639: 1, 99833: 1}], 73703847791083864873: [5, {2: 3, 3: 1, 7: 2, 41: 1, 1528618047765967: 1}]}

def check():
    proved={2}
    for p,(a,fs) in sorted((CERT|EXTRA).items()):
        assert set(fs)<=proved and prod(q**e for q,e in fs.items())==p-1
        assert pow(a,p-1,p)==1
        assert all(gcd(pow(a,(p-1)//q,p)-1,p)==1 for q in fs)
        proved.add(p)
    x,y=298635,265175;D=33588993133957490502
    M=12*D+1;L=32*M-25;E=L-25
    B=lambda a:comb(a+4,4)
    assert B((x-5)//2)+B((y-5)//2)==D and B(168498)<D<B(168499)
    assert f(x)+f(y)==E and M%25==L%25==E%25==0
    G=[42089441,383058466001];R=[7,73703847791083864873]
    ef={2:1,3:2,5:1,37:1,422551:1,366661097417:1}
    assert set(G+R+list(ef))<=proved
    assert prod(G)==M//25 and prod(R)==L//25 and prod(p**e for p,e in ef.items())==E//25
    assert len(set(G))==len(G) and len(set(R))==len(R)
    assert all(p%4==1 for p in G) and all(q%8 in (1,7) for q in R)
    assert isqrt(M)**2!=M and M//25%5!=0 and L//25%5!=0
    cols=[2]+G+R
    def row(p,mask):return sum(chi(q,p)<<j for j,q in enumerate(cols) if mask>>j&1)
    old=[row(p,24) for p in G]+[row(q,6) for q in R]+[row(c,31) for c,e in ef.items() if c!=2 and (c%4==1 or e%2)]
    new=[row(5,7),row(5,24)]
    assert old==[0,0,0,0,25,7,0,30] and new==[1,24]
    def ker(rows):return [w for w in range(32) if all((w&r).bit_count()%2==0 for r in rows)]
    a,b=ker(old),ker(old+new)
    assert {w&6 for w in a}=={0,2,4,6} and {w&24 for w in a}=={0,8,16,24}
    assert {w&6 for w in b}=={0,6} and {w&24 for w in b}=={0,24}
    # The normalized coefficients really are fixed at 5, independent of the pair.
    for u in range(1,50,2):
        for v in range(1,50,2):
            X,Y=5*u,5*v;S=X*X+Y*Y;T=X*X-Y*Y;P=X*Y
            assert (S-10)%40==0 and T%40==0 and (S-5)%5==P%5==0
            assert ((S-10)//40)%5==1 and (T//40)%5==0
            assert ((S-5)//5)%5==4 and (P//5)%5==0
    print('Lucas nodes',len(proved),'old/new kernels',len(a),len(b),'projections',[sorted({w&m for w in b}) for m in (6,24)])
    print('PASS: fixed-5 independent rows give exactly two ordered representations at D =',D)

if __name__=='__main__':check()
