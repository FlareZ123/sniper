#!/usr/bin/env python3
"""Exact symbolic certificate for the b=4 unequal restricted-pair inverse.
SymPy 1.14.0. All expressions are rational polynomials; no floating point.
The normalized remainder equations are derived in the b=3 proof note.
"""
import sympy as sp
from functools import lru_cache
A,u,v,z=sp.symbols('a u v z')
E=A*A-10*A+31
F=A*A-5*A+12

def W(j,s,l,side):
    n=A+3-j;i=A-1-s;y=4-j+s
    return sp.factor(sp.rf(n,l)*(i-y+(l if side==0 else -l))/sp.rf((i if side==0 else y)+1,l))

def rows(j):return list(range(max(0,j-4),j))

def equations(j,C):
    @lru_cache(None)
    def red(l,h,side):
        if l==0:return sp.S.One
        if l<h:return sp.S.Zero
        return sp.expand(sum(c*red(l-k,h,side) for k,c in enumerate(C[side]) if 0<k<=l))
    return [sp.factor((A-5+j-2*s)*C[2][j]+sum(C[2][j-l]*W(j,s,l,side)*red(l,h,side)
        for l in range(1,j+1) for side,h in enumerate((s+1,j-s)) if l>=h)) for s in rows(j)]

def modQ(Q,expr):
    p,q=sp.fraction(sp.cancel(expr));r=sp.rem(p,Q,A);s=sp.rem(q,Q,A)
    assert not s.has(u,v,z)
    return sp.factor(sp.rem(sp.expand(r*sp.invert(s,Q,A)),Q,A))

def extend(j,C,reduce=sp.factor):
    names=[];sides=[]
    for side,degree in enumerate((99,4,99)):
        if j<=degree and len(C[side])<=j:
            x=sp.Symbol(f'x{side}_{j}');C[side].append(x);names.append(x);sides.append(side)
    M,rhs=sp.linear_eq_to_matrix(equations(j,C),names)
    M=M.applyfunc(reduce);rhs=rhs.applyfunc(reduce);n=len(names)
    det=reduce(M[:n,:].det());assert det!=0
    values=[]
    for i in range(n):
        Q=M[:n,:].copy();Q[:,i]=rhs[:n,:];values.append(reduce(Q.det()/det))
    for side,c in zip(sides,values):C[side][j]=c
    return [reduce((M[i,:]*sp.Matrix(values))[0]-rhs[i]) for i in range(n,len(rows(j)))]

def sub(C,x,y,reduce=sp.factor):return [[reduce(sp.sympify(t).subs(x,y)) for t in cs] for cs in C]

def assert_eq(x,y,reduce=sp.factor):assert reduce(x-y)==0,(x,y)

def assert_list(x,y,reduce=sp.factor):
    assert len(x)==len(y),(x,y)
    for a,b in zip(x,y):assert_eq(a,b,reduce)

def det(j,rs,cs):
    return sp.factor(sp.Matrix([[W(j,s,j,c) if c<2 else A-5+j-2*s for c in cs] for s in rs]).det())

def rank_certificates():
    for j,rs,cs,d in [
        (1,[0],[2],A-4),
        (2,[0,1],[1,2],(A+1)*(A+2)*E/30),
        (2,[0,1],[0,2],-2*(A+2)*(A*A-4*A+7)/(A*(A-1))),
        (3,[0,1,2],[0,1,2],A*(A-4)*(A+1)*(A+2)*(A+3)*F/(20*(A-2)*(A-1))),
        (3,[0,1],[1,2],A*(A+1)*(A+2)*(A*A-9*A+24)/40),
        (4,[0,1,2],[0,1,2],A*(A-4)*(A-3)*(A-1)*(A+1)**2*(A+2)/(9*(A-2))),
        (5,[1,2],[0,2],-5*(A-2)),(6,[2,3],[0,2],-6*(A-3))]:assert_eq(det(j,rs,cs),d)

def norm(Q,x):return int(sp.resultant(Q,x,A))

def check_denominators(C,allowed):
    for cs in C:
        for x in cs:
            den=sp.fraction(sp.cancel(x))[1]
            assert den.is_Integer and set(sp.factorint(abs(int(den))))<=set(allowed),(x,den)

