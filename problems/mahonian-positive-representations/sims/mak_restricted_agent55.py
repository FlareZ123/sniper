"""Exact restricted-domain filter input. Dependencies: A7/A14 checked moment,
macro and slope constructors. Run from sims; prep() generates filter.txt and census.txt.
The rounding below is outward/necessary, not a floating decision.
"""
import itertools as it
import math
import sys
from pathlib import Path
import numpy as np
import sympy as sp
from mak_moments_agent14 import features,null
from mak_macro_bound_agent7 import build,PIV
from mak_macro_shells_agent14 import h0_matrix
from mak_extreme_shell_agent7 import prep

N,As,bs,G,b=build()
W=np.array([features(w)[:50] for n in (4,5) for w in it.permutations(range(n))])
K,pv,_=null(G);R=G.rref()[0][:15,:]
U=sp.Matrix(W[:,PIV])*N
BASE=list(range(24))+list(range(30,36))+list(range(42,50))
Q=[*As[:4],As[4]-As[3],G];B=[*bs[:4],bs[4]-bs[3],b]
D=100000;lam=(7950,-7240,38710,-25420,26855,90393)
A=sum((i*q for i,q in zip(lam,Q)),sp.zeros(32))/D
c=sum((i*b0 for i,b0 in zip(lam,B)),sp.zeros(32,1))/D
H=h0_matrix();HS=sp.Matrix(W@H);assert HS.rank()==19
Hmap=HS.gauss_jordan_solve(U*K)[0];assert HS*Hmap==U*K
assert all(x.q==1 for x in Hmap)

def restrict(cols):
    V=sp.Matrix(W[:,cols]);V=V[:,list(V.rref()[1])]
    means=sp.Matrix([[sum(V[i,j] for i in rg) for j in range(V.cols)] for rg in (range(24),range(24,144))])
    N0,_,_=null(means);X0=U.gauss_jordan_solve(V*N0)[0]
    M,yp=(R*X0).T.rref();Y=M[:len(yp),:].T
    Z=(sp.eye(32)[:,list(pv)]*Y).row_join(K)
    assert Z.rank()==X0.rank()==Z.row_join(X0).rank()
    assert all(t.q==1 for t in Y) and Y[list(yp),:]==sp.eye(len(yp))
    g=Y.T*G[list(pv),list(pv)]*Y
    return Y,Z,g

Ybase,_,_=restrict(BASE)
assert Ybase.cols==7
# Verify excluded macro span exactly, including the equation on y14.
Cbase=sp.zeros(8,15);Cbase[0,2]=1;Cbase[0,3]=-1
for j,k in enumerate([5,6,10,11,12,13],1):Cbase[j,k]=1
for k,v in {14:1,0:1,1:1,2:3,4:1,7:1,8:1,9:1}.items():Cbase[7,k]=v
assert Cbase.rank()==8 and Cbase*Ybase==sp.zeros(8,7)

def read_filter(path):
    st=iter(map(int,Path(path).read_text().split()));get=lambda n:[next(st) for _ in range(n)]
    get(1+15+225+225);a=sp.Matrix(get(15));b0=sp.Matrix(15,15,get(225));D0=np.array(get(3375),dtype=object).reshape(15,15,15);cc=get(2);cl=sp.Matrix(2,15,get(30))
    slopes=[[[] for _ in range(4)] for _ in range(2)]
    for o in range(2):
        for gi in range(4):
            slopes[o][gi]=[get(16) for _ in range(next(st))]
    sup=[get(20) for _ in range(next(st))];assert next(st,None) is None
    return a,b0,D0,cc,cl,slopes,sup

