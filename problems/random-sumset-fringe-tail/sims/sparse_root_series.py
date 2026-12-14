"""Independent sparse-density coefficient algorithm, using exact dominant-root telescoping.
All series operations use rational arithmetic. The analytic tail bound is in the proof.
Usage: python sparse_root_series.py [largest Laurent exponent]
"""
from fractions import Fraction as F
import sys


class Ring:
    def __init__(self,D): self.D=D
    def c(self,x): return [F(x)]+[F(0)]*self.D
    def add(self,a,b): return [x+y for x,y in zip(a,b)]
    def sub(self,a,b): return [x-y for x,y in zip(a,b)]
    def scale(self,a,s): return [x*s for x in a]
    def mul(self,a,b):
        c=self.c(0)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b[:self.D+1-i]):
                    if y: c[i+j]+=x*y
        return c
    def inv(self,a):
        assert a[0]!=0
        c=self.c(1/a[0])
        for n in range(1,self.D+1):
            c[n]=-sum(a[i]*c[n-i] for i in range(1,n+1))/a[0]
        return c
    def div(self,a,b): return self.mul(a,self.inv(b))
    def pow(self,a,n):
        assert n>=0
        b=self.c(1)
        while n:
            if n&1: b=self.mul(b,a)
            n//=2
            if n: a=self.mul(a,a)
        return b
    def drop2(self,a):
        assert a[:2]==[0,0]
        return a[2:]+[F(0),F(0)]
    def sqrt1(self,a):
        assert a[0]==1
        c=self.c(1)
        for n in range(1,self.D+1):
            c[n]=(a[n]-sum(c[i]*c[n-i] for i in range(1,n)))/2
        assert self.mul(c,c)==a
        return c


def coefficients(M, cross=False):
    assert M>=-2
    K=(M+4)//2 if cross else M+3
    D=M+6
    R=Ring(D)
    one=R.c(1)
    p=R.c(0); p[1]=F(1)
    q=R.sub(one,p)
    pq=R.mul(p,q)
    # Path polynomials A_n.
    A=[one,one]
    for _ in range(2,2*K+3):
        A.append(R.add(R.mul(q,A[-1]),R.mul(pq,A[-2])))
    disc=R.add(R.mul(q,q),R.scale(pq,4))
    root=R.sqrt1(disc)
    lam=R.scale(R.add(q,root),F(1,2))
    mu=R.scale(R.sub(q,root),F(1,2))
    U=R.div(R.sub(one,mu),root)
    V=R.sub(one,U)
    assert R.add(R.mul(U,lam),R.mul(V,mu))==one
    assert R.sub(R.sub(R.mul(lam,lam),R.mul(q,lam)),pq)==R.c(0)
    # Compute p^4 T_k with unit denominators.
    ans=R.c(0)
    for k in range(1,K+1):
        num=A[2*k] if cross else R.mul(R.add(one,R.mul(q,A[k])),R.add(R.mul(q,A[k-1]),A[2*k]))
        den=R.mul(R.drop2(R.sub(one,A[2*k])),R.drop2(R.sub(one,A[2*k+2])))
        ans=R.add(ans,R.div(num,den))
    # F(lam^(K+1)), with both double poles cancelled by p^4.
    z=R.pow(lam,K+1)
    z2=R.mul(z,z)
    l2=R.mul(lam,lam)
    top1=R.div(R.mul(R.mul(U,q),z),R.mul(lam,R.drop2(R.sub(one,lam))))
    top2=R.div(R.mul(R.mul(U,R.add(one,R.div(R.mul(R.mul(q,q),U),lam))),z2),
               R.drop2(R.sub(one,l2)))
    if cross:
        top1=R.c(0)
        top2=R.div(R.mul(U,z2),R.drop2(R.sub(one,l2)))
    tail=R.div(R.add(top1,top2),R.drop2(R.sub(one,R.mul(U,z2))))
    ans=R.scale(R.add(ans,tail),2)
    # subtract p^4 E[Y]=2p^2-p^3-p^4
    if cross:
        ans[2]-=1; ans[4]+=1
    else:
        ans[2]-=2; ans[3]+=1; ans[4]+=1
    return {i-4:ans[i] for i in range(M+5)}


def replay(M):
    expected={-4:F(4),-3:F(0),-2:F(-6),-1:F(14,15),0:F(1871,1575),
              1:F(-58727,330750),2:F(44557207,382016250),
              3:F(-6549935644561,34415843962500),
              4:F(162991956665620366,387565422822703125)}
    ans=coefficients(M)
    for k,v in expected.items():
        if k<=M: assert ans[k]==v,(k,ans[k],v)
    for m in (-2,0,2,4,8):
        if m<M: assert coefficients(m)=={k:v for k,v in ans.items() if k<=m}
    for k,v in ans.items(): print(k,v)
    print('Exact coefficient and overlapping-order checks passed.')
    print('Cross-fringe second moment:')
    ans=coefficients(M,cross=True)
    for m in (-2,0,2,4,8):
        if m<M: assert coefficients(m,cross=True)=={k:v for k,v in ans.items() if k<=m}
    for k,v in ans.items(): print(k,v)

if __name__=='__main__':
    replay(int(sys.argv[1]) if len(sys.argv)>1 else 8)
