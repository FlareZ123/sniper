"""Exact rank-four Eisenstein cusp group and tail-constant certificate.
Only Python standard library. Bounds |a_i|,|b_i| <= 2 follow from
(B^-1)_ii = 2 or 4 and x^T B x=2; the proof supplies the bridge.
"""
from itertools import product
from fractions import Fraction
from math import comb

# Negative of the real Gram matrix of a four-block chain.
B = ((2,1,-1,-1,0,0,0,0), (1,2,0,-1,0,0,0,0),
     (-1,0,2,1,-1,-1,0,0), (-1,-1,1,2,0,-1,0,0),
     (0,0,-1,0,2,1,-1,-1), (0,0,-1,-1,1,2,0,-1),
     (0,0,0,0,-1,0,2,1), (0,0,0,0,-1,-1,1,2))

def matvec(x):
    return tuple(sum(a*b for a,b in zip(row,x)) for row in B)

def q(x):
    # Quadratic polynomial directly in Eisenstein coordinates.
    return (sum(x[i]*x[i]+x[i]*x[i+1]+x[i+1]*x[i+1] for i in range(0,8,2))
            - sum(x[i]*x[i+2]+x[i]*x[i+3]+x[i+1]*x[i+3] for i in range(0,6,2)))

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def zeta(x):
    return tuple(y for i in range(0,8,2) for y in (-x[i+1],x[i]+x[i+1]))

def invert(A):
    n=len(A)
    W=[[Fraction(x) for x in row]+[Fraction(i==j) for j in range(n)] for i,row in enumerate(A)]
    det=Fraction(1)
    for i in range(n):
        j=next(j for j in range(i,n) if W[j][i])
        if j!=i:
            W[i],W[j]=W[j],W[i]
            det=-det
        p=W[i][i]; det*=p
        W[i]=[x/p for x in W[i]]
        for j in range(n):
            if j!=i:
                c=W[j][i]; W[j]=[x-c*y for x,y in zip(W[j],W[i])]
    return det,[row[n:] for row in W]

def main():
    det, inv=invert(B)
    assert det==1
    assert [inv[i][i] for i in range(8)]==[2,2,4,4,4,4,2,2]
    roots=[x for x in product(range(-2,3),repeat=8) if q(x)==1]
    assert len(roots)==240
    BR=[matvec(x) for x in roots]; BZ=[matvec(zeta(x)) for x in roots]
    zero=[]; nextroot=[]
    for x in roots:
        zm=nm=0
        for i,(by,bzy) in enumerate(zip(BR,BZ)):
            r=dot(x,by); s=dot(x,bzy)
            h=(r+s,r-2*s) # h=x0+x1*zeta, B=(2/3)Re h
            if h==(0,0): zm|=1<<i
            if h==(-1,-1): nm|=1<<i
        zero.append(zm); nextroot.append(nm)
    def bits(mask):
        while mask:
            lsb=mask&-mask; yield lsb.bit_length()-1; mask-=lsb
    counts=[]
    for i in range(len(roots)):
        c=0
        for j in bits(nextroot[i]):
            for k in bits(nextroot[j]&zero[i]):
                c+=(nextroot[k]&zero[i]&zero[j]).bit_count()
        counts.append(c)
    assert set(counts)=={648}
    U4=sum(counts)
    assert U4==155520
    U8=2*U4**2
    assert U8==48372940800
    A=Fraction(809,2**15*3**13*25)
    S=sum(Fraction(comb(8,j),3**j*(2*j+1)) for j in range(9))
    C=Fraction(2*3**6,U8)*S/A
    assert C==Fraction(280166400,1966679)
    assert C/190==Fraction(1474560,1966679)
    print('det=1; inverse diagonal 2,2,4,4,4,4,2,2; 240 roots')
    print('648 ordered Gram completions for every first root; U4=',U4,'U8=',U8)
    print('diameter coefficient times zeta(10):',C)
    print('pair-distance coefficient times zeta(10):',C/190)
if __name__=='__main__': main()