def generic():
    C=[[0,0,u],[0,v],[1]]
    for j in (1,2,3):assert not extend(j,C)
    P=96*(A-4)**2*u-A*(A*A-1)*v*v
    Q=96*(A-4)**3*F*u-A*(5*A**5-69*A**4+351*A**3-599*A*A-356*A+668)*v*v
    r4=-3*(A-5)*(A+2)*(A+3)*(A+4)*P*Q/(448*A*(A-4)**4*(A-1)*(A+1)**2*E**2*F)
    assert_list(extend(4,C),[r4])
    C=sub(C,u,A*(5*A**5-69*A**4+351*A**3-599*A*A-356*A+668)*v*v/(96*(A-4)**3*F))
    L=A**3-18*A*A+57*A-8;M=A**4-17*A**3+74*A*A-56*A-106
    assert_list(extend(5,C),[
        -3*v**5*A*(A-6)*(A-5)*(A-2)*(A-1)*(A+1)*(A+2)*(A+3)*L/(56*(A-4)**6*F**3),
        -9*v**5*A*(A-6)*(A-5)*(A-2)*(A-1)*(A+1)*(A+2)*(A+3)*M/(56*(A-4)**7*F**3)])
    assert norm(L,M)==-14290752
    assert [a for a in range(7,27) if int(L.subs(A,a))%31==int(M.subs(A,a))%31==0]==[26]
    assert int(F.subs(A,26))%31==0
    print('PASS generic branch and residual resultant')

def singular_E():
    reduce=lambda x:modQ(E,x)
    t=v/(4*(A-4));mean=(A-5)*t;d=A+2
    C=[[0,0,A*(A*A-1)*t*t/6],[0,v,10*t*t-3*v*v/8+z],
       [1,-d*mean,d*(d-1)*mean**2/2-d*(d*d-1)*t*t/6-W(2,0,2,1)/(A-3)*z]]
    C=[[reduce(x) for x in cs] for cs in C]
    for j in (1,2):assert all(reduce(x)==0 for x in equations(j,C))
    assert not extend(3,C,reduce)
    P=19747*A-141267;Q=-3765*A-4185
    R=1963577*A-7862344;S=-227175*A+999750
    T=1464218*A+1544823;U=342402*A-1080474
    assert_list(extend(4,C,reduce),[-11*z*(P*z+Q*v*v)/106330],reduce)
    assert_list(extend(5,C,reduce),[11*v*z*(R*z+S*v*v)/4465860,11*v*z*(T*z+U*v*v)/2084068],reduce)
    check_denominators(C,[2,3,5,7,11,31])
    assert norm(E,P)==4148635078
    assert norm(E,P*S-Q*R)==22366758919039796866500
    assert norm(E,P*U-Q*T)==36046227821396830621290
    assert sp.factorint(4148635078)=={2:1,7:4,29:1,31:3}
    from math import gcd
    assert set(sp.factorint(gcd(22366758919039796866500,36046227821396830621290)))=={2,3,5,7,29,31}
    assert [a for a in range(7,25) if int(E.subs(A,a))%29==0]==[14]
    assert [a for a in range(7,27) if int(E.subs(A,a))%31==0]==[10]
    print('PASS E singular branch and norms')

def singular_F():
    reduce=lambda x:modQ(F,x)
    C=[[0,0,u,z],[0,v],[1]]
    assert not extend(1,C,reduce);assert not extend(2,C,reduce)
    r3=v*(6464*A*u+339*A*v*v-5376*u-1467*v*v)/7936
    assert_list(extend(3,C,reduce),[r3],reduce)
    ap=A*(A*A-1)*v*v/(96*(A-4)**2)
    assert_eq(r3,v*(6464*A-5376)*(u-ap)/7936,reduce)
    assert norm(F,6464*A-5376)==356548608
    assert sp.factorint(356548608)=={2:15,3:3,13:1,31:1}
    H=sub(C,u,ap,reduce)
    assert_list(extend(4,H,reduce),[-3*v*z*(A-9)/7],reduce)
    assert norm(F,A-9)==48
    check_denominators(H,[2,3,5,7,13,31])
    H=sub(C,v,0,reduce)
    assert_list(extend(4,H,reduce),[2*u*u*(16049*A-48684)/20181],reduce)
    assert norm(F,16049*A-48684)==1554329088
    assert sp.factorint(1554329088)=={2:9,3:5,13:1,31:2}
    H=sub(H,u,0,reduce);assert_list(extend(5,H,reduce),[0,0],reduce)
    assert_list(extend(6,H,reduce),[z*z*(129501477*A-320938443)/48797658,z*z*(711945318*A-730088037)/146392974],reduce)
    assert norm(F,129501477*A-320938443)==96439062764541042
    assert sp.factorint(96439062764541042)=={2:1,3:8,7:2,13:2,31:6}
    check_denominators(H,[2,3,5,7,13,31])
    assert [a for a in range(7,9) if int(F.subs(A,a))%13==0]==[7]
    assert [a for a in range(7,27) if int(F.subs(A,a))%31==0]==[10,26]
    assert norm(E,F)==186
    print('PASS F singular branch and norms')

if __name__=='__main__':
    rank_certificates();generic();singular_E();singular_F()
    print('PASS all rational polynomial certificates')
