"""Exact generator and local maximum certificate for three arcs at density 1/3.
Usage: python seva_three_arc50.py forms | ./seva_three_arc50
       python seva_three_arc50.py local
Python 3 + SymPy. All certified arithmetic rational/integer.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter
import sys
import sympy as sp
E=[(0,0,0,0,0),(0,1,0,0,0),(0,1,0,1,0),(0,1,1,1,0),(0,1,1,1,1),(1,0,0,1,1)]
V=[(a,b,x,y) for a,b in [(F(0),F(0)),(F(0),F(1,2)),(F(1,3),F(1,3))] for x,y in [(0,0),(2,0),(0,2)]]
def ev(form,z):
    w,c,*a=form
    return c+sum(x*y for x,y in zip(a,z))
def generate():
    raw=Counter()
    for i,j,k,l in product(range(6),repeat=4):
        raw[tuple(E[i][r]-E[j][r]+2*(E[k][r]-E[l][r]) for r in range(5))]+=(-1)**(i+j+k+l)
    terms=Counter()
    for c,s in raw.items():
        if not s: continue
        for z in [c,tuple(-u for u in c)]:
            for n,mul in [(0,1),(3,2),(6,2)]: terms[(z[0]-n,*z[1:])]+=s*mul
    forms=[(w,*c) for c,w in sorted(terms.items()) if w and max(ev((w,*c),v) for v in V)>0]
    assert len(forms)==869 and sum(abs(f[0]) for f in forms)==3180
    bound=sum(abs(f[0])*max(abs(ev(f,v)) for v in V)**3 for f in forms)
    assert bound==F(2133571,6)
    assert bound*(3*2**24)**3*10**8<2**127
    return forms

def local(forms):
    C=[F(x,10**9) for x in [107595387,438579088,502135147,1074618136]]
    r=F(1,2000);small=F(1,10**6)
    for d in product((-r,r),repeat=4):
        a,b,x,y=[z+h for z,h in zip(C,d)]
        assert min(a,b-a,1-a-2*b,x,y,2-x-y)>0
    p=lambda v:max(F(0),v)
    R=F(0);g=[F(0)]*4;H=[[F(0)]*4 for _ in range(4)]
    T=[[[F(0)]*4 for _ in range(4)] for _ in range(4)]
    Err=[[F(0)]*4 for _ in range(4)];mix=[]
    for w,c,*a in forms:
        s=ev([w,c,*a],C);u=p(s);d=r*sum(map(abs,a));R+=w*u**3/48
        for i in range(4):
            g[i]+=w*u*u*a[i]/16
            for j in range(4): H[i][j]+=w*u*a[i]*a[j]/8
        if s-d>=0:
            for i,j,k in product(range(4),repeat=3): T[i][j][k]+=F(w*a[i]*a[j]*a[k],8)
        elif s+d>0:
            mix.append((w,c,*a));D=max(p(s+d)-u,u-p(s-d))
            for i,j in product(range(4),repeat=2): Err[i][j]+=F(abs(w*a[i]*a[j]),8)*D
    for i,j in product(range(4),repeat=2): Err[i][j]+=r*sum(map(abs,T[i][j]))
    M=sp.Matrix([[-sp.Rational(H[i][j])-sp.Rational(3,20)*int(i==j) for j in range(4)]for i in range(4)])
    D=[M[:i,:i].det() for i in range(1,5)]
    assert all(x>0 for x in D)
    assert max(map(sum,Err))<F(1,10)
    assert sum(x*x for x in g)<F(1,10**16)
    assert F(1,10**8)<F(1,20)*r/2
    assert F(1,10**8)/F(1,20)<small
    assert all(abs(ev([w,c,*a],C))>small*sum(map(abs,a)) for w,c,*a in forms)
    lo=R;hi=R+10*sum(x*x for x in g)
    assert lo>F(43021394,10**8)
    assert lo>F(4302139409466236,10**16) and hi<F(4302139409466238,10**16)
    a,b,x,y=sp.symbols('a b x y');vars=(a,b,x,y)
    poly=sp.expand(sum(w*(c+sum(u*v for u,v in zip(q,vars)))**3 for w,c,*q in forms if ev([w,c,*q],C)>0))
    expected=92*a**3-216*a**2*b-216*a**2*y+204*a**2-336*a*b**2+48*a*b*x+288*a*b*y-24*a*b+96*a*x**2+48*a*x*y-168*a*x+24*a*y**2-72*a*y+36*a-104*b**3-144*b**2*x+192*b**2*y-12*b**2-24*b*x**2-576*b*x*y+744*b*x-360*b*y**2+816*b*y-564*b-48*x**3-240*x**2*y+324*x**2-384*x*y**2+1296*x*y-996*x-68*y**3+480*y**2-912*y+548
    assert sp.expand(poly-expected)==0
    print('mixed forms',mix,'row sum errors',list(map(sum,Err)))
    print('positive principal minors',D)
    print('R(C)',R,'g',g)
    print('interval',sp.N(sp.Rational(lo),40),sp.N(sp.Rational(hi),40))
    print('distance bound',sp.N(sp.sqrt(sp.Rational(sum(x*x for x in g)))*20,20))
    print('poly',poly)
    print('PASS local certificate')
if __name__=='__main__':
    forms=generate()
    if sys.argv[1:] == ['forms']:
        print(len(forms))
        for f in forms: print(*f)
    elif sys.argv[1:] == ['local']: local(forms)
    else: raise SystemExit('specify forms or local')
