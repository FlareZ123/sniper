#!/usr/bin/env python3
"""Seven exact symbolic sign certificates for uniform direct sums.
The four early certificates are in rank3_pendant_shape_cert_agent61.py.
"""
import sympy as s
from rank3_pendant_shape_cert_agent61 import raw
j0,b,N,a0,d,g,t,z=s.symbols('j0 b N a0 d g t z');a=j0+1

def cases():
    for parity in [0,1]:
        den=a+b+1+parity
        E=den*(den+1)*(den+2);u=a*(den+1)*(den+2);v=a*(a-1)*(den+2);w=a*(a-1)*(a-2)
        n=N+a0+3;A=n+a0
        for l in range(2+parity):
            j=a+l;B=n+j*d+g;T=n+B-A
            if parity==0 and l==0:
                M=A*E+(T+1)*u+v;L=E+A*u+(T-d)*v+w;R=n*E+(B+d+1)*u+v
            elif parity==0 and l==1:
                M=n*E+(B+1)*u+v;L=A*E+(T-d+1)*u+v;R=E+n*u+(B+d)*v+w
            elif parity==1 and l==0:
                M=(1+A)*E+T*u+v;L=E+A*u+(T-d)*v+w;R=(n+B+d)*E+2*u
            elif parity==1 and l==1:
                M=(n+B)*E+2*u;L=(1+A)*E+(T-d)*u+v;R=v+(B+d)*u+(n+1)*E
            elif parity==1 and l==2:
                M=(n+1)*E+B*u+v;L=(n+B-d)*E+2*u;R=w+(B+d)*v+n*u+E
            else:raise ValueError()
            yield f'center{parity}_{l}',(j0,b,N,a0,d,g),M*M-L*R,n,j
    n=N+3;j=j0+1;x=j+b;y=0;B=n+j*d+g
    yield 'far_late0',(j0,b,N,d,g),raw(x,y,n,n,B,d,0,False),n,j
    j=z+1+t;x=j+b;y=z+1;B=n+j*d+g
    yield 'far_late1',(z,t,b,N,d,g),raw(x,y,n,n,B,d,0,False),n,j

def negative_part(P,var):
    vs=P.gens;i=vs.index(var);Q=0;count=0
    for mon,c in P.terms():
        if c<0 and mon[i]:
            if mon[i]!=1:raise ValueError((var,mon,c))
            mm=list(mon);mm[i]=0;Q-=c*s.prod(z**k for z,k in zip(vs,mm));count+=1
    if any(c<0 for _,c in s.Poly(Q,*vs,domain='ZZ').terms()):
        raise ValueError((var,Q))
    return Q,count

def check(name,vs,expr,n,j):
    P=s.Poly(expr,*vs,domain='ZZ');Qg,ng=negative_part(P,g)
    # 2P because the bound B<=n(n-1)/2 entails n(n-3)-2jd-2g>=0.
    S=s.Poly(2*P.as_expr()-(n*(n-3)-2*j*d-2*g)*Qg,*vs,domain='ZZ');Qd,nd=negative_part(S,d)
    S=s.Poly(S.as_expr()-(n+1-d)*Qd,*vs,domain='ZZ')
    if any(c<0 for _,c in S.terms()):raise ValueError((name,S))
    print(name,'raw',len(P.terms()),'Qg',ng,'Qd',nd,'S',len(S.terms()),
          'minimum',min(c for _,c in S.terms()),flush=True)
if __name__=='__main__':
    for nm,vs,expr,n,j in cases():check(nm,vs,expr,n,j)
    print('PASS all seven universal inequalities')
