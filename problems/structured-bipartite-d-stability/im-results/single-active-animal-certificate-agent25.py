"""Exact Bernstein certificate for single-active-animal five-vertex path.
Requires Python 3 and SymPy. No numerical arithmetic or sampling.
"""
from itertools import combinations, product
from math import comb
import sympy as s

D=s.symbols('d0:5')
minors=[]; a=[s.Integer(1)]
for k in range(1,6):
    p=0
    for S in combinations(range(5),k):
        if k==1:
            m=s.Integer(1)
        else:
            m=s.Symbol('m'+''.join(map(str,S))); minors.append(m)
        p+=m*s.prod(D[i] for i in S)
    a.append(p)
A,B,C,E,F=a[1:]
H3=A*B*C-C*C-A*A*E+A*F
H4=s.Poly(E*H3-F*(A*B*B-B*C-A*E+F),*D)
coeffs=s.lambdify([minors],H4.coeffs(),modules='sympy',cse=True)
assert len(H4.terms())==291
R,U,V=s.symbols('R U V'); variables=(R,U,V)

def check(name, exprs, factors):
    raw=coeffs([s.Poly(p,*variables) for p in exprs]); count=0
    nonzero=0; positive_at_left=0
    facs=[s.Poly(f,*variables) for f in factors]
    for i,p in enumerate(raw):
        if p.is_zero: continue
        nonzero+=1
        for fac in facs:
            while True:
                q,rem=s.div(p,fac)
                if rem.is_zero: p=q
                else: break
        degrees=p.degree_list(); terms=p.terms()
        for idx in product(*(range(d+1) for d in degrees)):
            value=sum(co*s.prod(s.Rational(comb(b,e),comb(d,e))
                for e,b,d in zip(exp,idx,degrees))
                for exp,co in terms if all(e<=b for e,b in zip(exp,idx)))
            assert value>=0,(name,H4.monoms()[i],idx,value)
            count+=1
        if raw[i].eval(R,0).eval(U,s.Rational(1,2)).eval(V,s.Rational(1,2))>0:
            positive_at_left+=1
    assert nonzero==291
    assert positive_at_left==291
    print(name, count, 'nonzero',nonzero,'positive at left midpoint',positive_at_left,flush=True)
    return count

def center_minors(r,y,z):
    c=1-r; h=1-r*r; K=c*(1+2*r)
    m=[h,1,1-y,1,1,1-z,1,h,h,h]
    m += [h,c*(1+r-y-z),h,c*(1+r-y),h,h-y,h-z,h,c*(1+r-z),c*K]
    m += [h*h-c*c*y-c*z,h*h,h*h-c*c*z-c*y,c*(K-y),c*(K-z),c*h*K-c*c*(y+z)]
    return m

def leaf_minors(r,x,b):
    c=1-r;h=c*(1+r);K=c*(1+2*r)
    m=[h,1-x,1,1,1,1,1,h,h,h]
    m += [h-x,h,h,c*(1+r-x),h-x,h,h,h,h,c*K]
    m += [h*h-b-c*x,h*h-b-x,h*h,c*(K-x),c*K,c*(h*K-2*b-x)]
    return m

def center(r):
    h=1-r*r
    return center_minors(r,h*U,h*V)

def leaf(chart):
    r=R;c=1-r;h=c*(1+r);K=c*(1+2*r)
    pts=[(0,0),(h*h,0),(c*h,r*c*h),(0,h*K/2)]
    p,q=pts[chart],pts[chart+1]
    x=U*((1-V)*p[0]+V*q[0]); b=U*((1-V)*p[1]+V*q[1])
    return leaf_minors(r,x,b)

def check_minors():
    r,y,z,x,b=s.symbols('r y z x b', nonzero=True)
    M=s.Matrix([[1,r,1,1,0],[r,1,0,z/y,z/y],[0,0,1,r,r],[y,y,r,1,r],[0,0,r,r,1]])
    N=s.Matrix([[1,r,1,1,0],[r,1,0,b/(r*r*x),b/(r*r*x)],[x,0,1,r,r],[0,0,r,1,r],[0,0,r,r,1]])
    for mat,vals in [(M,center_minors(r,y,z)),(N,leaf_minors(r,x,b))]:
        for S,ans in zip((S for k in range(2,6) for S in combinations(range(5),k)),vals):
            assert s.cancel(mat.extract(S,S).det()-ans)==0,(S,ans)
    print('52 symbolic principal minor identities PASS',flush=True)

if __name__=='__main__':
    check_minors()
    n=check('center',center((1+R)/2),[1-R,1+R,3+R,U,V,1-U,1-V])
    n+=check('leaf chart 1',leaf(1),[R,1-R,1+R,3+R,U,V,1-U,1-V])
    n+=check('leaf chart 2',leaf(2),[R,1-R,1+R,3+R,U,V,1-U,1-V])
    assert n==24397
    print('TOTAL',n)
