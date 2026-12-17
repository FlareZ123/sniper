"""Literal integer checks for the long-chain interval-boundary dual witness."""
from fractions import Fraction as F
from itertools import product
import argparse


def support(radices):
    """Core starts with B, ends with A; both contain 0."""
    A,B=[0],[0]; step=1
    for k,r in enumerate(radices):
        if k%2: A=[step*j+i for j in range(r) for i in A]
        else: B=[step*j+i for j in range(r) for i in B]
        step*=r
    return A,B


def test_core(radices):
    assert len(radices)>=6 and len(radices)%2==0
    A,B=support(radices)
    A0,B0=support(radices[:-2]); m=len(A0); l=len(B0)
    c,b,d=radices[-3:]; k=m//c
    assert len(A)==m*d and len(B)==l*b and k>=1 and m>=4
    # The integer witness is 4*b times the analytic witness.
    def w(row,col):
        h,r=divmod(row,m); t,s=divmod(col,l)
        plus=(2*(m-r) if r<k else 1) if s==0 else 0
        minus=(2*(r+1) if r>=m-k else 1) if s==l-1 else 0
        return (2*(2*r-m+1)*((s==0)-(s==l-1))
                +b*(2*h-d+1)*((t==0)-(t==b-1))*(plus+minus))
    W=[[w(r,s) for s in range(len(B))] for r in range(len(A))]
    assert all(sum(row)==0 for row in W)
    assert all(sum(col)==0 for col in zip(*W))
    norm=F(sum(x*x for row in W for x in row),16*b*b)
    S=2*sum((m-r)**2 for r in range(k))+F(m-k,2)
    target=F(d*m*(m*m-1),6*b)+F(d*(d*d-1),6)*S
    assert norm==target
    assert norm<=F(4,5)*F(len(A)*(len(A)**2-1),6)
    cells={a+bb:(r,s) for r,a in enumerate(A) for s,bb in enumerate(B)}
    assert len(cells)==len(A)*len(B) and set(cells)==set(range(len(A)*len(B)))
    holes=set(range(max(A)+1))-set(A)
    for i in holes:
        hit=[cells[i+bb] for bb in B]
        assert len({s for r,s in hit})==len(B)
        z=sum(W[r][s] for r,s in hit)
        assert z>=4*b,(radices,i,z)
    return len(holes)


def decompose(A,B):
    """Recover alternating radices from the unique interval representation."""
    A,B=set(A),set(B)
    digits=[]; last=None
    while len(A)*len(B)>1:
        N=len(A)*len(B)
        side=0 if 1 in A else 1
        assert (1 in A) != (1 in B)
        assert last is None or side!=last
        X,Y=(A,B) if side==0 else (B,A)
        g=next(i for i in range(1,N+1) if i not in X)
        assert N%g==0 and g>=2
        assert all(y%g==0 for y in Y)
        Xq={x//g for x in X};Yq={y//g for y in Y}
        assert X=={g*x+r for x in Xq for r in range(g)}
        digits.append((side,g));last=side
        A,B=(Xq,Yq) if side==0 else (Yq,Xq)
    return digits


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--radix-max',type=int,default=3)
    parser.add_argument('--long-binary',type=int,default=10)
    args=parser.parse_args()
    cases=shifts=0
    # Exhaustive six-block cores; also asymmetric longer binary chains.
    for radices in product(range(2,args.radix_max+1),repeat=6):
        shifts+=test_core(radices);cases+=1
        A,B=support(radices)
        assert decompose(A,B)==[(1-j%2,r) for j,r in enumerate(radices)]
    for length in range(8,args.long_binary+1,2):
        for p in range(length+1):
            radices=tuple(3 if j==p else 2 for j in range(length))
            shifts+=test_core(radices);cases+=1
            A,B=support(radices)
            assert decompose(A,B)==[(1-j%2,r) for j,r in enumerate(radices)]
    print(f'PASS {cases} cores, {shifts} exact shift inequalities, all factorization round trips')

if __name__=='__main__':main()
