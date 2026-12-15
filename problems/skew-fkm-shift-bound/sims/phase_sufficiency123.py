"""Exact rational diagnostics for the near-critical phase proof.

These checks validate algebra and finite examples, not the analytic uniform
asymptotic estimates. The latter are proved in the accompanying manuscript.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod

PERMS=list(permutations(range(4)))
q=(2,1,1,0)
def sign(p):
    return (-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
def det(M):
    return sum(sign(p)*prod(M[i][p[i]] for i in range(4)) for p in PERMS)

types=[tuple(sorted(q[i]-q[p[i]] for i in range(4))) for p in PERMS]
assert types.count((0,0,0,0))==2
assert set(types)-{(0,0,0,0)}=={(-2,0,0,2),(-2,0,1,1),(-1,-1,0,2),(-1,-1,1,1),(-1,0,0,1)}
assert [p for p in PERMS if sum(i<=p[i] for i in range(4))==1]==[(3,0,1,2)]

# Central pair at exact rational endpoint radii, including w<0 and w>1.
for d,m,c in [(4,14,1),(9,145,2),(13,100,3)]:
    C=m+c
    for w in [Q(-1,3),Q(0),Q(1,7),Q(1),Q(3,2),Q(7)]:
        def entry(i,j):
            L=m+d*(q[i]-q[j])
            return Q(prod(C-h+h*w for h in range(i-j,L)),factorial(L-i+j))
        M=[[entry(i,j) for j in range(4)] for i in range(4)]
        central=prod(M[i][i] for i in range(4))-M[0][0]*M[1][2]*M[2][1]*M[3][3]
        B=Q(c+m*w,(m+1)*C)*prod(C-h+h*w for h in range(m))**4/factorial(m)**4
        assert central==B

# k=2 limiting Schur complement at positive integral t.
# Negative gamma shifts give the finite falling products, including zeros.
for t in range(1,65):
    a=Q(t-1);b=Q(1,t);c=Q(2*(t-2),3);e=Q(1,2*(t+1))
    p=(t-1)*Q(3,2)**(t-2);q0=Q(1,2)**t/t
    z=(t-1)*(t-2)*(t-3)*Q(2)**(t-4)
    M=[[Q(1),p,p*c,z],[q0,Q(1),a,p*c],[q0*e,b,Q(1),p],[Q(0),q0*e,q0,Q(1)]]
    D=Q(t+8,6);U=Q(-t*t+t-16,9);L=-Q(t*t+3*t+4,4*(t+1)**2)
    assert D==1+t*(c-a)*(e-b)
    assert U==2*c-a-t*b*(c-a)**2
    assert L==2*e-b-t*a*(e-b)**2
    assert D*D-U*L==Q(t*(2*t+5)**2,9*(t+1)**2)
    T=1-2*D*p*q0+(D*D-U*L)*(p*q0)**2+L*z*q0*q0
    assert det(M)==T/t and T>=Q(9,32)
print("24 displacement/zero checks, 18 central pairs, 64 Schur determinants: PASS")
