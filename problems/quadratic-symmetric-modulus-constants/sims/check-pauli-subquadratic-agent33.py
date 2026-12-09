"""Exact polynomial identities in the Pauli subquadratic support proof."""
import sympy as S
r,l,s,k,a,b=S.symbols('r l s k a b',real=True)
# s^2=1-r^2, l=|h|, k=component of second row along h.
w=a+b*r*l; g=b+a*r*l
u=a*r+b*l; v=b*s*k; f=a*l+b*r
M=S.Matrix([[a*a*s*s*(1-l*l)+u*u-g*g,-f*a*s*k+u*v],[-f*a*s*k+u*v,f*f+v*v-g*g]])
reduce=lambda z:S.rem(S.expand(z),s*s-(1-r*r),s).expand()
N=S.Matrix([[(1-l*l)*(a*a-b*b),-s*k*l*(a*a-b*b)],[-s*k*l*(a*a-b*b),s*s*(a*a*l*l-b*b*(1-k*k))]])
assert all(reduce(x)==0 for x in M-N)
assert reduce(M.det()-(a*a-b*b)*s*s*(1-l*l-k*k)*(a*a*l*l-b*b))==0
assert reduce(w*w-u*u-v*v-s*s*(a*a-b*b*(l*l+k*k)))==0
assert all(reduce(x)==0 for x in S.Matrix([w*u-g*f,w*v-g*a*s*k])-N*S.Matrix([r,0]))
assert reduce(f*f+a*a*s*s*(1-l*l)-w*w+r*r*N[0,0])==0
print('PASS: all Pauli quadratic matrix, determinant, stationary-point and constant identities')
