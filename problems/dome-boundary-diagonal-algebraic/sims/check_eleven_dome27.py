#!/usr/bin/env python3
"""Exact scalar and finite graph checks for the eleven-vertex reduction.
Run from sims/ with Python 3 and SymPy. Uses earlier check_ten_dome27.py.
Pass modes high, coefficients, pendant, graph (default all). No floats.
"""
import sys
from itertools import combinations
from fractions import Fraction
import sympy as s
from sympy.polys.rings import ring
from sympy.polys.domains import GF, ZZ
from check_ten_dome27 import L,H,num,p
x,y,z,w,D,Y=s.symbols('x y z w D Y')

def arc(k, gap=False):
    d=4-x;m=x+y-1;n=x+z-1;l=y+z-1
    B=4*x*y-m*m;E=4*x*z-n*n;J=2*x*l-m*n;G=B*E-J*J
    a=y-x+1;b=z-x+1
    if gap:
        assert k==1
        c=d-2*w
    else:
        C=s.Poly(s.chebyshevt(k,x),x)
        c=sum(co*(2-x)**i[0]*d**(k-i[0]) for i,co in C.terms())
    B,E,J,G,c=map(s.expand,(B,E,J,G,c))
    T=d*(B*E*d**(2*k)-c*c*J*J-(d**(2*k)-c*c)*G)-x*d**(2*k)*(a*a*E+b*b*B)+2*x*a*b*c*J*d**k
    V=x*d**k*a*b-d*c*J
    args=(x,y,z,w) if gap else (x,y,z)
    T=s.Poly(T,*args);V=s.Poly(V,*args);S=s.Poly((d**(2*k)-c*c)*G,*args)
    P=T*T-4*V*V*S
    for t,maxpow in [(x,4),(d,4*k)]:
        q=s.Poly(t,*args)
        for i in range(maxpow):
            a,b=P.div(q)
            if b:break
            P=a
    return P.primitive()[1]

def pocket(k,D,Y):
    if k==2:return num(L(3,Y)-D)
    f=s.factor(s.resultant(num(L(k,x)-Y),H(D,x,1,Y),x)) if D!=x else s.factor(s.resultant(num(L(k,z)-Y),H(D,z,1,Y),z))
    return s.cancel(f/(Y-4)) if k==3 else f

def circle(Y,S,D,k):
    cy=1-2*Y/(4-D);cs=1-2*S/(4-D);ck=s.chebyshevt(k,(2-D)/(4-D))
    return num((cs-cy*ck)**2-(1-cy**2)*(1-ck**2))

