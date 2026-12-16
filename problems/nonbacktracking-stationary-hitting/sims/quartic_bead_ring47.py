"""Exact small-ring checks of the all-root J0 formula, not an exhaustion proof."""
from fractions import Fraction as F
import sympy as S

def ring(lengths):
    r=len(lengths)
    v=[(i,j) for i in range(r) for j in range(5)]
    e=[((i,j),(i,h)) for i in range(r) for j in range(5) for h in range(j+1,5) if (j,h)!=(0,1)]
    for i,l in enumerate(lengths):
        path=[(i,1)]+[(i,5+j) for j in range(l-1)]+[((i+1)%r,0)]
        v+=path[1:-1]
        e+=list(zip(path,path[1:]))
    return v,e

def check(lengths):
    v,e=ring(lengths); n=len(v); r=len(lengths); k=sum(lengths)-r
    idx={x:i for i,x in enumerate(v)}
    M=S.zeros(n)
    E=[]
    for x,y in e:
        i,j=idx[x],idx[y]; E.append((i,j))
        M[i,i]+=1; M[j,j]+=1; M[i,j]-=1; M[j,i]-=1
    assert all(M[i,i] in (2,4) for i in range(n))
    Q=S.zeros(n); Q[1:,1:]=M[1:,1:].inv()
    R=lambda i,j: Q[i,i]+Q[j,j]-2*Q[i,j]
    u=5*r+3*k
    expr=F(388*r,225)+F(2*k,3)-1+F(12*r*u+29*r+27*k,9*u*u)
    for x in range(n):
        result=0
        for i,j in E:
            h=(R(i,j)+R(x,i)-R(x,j))/2
            h2=(R(i,j)+R(x,j)-R(x,i))/2
            result+=h*h+h2*h2
        assert result==S.Rational(expr.numerator,expr.denominator),(lengths,x,result,expr)
    if k>=1:
        A=F(223,588)*(n-1)+F(191,588)*(k-2)
        assert expr<=A-F(n-1,1000)
    return n

if __name__=='__main__':
    cases=[(1,1),(1,2),(1,3),(2,2),(1,4),(2,3),(3,3),(1,1,1),(1,1,2),(1,2,4),(2,2,2),(1,1,1,1),(1,2,1,3)]
    roots=sum(check(c) for c in cases)
    print(f'PASS: {len(cases)} exact grounded inverses, {roots} point roots; exact formula and ported affine margins.')