def cap_bound(Y,Z,slopes):
    d=Y.cols;p=Z.T*(A-G)*Z;cr=Z.T*c
    ld,dd=p.LDLdecomposition(hermitian=False);assert all(t>0 for t in dd.diagonal())
    v=p.inv();mu=-v*cr;C=(mu.T*p*mu)[0];qrow=-2*b.T*Z
    ph=sp.zeros(19,d).row_join(Hmap);rr=[[],[]]
    for o in range(2):
        for gi,sl in enumerate(slopes[o]):
            for s in sl:
                row=(sp.Matrix(1,15,s[1:])*Y).row_join(sp.zeros(1,17))+(gi//2)*ph[11,:]-(gi%2)*ph[12,:]+(ph[13,:] if o==0 else -ph[18,:])
                rr[o].append((s[0],row))
    a=(qrow*v*qrow.T)[0];h=(qrow*mu)[0];assert a>0
    v0=v-v*qrow.T*qrow*v/a;muq=v*qrow.T/a;data=[]
    for s0,r0 in rr[0]:
        for s1,r1 in rr[1]:
            M=r0.col_join(r1);V=M*v0*M.T
            if V.det()==0:
                data.append((1/a,1-2*h/a,h*h/a-C));continue
            assert V[0,0]>0 and V.det()>0
            l=M*muq;k=sp.Matrix([s0,s1])+M*(mu-muq*h);Vi=V.inv()
            data.append((1/a+(l.T*Vi*l)[0],1-2*h/a+2*(l.T*Vi*k)[0],h*h/a-C+(k.T*Vi*k)[0]))
    qmax=24*int(C//24)
    while qmax>=0:
        if any(aa*qmax*qmax+bb*qmax+cc<=0 or 2*aa*qmax+bb<0 for aa,bb,cc in data):break
        qmax-=24
    assert qmax>=0 and all(aa*(qmax+24)**2+bb*(qmax+24)+cc>0 and 2*aa*(qmax+24)+bb>=0 for aa,bb,cc in data)
    return qmax

def lll(g):
    d=g.rows;T=sp.eye(d)
    def gs():return (T.T*g*T).LDLdecomposition(hermitian=False)
    k=1;L,D=gs()
    while k<d:
        for j in range(k-1,-1,-1):
            t=int(sp.floor(L[k,j]+sp.Rational(1,2)))
            if t:T[:,k]-=t*T[:,j];L,D=gs()
        if D[k,k]>=(sp.Rational(3,4)-L[k,k-1]**2)*D[k-1,k-1]:k+=1
        else:T.col_swap(k,k-1);L,D=gs();k=max(1,k-1)
    assert abs(T.det())==1
    return T

def project(ar,cr,V,L):
    d=L.cols;K0=ar[d:,d:];J=ar[:d,d:];ki=K0.inv();a=cr[:d,:];b0=cr[d:,:]
    ld,dd=ar.LDLdecomposition(hermitian=False);assert all(t>0 for t in dd.diagonal())
    S=ar[:d,:d]-J*ki*J.T;l=a-J*ki*b0;k=-(b0.T*ki*b0)[0]
    n=V.rows;M=sp.zeros(d+n+1);M[:d,:d]=S;M[:d,-1]=l;M[-1,:d]=l.T;M[-1,-1]=k
    if n:
        ld,dd=(V*ki*V.T).LDLdecomposition(hermitian=False);assert all(t>0 for t in dd.diagonal())
        T=(V*ki*J.T-L).row_join(sp.eye(n)).row_join(V*ki*b0)
        M+=T.T*(V*ki*V.T).inv()*T
    return M

def make(cols,work):
    a,b0,D0,cc,cl,slopes,sup=read_filter(work/'filter.txt')
    Y,Z,g=restrict(BASE+cols);d=Y.cols;assert d== (8 if len(cols)==1 else 11)
    assert Z.cols==d+17
    qmax=min(1872,cap_bound(Y,Z,slopes)) # inherited A14 full-class exact cap
    assert qmax==({24:1752,25:1656,26:1704,27:1848,28:1704,29:1728}[cols[0]] if len(cols)==1 else 1872)
    T=lll(g);Y=Y*T;g=T.T*g*T;Z=(sp.eye(32)[:,list(pv)]*Y).row_join(K)
    ar=Z.T*A*Z;cr=Z.T*c
    ph=sp.zeros(19,d).row_join(Hmap);r=-b.T*Z/12
    R1=r.col_join(ph[11,:]).col_join(ph[12,:]).col_join(ph[13,:]).col_join(ph[18,:]);assert R1[:,d:].rank()==5
    M0=project(ar,cr,R1[:0,d:],R1[:0,:d]);M1=project(ar,cr,R1[:1,d:],R1[:1,:d]);M5=project(ar,cr,R1[:,d:],R1[:,:d])
    cap=[math.isqrt(int(sp.floor(qmax*g.inv()[i,i]))) for i in range(d)]
    S=M0[:d,:d];l=M0[:d,-1];mu=-S.inv()*l;radius=(l.T*S.inv()*l)[0]-M0[-1,-1]
    scale=10**6;wscale=10**5
    # Safety: prove bounds on all fixed-width arithmetic used in the filter.
    def small(x):assert abs(int(x))<2**62;return int(x)
    def large(x):assert 0<=int(x)<2**126;return int(x)
    def lin_bound(row):return abs(int(row[0]))+sum(abs(int(x))*m for x,m in zip(row[1:],cap))
    def ell(G,mu,rad):
        L,ds=G.LDLdecomposition(hermitian=False);assert all(t>0 for t in ds.diagonal())
        T=L.T;off=-T*mu
        A=T.applyfunc(lambda x:int(sp.floor(x*scale)));b=off.applyfunc(lambda x:int(sp.floor(x*scale)))
        w=[int(sp.floor(x*wscale)) for x in ds.diagonal()];assert min(w)>0
        err=[1+sum(cap[i:]) for i in range(d)];budget=large(sp.floor(rad*wscale*scale**2))
        for i in range(d):
            bound=small(abs(b[i])+sum(abs(A[i,j])*cap[j] for j in range(i,d)))
            assert A[i,i]==scale
            small(bound+math.isqrt(budget//w[i])+err[i]+scale+2)
            large(w[i]*bound*bound)
        return [budget,*w,*err,*b,*list(A)]
    def poly(M,bounds):
        v=[int(sp.floor((M[i,j] if i==j else 2*M[i,j])*scale)) for i in range(M.rows) for j in range(i,M.cols)]
        large(sum(abs(c)*bounds[i]*bounds[j] for c,(i,j) in zip(v,((i,j) for i in range(M.rows) for j in range(i,M.cols)))))
        large(sum(bounds)**2);return v
    # Exact Python integer contraction; no machine-width tensor overflow.
    yy=np.array(Y,dtype=object);D0=np.vectorize(int,otypes=[object])(D0);yy=np.vectorize(int,otypes=[object])(yy)
    dr=np.tensordot(D0,yy,axes=(0,0));dr=np.tensordot(dr,yy,axes=(0,0));dr=np.tensordot(dr,yy,axes=(0,0))
    # First contraction leaves j,k,a; second k,a,b; third a,b,c.
    assert dr.shape==(d,d,d)
    aa=list(Y.T*a);bb=Y.T*b0*Y;cl0=cl*Y
    slope=[];slmax=0
    for o in range(2):
        for gi in range(4):
            slope.append(len(slopes[o][gi]))
            for row in slopes[o][gi]:
                v=row[:1]+list(sp.Matrix(1,15,row[1:])*Y);slmax=max(slmax,lin_bound(v));slope+=v
    srows=[row[:5]+list(sp.Matrix(1,15,row[5:])*Y) for row in sup]
    lim=[]
    for j in range(2):
        lim.append(min((max(abs(r[2]),abs(r[3]))+lin_bound(r[4:]))//r[j]+1 for r in srows if r[j]>0 and r[1-j]==0))
    assert max(lim)+slmax+sum(lim)<10**9
    for r in srows:small(max(abs(r[2]),abs(r[3]))+lin_bound(r[4:])+abs(r[0])*lim[0]+abs(r[1])*lim[1]+abs(r[1])+1)
    tmax=slmax+sum(lim);p1=poly(M1,cap+[qmax//24,1]);p5=poly(M5,cap+[qmax//24,*lim,tmax,tmax,1])
    ub=sum(abs(aa[i])*cap[i] for i in range(d))+sum(abs(bb[i,j])*cap[i]*cap[j] for i in range(d) for j in range(d))+sum(abs(dr[i,j,k])*cap[i]*cap[j]*cap[k] for i in range(d) for j in range(d) for k in range(d))
    cmax=[abs(cc[i])+sum(abs(cl0[i,j])*cap[j] for j in range(d)) for i in range(2)]
    small(ub+cmax[0]*lim[0]+cmax[1]*lim[1]+10368*tmax)
    small(sum(abs(g[i,j])*cap[i]*cap[j] for i in range(d) for j in range(d)))
    ycap=[sum(abs(Y[i,j])*cap[j] for j in range(d)) for i in range(15)];assert max(ycap)<2**20
    small(sum(ycap)*10);assert max(lim+[tmax])<2**20
    vals=[d,qmax,*cap,*list(Y),*list(g),*ell(g,sp.zeros(d,1),qmax),*ell(S,mu,radius),*p1,*p5,*aa,*list(bb),*dr.ravel(),*cc,*list(cl0),*slope,len(srows),*(x for row in srows for x in row)]
    assert all(int(x)==x for x in vals)
    # Only the two ellipsoid budgets are 128-bit input fields; other fields fit int64.
    assert sum(abs(int(x))>=2**62 for x in vals)<=2
    for x in vals:assert abs(int(x))<2**126
    path=work/('data'+(str(cols[0]) if len(cols)==1 else 'LA')+'.txt')
    path.write_text(' '.join(map(str,vals))+'\n')
    print('domain',cols,'rank',d+19,'macro',d,'cap',qmax,'integer bounds',lim,tmax,'data',path,flush=True)

if __name__=='__main__':
    work=Path(sys.argv[1]).resolve();work.mkdir(parents=True,exist_ok=True)
    if not (work/'filter.txt').is_file():prep(work)
    cases=[list(map(int,sys.argv[2:]))] if len(sys.argv)>2 else [[i] for i in range(24,30)]+[list(range(24,30))]
    for cols in cases:make(cols,work)