def high():
    assert L(3,L(6,s.Integer(1)))-1==s.Rational(75647,37249)
    cases=[]
    for r,l,d,e,res in [(3,5,4,2,75),(4,4,3,2,70)]:
        cases.append((f'two {r},{l}',num(L(l,z)-L(r,x)),num(H(x,z,1,L(r,x))),d,e,res))
    for r,l,d,e,res in [(2,5,4,2,91),(3,4,3,2,4)]:
        cases.append((f'zero {r},{l}',num(L(l,z)-L(r,x)),num(H(x,z,L(2,L(r,x)),L(r,x))),d,e,res))
    for l,wlen,d,e,res in [(3,2,4,4,22),(4,1,5,6,51)]:
        cases.append((f'zero short {l},{wlen}',num(H(L(3,x),z,1,L(l,z))),num(H(x,L(l,z),L(wlen,L(3,x)),L(3,x))),d,e,res))
    for name,P,Q,d,e,res in cases:
        assert (s.degree(P,z),s.degree(Q,z))==(d,e)
        pp=s.Poly(P.subs(x,1),z,modulus=p);qq=s.Poly(Q.subs(x,1),z,modulus=p)
        assert (pp.degree(),qq.degree())==(d,e) and int(pp.resultant(qq))%p==res
        print('PASS',name,'res',res,flush=True)
    for r,l,k,d,e,res in [(2,3,0,2,3,76),(2,3,2,2,3,5),(3,3,1,3,3,22)]:
        P=pocket(r,D,y);Q=pocket(l,D,z);C=circle(y,z,D,k)
        assert (s.degree(P,y),s.degree(Q,z),s.degree(C,y),s.degree(C,z))==(d,e,2,2)
        R,A,B=ring('y,z',GF(p));pp=R.from_expr(P.subs(D,2));cc=R.from_expr(C.subs(D,2));qq=s.Poly(Q.subs(D,2),z,modulus=p)
        assert (pp.degree(0),cc.degree(0),qq.degree())==(d,2,e)
        f=pp.resultant(cc);assert f.degree()==2*d
        assert int(s.Poly(f.as_expr(),z,modulus=p).resultant(qq))%p==res
        print('PASS pockets',r,l,k,'res',res,flush=True)
    polys={k:arc(k) for k in range(1,5)}
    assert [polys[k].degree_list() for k in range(1,5)]==[(4,4,4),(12,4,4),(13,4,4),(20,4,4)]
    specs=[((1,2,4),3,(64,96,238)),((2,4,1),5,(96,32,88)),((4,1,2),5,(32,64,56)),((1,3,3),2,(68,68,173)),((3,1,3),5,(32,68,62)),((3,3,1),5,(68,32,62)),((2,2,3),2,(64,64,160)),((2,3,2),5,(68,64,160)),((3,2,2),2,(64,64,140))]
    for lengths,t,expected in specs:
        expr=[polys[k].as_expr().xreplace({x:a,y:b,z:c}) for k,a,b,c in zip(lengths,[x,y,z],[y,z,x],[z,x,y])]
        deg=[s.degree(f,z) for f in expr];R,Z,A=ring('z,y',GF(p));q=[R.from_expr(f.subs(x,t)) for f in expr]
        assert [f.degree(0) for f in q]==deg
        res=[q[i].resultant(q[j]) for i,j in combinations(range(3),2)]
        assert tuple(f.degree() for f in res)==expected
        assert res[0].degree()==deg[1]*s.degree(expr[0],y)+deg[0]*s.degree(expr[1],y)
        assert res[0].gcd(res[1]).gcd(res[2]).degree()==0
        print('PASS inner triangle',lengths,t,expected,flush=True)

def bc(b,c,polys):
    return (polys[b].as_expr().xreplace({x:y,y:z,z:x}),polys[c].as_expr().xreplace({x:z,y:x,z:y}))

def interpolate(xs,ys):
    v=list(map(Fraction,ys));n=len(xs)
    for j in range(1,n):
        for i in range(n-1,j-1,-1):v[i]=(v[i]-v[i-1])/(xs[i]-xs[i-j])
    out=s.Poly(0,x,domain=s.QQ)
    for i in range(n-1,-1,-1):out=out*s.Poly(x-xs[i],x)+v[i]
    return out

BCTABLE={(1,1):(27,16),(1,2):(56,24),(1,3):(62,26),(2,2):(140,2),(2,1):(56,8),(3,1):(62,8)}

def coefficients():
    polys={k:arc(k) for k in (1,2,3)}
    for (b,c),(d,e) in BCTABLE.items():
        PB,PC=bc(b,c,polys);m,n=s.degree(PB,z),s.degree(PC,z)
        xmax=n*s.degree(PB,x)+m*s.degree(PC,x);ymax=n*s.degree(PB,y)+m*s.degree(PC,y)
        R,Z,A=ring('z,y',ZZ);xs=[];rs=[];i=5
        while len(xs)<=xmax:
            pp=R.from_expr(PB.subs(x,i));qq=R.from_expr(PC.subs(x,i))
            if (pp.degree(0),qq.degree(0))==(m,n):xs.append(i);rs.append(pp.resultant(qq))
            i+=1
        assert max(q.degree() for q in rs)==d<=ymax
        g=s.Poly(0,x,domain=s.QQ)
        for j in range(d,d-5,-1):g=s.gcd(g,interpolate(xs,[q.get((j,),0) for q in rs]))
        assert g.monic()==s.Poly((x-1)**e,x,domain=s.QQ)
        print('PASS BC exact coefficients',b,c,'x bound',xmax,'y degree',d,'gcd exponent',e,flush=True)

