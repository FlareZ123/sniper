"""Exact symbolic checks for the all-order three-pair rigidity proof.

Requires SymPy. This verifies identities supporting an analytic proof, not an
exhaustive search or a kernel formalization of graph spectral determination.
"""
import json
import sympy as sp

x,p,t = sp.symbols('x p t')
a,b,c,d,e,f = sp.symbols('a b c d e f')
S=a+c+e
D=b+d+f
M=b*c+(b+d)*e
N=b*b*c+(b+d)**2*e
A1=S*D-M
B2=D*M-N
ell=b*c*d*e
w=a*ell
v=f*ell
u=a*f*ell
C1=a*b*c+a*b*e+a*d*e+c*d*e
A2=a*b*c*d+a*b*c*f+a*b*e*f+a*d*e*f+c*d*e*f

def zero(expr):
    assert sp.cancel(expr) == 0, sp.factor(expr)

def L(s):
    return sp.Matrix([[1,0],[2*s,1]])

def T(h):
    return sp.Matrix([[1,-2*h*p],[0,1]])

matrix=T(f)*L(e)*T(d)*L(c)*T(b)*L(a)
expected=sp.Matrix([
    [1-4*A1*p+16*A2*p*p-64*u*p**3,-2*D*p+8*B2*p*p-32*v*p**3],
    [2*S-8*C1*p+32*w*p*p,1-4*M*p+16*ell*p*p],
])
for entry in matrix-expected:
    zero(entry)
zero(matrix.det()-1)
zero(A2-D*C1+ell+A1*M-S*B2)
zero(C1-a*M-ell/b)
zero(A2-a*B2-f*ell/b)

aa,cc,uu,vv,ww,ll,dd,tt=sp.symbols('AA CC UU VV WW LL DD tt')
y=x*(x+2)
difference=(16*aa*(x+1-tt/2)*y+4*tt*cc*x*(x+2)**2
            -64*uu*(x+1-tt/2)-32*vv*x*(x+1-tt/2)
            -16*tt*ww*(x+2)-8*tt*ll*y)
nullvector={aa:-tt*ll/(4*dd+tt),cc:4*ll/(4*dd+tt),
            uu:-tt*(2*dd-1)*ll/(2*(4*dd+tt)),
            vv:-tt*(2*dd-1)*ll/(2*(4*dd+tt)),
            ww:-(tt-2)*(2*dd-1)*ll/(2*(4*dd+tt))}
zero(difference.subs(nullvector))
zero((aa-dd*cc+ll).subs(nullvector))
equations=[sp.Poly(difference,x).nth(i) for i in range(4)]+[aa-dd*cc+ll]
solution=sp.linsolve(equations,[aa,cc,uu,vv,ww,ll])
assert len(solution)==1
for actual,target in zip(list(solution)[0],(nullvector.get(s,s) for s in [aa,cc,uu,vv,ww,ll])):
    zero(actual-target)

# Verify the positive certificate as a literal linear combination of hypotheses.
ap,ellp,vp,z,h=sp.symbols('ap ellp vp z h')
ell0,v0=sp.symbols('ell0 v0')
hv=z*(vp-v0)+t*h*(ellp-ell0)
hw=z*(ap*ellp-a*ell0)+(t-2)*h*(ellp-ell0)
he=(ap-1)*vp-(a-1)*v0
certificate=(ellp-ell0)*((z*a+(t-2)*h)*vp+(a-1)*t*h*ellp)
zero(certificate-(vp*hw-ellp*z*he+ellp*(a-1)*hv))
zero(2*(4*dd+tt)*a+(tt-2)*(2*dd-1)
     -(2*(a-1)*(4*dd+tt)+2*dd*tt+4*dd+tt+2))

# Independently compare the transfer polynomial with a quotient determinant.
# This is a finite bridge diagnostic, not the proof of all orders.
cases=[(1,1,1,1,1,1,1),(2,3,4,5,6,7,2),
       (1,2,3,4,5,3,3),(3,2,4,1,6,2,4),
       (2,1,5,2,7,16,4),(1,8,7,9,6,10,17)]
for av,bv,cv,dv,ev,fv,tv in cases:
    values={a:av,b:bv,c:cv,d:dv,e:ev,f:fv,t:tv}
    sizes=[av,bv,cv,dv,ev,fv,tv]
    weights=[0,2,0,2,0,2,1]
    quotient=sp.zeros(7)
    for i in range(7):
        for j in range(7):
            quotient[i,j]=(sizes[j]-(i==j))*weights[max(i,j)]
    actual=quotient.charpoly(x).as_expr()
    um=(matrix[0,0]+x*matrix[0,1]).subs(p,1/y)
    vm=(matrix[1,0]/x+matrix[1,1]).subs(p,1/y)
    predicted=sp.cancel(y**3*((x+1-t/2)*um-t*vm/2)).subs(values)
    zero(actual-predicted)
print(json.dumps({'status':'PASS','symbolic_identities':'exact',
                  'quotient_bridge_cases':len(cases),
                  'scope':'three-pair algebra; graph and general spectral prerequisites analytic'},indent=2))
