"""Exact finite base and rational inequalities for the improved affine tail."""
from math import factorial
from fractions import Fraction as F

C=F(957,1000)
assert C**4>F(5,6)
assert C**200*F(7,4)**19>1
assert C**100*F(11,8)**7>F(4,5)**10
assert C**200*F(137,100)**9>F(5,6)**40
assert C*F(9,10)**2/(2*F(1,5)*F(11,10))>=F(7,4)
assert C*F(37,40)**2/(2*F(11,40)*F(43,40))>=F(11,8)
assert C*F(19,20)**2/(2*F(3,10)*F(21,20))>=F(137,100)
assert C*F(7,30)>=F(13,90)
assert all((C+2*u/3)*(C-u/3)>=1 for u in (F(1,2),F(1)))
U=[1]
V=[1]
near=far=0
for m in range(1,251):
    U=[U[0]]+[U[k]+m*U[k-1] for k in range(1,len(U))]+[m*U[-1]]
    V=[V[0]]+[V[k]+m*m*V[k-1] for k in range(1,len(V))]+[m*m*V[-1]]
    fac=factorial(m)
    for j in range(1,min(200,m)+1):
        k=m-j
        if k==(j+3)//4:
            assert factorial(j)*V[k]*1000**j<=fac*U[k]*957**j,(m,j)
            far+=1
        if k>=(j+3)//4:
            continue
        n=(j+9)//10
        den=factorial(j+n)
        lhs=V[k]*den*1000**(j+n)
        rhs=fac*sum(U[k+l]*957**(j+l)*1000**(n-l)*(den//factorial(j+l))
                    for l in range(n+1))
        assert rhs>=lhs,(m,j)
        near+=1
assert (near,far)==(5100,200)
print("PASS: 5100 exact finite base inequalities, 200 redundant boundary checks, rational constants")
