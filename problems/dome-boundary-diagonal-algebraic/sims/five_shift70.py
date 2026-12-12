#!/usr/bin/env python3
import itertools,sys
from sympy.polys.rings import ring
from sympy.polys.domains import GF
from splitter70 import bases,original,shift,det

def system(p,pts,kind,outer,mask):
    # affine chart of (P^1)^4, omitted variables at infinity
    R,*t=ring('t0,t1,t2,t3',GF(p),'grevlex');u=[R.zero if mask>>i&1 else R.one for i in range(4)];v=[R.one if mask>>i&1 else t[i] for i in range(4)]
    pts,M,U,V=bases(p,pts);d=[x*x+y*y for x,y in zip(u,v)]
    N=[tuple(U[i][j]*(u[i]*u[i]-v[i]*v[i])+2*V[i][j]*u[i]*v[i] for j in range(3)) for i in range(4)]
    # center 0..3, outer 4..7, q unit scale
    M=M+list(pts);N=N+[(R.zero,)*3]*4;d=d+[R.one]*4;rad=[3*pow(4,-1,p)%p]*4+[0]*4
    dot=lambda x,y:sum(a*b*c for a,b,c in zip((1,3,3),x,y))
    def D(i,j):
        w=tuple(a-b for a,b in zip(M[i],M[j]));return (dot(w,w)+rad[i]+rad[j])*d[i]*d[j]+2*dot(w,N[i])*d[j]-2*dot(w,N[j])*d[i]-2*dot(N[i],N[j])
    def F(i,j):return D(i,j)-d[i]*d[j]
    def C(i,j,k,l):return (4*d[i]*d[k]-D(i,k))*(4*d[j]*d[l]-D(j,l))-4*d[i]*d[j]*d[k]*d[l]
    if kind=='central':return [F(0,1),F(1,2),F(2,3),F(3,0),C(0,1,2,3)]
    a,b,c,e=[(outer+i)%4 for i in range(4)]
    O=4+outer
    path=[F(a,b),F(b,c),F(c,e)]
    if kind=='Q':return path+[F(b,e),C(O,a,b,e)]
    if kind=='R':return path+[F(a,c),C(O,a,c,e)]
    assert kind=='T'
    L=[]
    for i in (a,b,c,e):
        H=[(M[i][j]-M[O][j])*d[i]+N[i][j] for j in range(3)]
        L.append([2*f*h for f,h in zip((1,3,3),H)]+[-((dot(M[i],M[i])+rad[i]-dot(M[O],M[O]))*d[i]+2*dot(M[i],N[i]))])
    out=path+[det(L)]
    for j in range(4):
        rows=[row for i,row in enumerate(L) if i!=j]
        h=[(-1)**k*det([row[:k]+row[k+1:] for row in rows]) for k in range(4)]
        g=[h[k]-M[O][k]*h[3] for k in range(3)]
        out.append(dot(g,g)-h[3]*h[3])
    return out

def cases(p):
    P=original(p)
    for axis in ['AC','BD']:
        Q=shift(p,P,axis)
        if Q is None:continue
        for j,q in enumerate(Q):yield axis,j,q

def replay(axis='all'):
    from cert_gb import certify
    total=nodes=terms=0
    for ax in ('AC','BD'):
        if axis!='all' and axis!=ax:continue
        for k,o in [('central',0)]+list(itertools.product(('Q','R','T'),(0,1))):
            p=11 if (ax,k,o)==('BD','T',0) else 7
            j=1 if (ax,k)==('AC','central') else 0
            pts=next(q for a,b,q in cases(p) if a==ax and b==j)
            n0=t0=0
            for m in range(16):
                f=system(p,pts,k,o,m)
                inputs=[{e:int(c)%p for e,c in h.items()} for h in f if h]
                n,t,_=certify(p,4,inputs,[{(0,0,0,0):1}])
                n0+=n;t0+=t;total+=1
            nodes+=n0;terms+=t0
            print(ax,k,o,p,j,'PASS',n0,t0,flush=True)
    assert total==(224 if axis=='all' else 112)
    print('TOTAL',total,nodes,terms,flush=True)
if __name__=='__main__':replay(*sys.argv[1:])