def pendant():
    polys={k:arc(k) for k in (1,2,3)};G=arc(1,True);assert G.degree_list()==(8,4,4,4)
    pockets={k:s.Poly(pocket(k,x,Y),x,Y).primitive()[1] for k in (2,3,4)}
    assert [pockets[k].degree_list() for k in (2,3,4)]==[(1,2),(4,3),(6,5)]
    C=circle(Y,w,x,1);assert (s.degree(C,Y),s.degree(C,w))==(2,2)
    specs=[(4,0,1,1,2,(27,160,160)),(3,1,1,1,5,(27,192,192)),(3,0,1,2,5,(56,96,192)),(2,1,1,2,2,(56,128,256)),(2,0,1,3,2,(62,64,136)),(2,0,2,2,2,(140,128,128))]
    for k,j,b,c,t,expected in specs:
        T,W,Z,A=ring('w,z,y',GF(p));g=T.from_expr(G.as_expr().subs(x,t));assert g.degree(0)==4
        pk=pockets[k];nd=pk.degree(Y)
        if j==0:
            f=T.from_expr(pk.as_expr().subs(x,t).subs(Y,w));assert f.degree(0)==nd
        else:
            R,U,V=ring('Y,w',GF(p));ff=R.from_expr(pk.as_expr().subs(x,t));cc=R.from_expr(C.subs(x,t))
            assert (ff.degree(0),cc.degree(0))==(nd,2)
            f=T.from_expr(ff.resultant(cc).as_expr());assert f.degree(0)==2*nd
        a=g.resultant(f)
        R,Z,A=ring('z,y',GF(p));a=R.from_expr(a.as_expr());assert a.degree(0)==4*nd*(2 if j else 1)
        PB,PC=bc(b,c,polys);b0=R.from_expr(PB.subs(x,t));c0=R.from_expr(PC.subs(x,t))
        assert (b0.degree(0),c0.degree(0))==(s.degree(PB,z),s.degree(PC,z))
        rr=b0.resultant(c0);s1=a.resultant(b0);s2=a.resultant(c0)
        assert rr.degree()==BCTABLE[b,c][0] and tuple(v.degree() for v in (rr,s1,s2))==expected
        assert rr.gcd(s1).gcd(s2).degree()==0
        print('PASS pendant',k,j,b,c,t,expected,flush=True)

def graph(arcs,inner):
    d=sum(k for k,a in arcs);E={tuple(sorted((i,(i+1)%d))) for i in range(d)}|{(i,d) for i in range(d)};start=0
    for k,a in arcs:
        E.update((i%d,d+1+a) for i in range(start,start+k+1));start+=k
    E.update(tuple(sorted((d+1+a,d+1+b))) for a,b in inner)
    return E

def pg(A,r,E,B,C):return graph([(A,0),(r,3),(E,0),(B,1),(C,2)],[(0,1),(1,2),(2,0),(0,3)])
def dg(A,B,C,D):return graph([(A,0),(B,1),(C,2),(D,3)],[(0,1),(1,2),(2,3),(3,0),(0,2)])
def tg(A,B,C,D,E,F):return graph([(A,0),(B,1),(C,2),(D,3),(E,2),(F,1)],[(0,1),(1,2),(2,3)])
def sg():return graph([(0,0),(2,1),(0,0),(2,2),(0,0),(2,3)],[(0,1),(0,2),(0,3)])
def graph_checks():
    cases=[(tg(2,0,1,2,0,1),pg(0,3,1,1,1),(10,1,6,5,9,7,0,2,3,4,8)),(tg(2,0,1,2,1,0),pg(0,4,0,1,1),(10,1,6,5,9,7,0,2,3,4,8)),(tg(2,1,0,2,0,1),pg(0,4,0,1,1),(5,9,7,10,1,6,0,8,4,3,2)),(tg(2,1,0,2,1,0),pg(0,3,1,1,1),(6,1,10,7,9,5,0,2,3,4,8)),(dg(0,1,2,3),pg(0,2,0,1,3),(0,7,8,3,4,5,9,1,10,2,6)),(dg(0,2,1,3),pg(0,2,0,2,2),(6,5,9,7,10,1,0,3,4,8,2)),(dg(0,2,2,2),dg(2,1,2,1),(9,10,0,1,2,8,7,4,5,6,3)),(dg(0,3,0,3),sg(),(6,1,8,7,10,5,0,3,2,9,4))]
    for E,F,perm in cases:
        assert len(E)==len(F)==27 and set(perm)==set(range(11))
        assert {tuple(sorted((perm[a],perm[b]))) for a,b in E}==F
    print('PASS eight explicit graph isomorphisms',flush=True)

if __name__=='__main__':
    checks={'high':high,'coefficients':coefficients,'pendant':pendant,'graph':graph_checks}
    for name in sys.argv[1:] or checks:checks[name]()
