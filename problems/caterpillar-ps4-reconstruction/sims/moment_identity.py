"""Exact symbolic identities for the four-spine theorem. Python 3 + SymPy."""
import sympy as s
from itertools import product, combinations

a,b,c,d=s.symbols('a b c d')
ls=(a,b,c,d)

def moment(colors):
    k=len(colors)
    params={}
    for col in colors:
        other=[x for x in colors if x!=col]
        mu=s.Rational(sum(other),k-1)
        v=sum((x-mu)**2 for x in other)/(k-1)
        z=sum((x-mu)**3 for x in other)/(k-1)
        w=sum((x-mu)**4 for x in other)/(k-1)-3*v*v
        params[col]=mu,v,z,w
    res=0
    for cols in product(colors,repeat=4):
        if any(x==y for x,y in zip(cols,cols[1:])): continue
        m=sum(col+l*params[col][0] for col,l in zip(cols,ls))
        v=sum(l*params[col][1] for col,l in zip(cols,ls))
        z=sum(l*params[col][2] for col,l in zip(cols,ls))
        w=sum(l*params[col][3] for col,l in zip(cols,ls))
        res+=s.Poly(m**4+6*m*m*v+4*m*z+3*v*v+w,*ls)
    return res.as_expr()/(k*(k-1)**3)

x,y,g,k,z,u,v=s.symbols('x y g k z u v')
G,L,p=g+k,x+y,x*y

def diff(f):
    F=s.expand(f.subs({c:u-a,b:v-d}))
    out=F.subs({a:g*x,d:k*y},simultaneous=True)-F.subs({a:g*y,d:k*x},simultaneous=True)
    return s.expand(out.subs({u:g*L-1+k*z,v:k*L-1+g*z}))

B3=G*(10*p*L+(-20*L**2+68*p)*z+20*z**3)-357*p+366*z*(L-z)
B4=G*(5*p*L+(-15*L**2-33*p)*z+15*z**3)+372*p-540*z*(L-z)
cols=(-3,-1,1,3)
M3=sum(moment(cs) for cs in combinations(cols,3))/4
M4=moment(cols)
assert s.expand(diff(M3)-g*k*(g-k)*(x-y)*B3/6)==0
assert s.expand(diff(M4)+64*g*k*(g-k)*(x-y)*B4/2187)==0
assert s.expand(4*B4-3*B3-(p*(2559-G*(10*L+336*z))-3258*z*(L-z)))==0
print("Both exact fourth-moment identities and elimination checked")
