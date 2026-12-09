#!/usr/bin/env python3
"""Independent exact reverse-chromatic convolution certificates."""
from fractions import Fraction
from math import comb
from hashlib import sha256


def mul(a,b,cap=None):
    n=len(a)+len(b)-1
    if cap is not None:n=min(n,cap+1)
    c=[0]*n
    for i,x in enumerate(a[:n]):
        if x:
            for j,y in enumerate(b[:n-i]):c[i+j]+=x*y
    return c


def power(a,m,cap=None):
    # Binary exact polynomial exponentiation, not the author's derivative recurrence.
    b=[1]
    while m:
        if m&1:b=mul(b,a,cap)
        m//=2
        if m:a=mul(a,a,cap)
    return b


def cycle(l):
    return [l-1]+[comb(l,j+1) for j in range(1,l)]


def clique(k):
    a=[1]
    for j in range(1,k):a=mul(a,[j,1])
    return a


def theta(l,h):
    """h internally disjoint length-l paths, common endpoints, l>=2."""
    d=[comb(l,j+1) for j in range(l)];s=d[:];s[0]-=1
    a=mul([1,1],power(d,h));b=power(s,h)
    for j,x in enumerate(b):a[j]-=x
    assert all(x>0 for x in a)
    return a


def div1x(a):
    # Exact chromatic edge-sum factor removal.
    b=[a[0]]
    for x in a[1:-1]:b.append(x-b[-1])
    assert b[-1]==a[-1] and min(b)>0
    assert mul(b,[1,1])==a
    return b


def combine(blocks):
    N=sum((len(a)-1)*m for a,m in blocks)
    A1=1;mean_def=Fraction(0)
    for a,m in blocks:
        total=sum(a);A1*=total**m;mean_def+=m*Fraction(sum(j*c for j,c in enumerate(a)),total)
    p=1-mean_def/N
    return N,A1,p


def exact_witness(blocks,j,verbose=True):
    N,A1,p=combine(blocks);u,v=p.numerator,p.denominator
    c=[1]
    for a,m in blocks:c=mul(c,power(a,m,j+1),j+1)
    M=[];V=v**N
    for t in (j-1,j,j+1):
        M.append(c[t]*V+comb(N,t)*u**(N-t)*(v-u)**t*A1)
    left=M[0]*M[2];right=M[1]**2;delta=left-right
    if verbose:
        print('N',N,'order',N+1,'deficiency',j,'edge index',N-j,'p bits',u.bit_length(),v.bit_length(),flush=True)
        print('sign', (delta>0)-(delta<0),'relative',(delta >> max(0,right.bit_length()-60))/(right >> max(0,right.bit_length()-60)), 'bits', [x.bit_length() for x in M], 'difference bits',abs(delta).bit_length(), 'digest',sha256(str(delta.bit_length()).encode()+delta.to_bytes((abs(delta).bit_length()+8)//8,'big',signed=True)).hexdigest(),flush=True)
    return delta


def analytic_check():
    from itertools import zip_longest
    A=mul(cycle(4)[::-1],clique(3)[::-1]);assert A==[1,7,20,29,21,6]
    assert sum(A)==84 and sum(i*a for i,a in enumerate(A))==248
    Q=power([43,62],5)
    lhs=[105**5*a-84*b for a,b in zip(A,Q)]
    C=[-19719353,-54397341,-19141509,18012578]
    assert lhs==[-21*a for a in mul([1,-2,1],C)]
    def evaluate(a,x):return sum(c*x**i for i,c in enumerate(a))
    L=Fraction(12,5);U=Fraction(5,2)
    assert evaluate(C,L)<0<evaluate(C,U)
    der=3*C[3]*L**2+2*C[2]*U+C[1];assert der>0
    delta=21*L*(L-1)**2*der/(105**5*evaluate(A,U))
    assert delta>Fraction(1,2000)
    print('analytic block exact lower bound',delta,flush=True)
    # Alternative Hoeffding argument: at equal-weight crossing, windows of radius
    # d/4 capture >=1-e, e=2 exp(-m delta^2/(8 r^2)); the author's Chebyshev bound
    # is also valid and yields their stated 10^10 threshold.
    assert Fraction(4*25*2000**2,10**10)==Fraction(1,25)


if __name__=='__main__':
    analytic_check()
    assert exact_witness([(cycle(77),50),(clique(14),50)],164)>0
    assert exact_witness([(cycle(45),48),(clique(40),12)],72)>0
    print('PASS',flush=True)
    assert exact_witness([(theta(31,6),7),(clique(283),1)],42)>0
    print('THETA PASS',flush=True)
    assert exact_witness([(div1x(theta(27,4)),12),(clique(294),1)],40)>0
    print("EDGE-SUM PASS",flush=True)
