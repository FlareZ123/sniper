#!/usr/bin/env python3
"""Finite symbolic proof of universal local curvature inequalities.
Run: python rank3_pendant_shape_cert_agent61.py (SymPy).
No parameter sampling. Integer polynomial coefficient certificates.
"""
import sympy as s

def raw(x,y,n,A,B,d,e,early):
    M=(x+1)*(y+1)*(y+2); L=(y+1)*(y+2)*(y+3); R=(x+1)*(x+2)*(y+1)
    if early:
        T=n+B-A
        m=y*(y+1)*(y+2)+A*M+T*x*(x+1)*(y+2)+x*(x-1)*(x+1)
        l=L+A*x*(y+2)*(y+3)+(T-d)*x*(x-1)*(y+3)+x*(x-1)*(x-2)
        r=y*(y-1)*(y+1)+(A+e)*y*(x+2)*(y+1)+(T+d-e)*R+x*(x+1)*(x+2)
    else:
        m=y*(y+1)*(y+2)+B*M+n*x*(x+1)*(y+2)+x*(x-1)*(x+1)
        l=L+(B-d)*x*(y+2)*(y+3)+n*x*(x-1)*(y+3)+x*(x-1)*(x-2)
        r=y*(y-1)*(y+1)+(B+d)*y*(x+2)*(y+1)+n*R+x*(x+1)*(x+2)
    return (x+2)*(y+3)*m**2-(x+1)*(y+2)*l*r

def cases():
    j,t,N,a,d,g=s.symbols('j t N a d g');x=j+1;y=x+t;n=N+a+3
    yield 'early0',(j,t,N,a,d,g),(x,y,n,n+a,n+x*d+g,d,0,True),n+1
    u,v=s.symbols('u v')
    for name,xx,aa,vars0 in [('early1a',u+v+1,u+2,(u,v,t,N,d,g)),
        ('early1b',v+1,s.Integer(1),(v,t,N,d,g)),
        ('early1c',v+1,s.Integer(0),(v,t,N,d,g))]:
        yy=xx+t;nn=xx+4+N
        yield name,vars0,(xx,yy,nn,nn+aa,nn+xx*d+g,d,1,True),nn+1
    z=s.symbols('z');x=j+1;y=s.Integer(0);n=N+3
    yield 'late0',(j,N,d,g),(x,y,n,n,n+x*d+g,d,0,False),n+1
    x=z+1+t;y=z+1
    yield 'late1',(z,t,N,d,g),(x,y,n,n,n+x*d+g,d,0,False),n+1

def cert(name,vars0,args,ub):
    P=s.Poly(raw(*args),*vars0,domain='ZZ');d=s.Symbol('d');i=vars0.index(d);Q=0
    neg=[(m,c) for m,c in P.terms() if c<0]
    for mon,c in neg:
        if mon[i]!=1:raise ValueError((name,mon,c))
        mm=list(mon);mm[i]=0;Q-=c*s.prod(z**k for z,k in zip(vars0,mm))
    L=s.Poly(P.as_expr()-(ub-d)*Q,*vars0,domain='ZZ')
    if not all(c>=0 for _,c in L.terms()):raise ValueError((name,L))
    if not all(c>=0 for _,c in s.Poly(Q,*vars0,domain='ZZ').terms()):
        raise ValueError((name,Q))
    print(name,'raw',len(P.terms()),'correction',len(neg),'lower',len(L.terms()),
          'min coeff',min(c for m,c in L.terms()),flush=True)
    return L.as_expr(),Q

if __name__=='__main__':
    for name,vs,args,ub in cases():cert(name,vs,args,ub)
    print('PASS: all six universally quantified integer-polynomial certificates')
