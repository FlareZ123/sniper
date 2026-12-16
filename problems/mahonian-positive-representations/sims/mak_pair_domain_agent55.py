"""Exact complete rank-23 anchored-adjacent-pair MAK domain (A55).
Run beside A7/A14 engines; requires numpy, sympy, C++17.
"""
import numpy as np
import sympy as sp
import itertools as it, math, subprocess as sub, tempfile
from pathlib import Path
from fractions import Fraction as Fr
from collections import Counter
from mak_extreme_shell_agent7 import prep
from mak_macro_bound_agent7 import build,PIV
from mak_moments_agent14 import features,null
HERE=Path(__file__).resolve().parent

def restrict(W,N,G,cols):
    A=sp.Matrix(W[:,cols]); A=A[:,list(A.rref()[1])]
    means=sp.Matrix([[sum(A[i,j] for i in rg) for j in range(A.cols)]
                     for rg in (range(24),range(24,144))])
    N0,_,_=null(means)
    U=sp.Matrix(W[:,PIV])*N
    X0=U.gauss_jordan_solve(A*N0)[0]
    K,pv,_=null(G)
    R,yp=(G.rref()[0][:15,:]*X0).T.rref()
    Y=R[:len(yp),:].T
    Z=(sp.eye(32)[:,list(pv)]*Y).row_join(K)
    assert Z.rank()==X0.rank()==Z.row_join(X0).rank()
    assert all(t.q==1 for t in Y)
    assert Y[list(yp),:]==sp.eye(len(yp))
    return A.cols,yp,Y,Z

def data(td):
    X,H,G15=prep(td);N,As,bs,G,b=build()
    ws=[w for n in (4,5) for w in it.permutations(range(n))]
    W45=np.array([features(w) for w in ws]);W=W45[:,:50]
    rank,yp,Y,Z=restrict(W,N,G,list(range(18))+list(range(30,36))+list(range(42,50)))
    assert rank==23 and yp==(2,4,8,9) and Z.cols==21
    assert Y==sp.Matrix([[0,0,0,0],[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,1,0,0],
                         [0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,1,0],[0,0,0,1],
                         [0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0],[-3,-1,-1,-1]])
    Gr=Y.T*sp.Matrix(G15)*Y
    assert Gr==sp.Matrix([[48,36,36,36],[36,32,32,32],[36,32,40,28],[36,32,28,64]])
    D=10000000;lam=[353300,-871002,-259477,1969617,-2220164,11785094]
    Q=[*As[:4],As[4]-As[3],G];B=[*bs[:4],bs[4]-bs[3],b]
    P=Z.T*(sum((i*q for i,q in zip(lam,Q)),sp.zeros(32))-D*G)*Z
    c=Z.T*sum((i*b0 for i,b0 in zip(lam,B)),sp.zeros(32,1))
    L,d=P.LDLdecomposition(hermitian=False)
    assert L*d*L.T==P and all(t>0 for t in d.diagonal())
    assert (c.T*P.inv()*c)[0]/D<1488
    print('primitive rank-four macro sublattice; exact q <=1464',flush=True)
    stream=iter(map(int,(td/'filter.txt').read_text().split()))
    def read(*shape):return np.array([next(stream) for _ in range(math.prod(shape))],dtype=np.int64).reshape(shape)
    next(stream);read(15);read(15,15);assert np.array_equal(read(15,15),G15)
    a=read(15);b0=read(15,15);d0=read(15,15,15);cc=read(2);cl=read(2,15)
    slopes=[[read(next(stream),16) for g in range(4)] for o in (0,1)]
    support=read(next(stream),20);assert next(stream,None) is None
    return X,H,G15,W45,ws,np.array(Y,dtype=np.int64),Gr,a,b0,d0,cc,cl,slopes,support

def directions(td,Y,Gr,a,B0,D0,cc,cl,slopes,support):
    ar=Y.T@a;br=Y.T@B0@Y;dr=np.einsum('ijk,ia,jb,kc->abc',D0,Y,Y,Y,optimize=True)
    clr=cl@Y;sr=np.column_stack([support[:,:5],support[:,5:]@Y])
    lr=[[np.column_stack([r[:,0],r[:,1:]@Y]) for r in ll] for ll in slopes]
    L,d=Gr.LDLdecomposition(hermitian=False)
    L=[[Fr(x) for x in row] for row in L.tolist()];d=[Fr(d[i,i]) for i in range(4)]
    assert all(t>0 for t in d)
    v=[0]*4;cnt=Counter();qmax=1464;out=(td/'dirs.txt').open('w')
    def ceil(x,y):return -((-x)//y)
    def handle(q):
        cnt['all']+=1;y=Y@v;z=np.array(v);ca,cb=map(int,cc+clr@z)
        u=int(ar@z+z@br@z+np.einsum('i,j,k,ijk->',z,z,z,dr))
        if u%math.gcd(ca,cb,5184):return
        cnt['mod']+=1;lim=sr[:,2:4]-(sr[:,4]+sr[:,5:]@z)[:,None]
        lo=[-10**9]*2;hi=[10**9]*2
        for (aa,bb),(l,h) in zip(sr[:,:2],lim):
            aa,bb,l,h=map(int,(aa,bb,l,h))
            if aa==0:lo[1]=max(lo[1],ceil(l,bb));hi[1]=min(hi[1],h//bb)
            if bb==0:lo[0]=max(lo[0],ceil(l,aa));hi[0]=min(hi[0],h//aa)
        assert all(abs(x)<100000 for x in lo+hi)
        if any(l>h for l,h in zip(lo,hi)):return
        cnt['support']+=1
        m=[[int(np.min(r[:,0]+r[:,1:]@z)) for r in ll] for ll in lr];pairs=[]
        for al in range(lo[0],hi[0]+1):
            bl,bh=lo[1],hi[1]
            for (aa,bb),(l,h) in zip(sr[:,:2],lim):
                aa,bb,l,h=map(int,(aa,bb,l,h));l-=aa*al;h-=aa*al
                if bb>0:bl=max(bl,ceil(l,bb));bh=min(bh,h//bb)
                elif bb<0:bl=max(bl,ceil(-h,-bb));bh=min(bh,(-l)//(-bb))
                elif l>0 or h<0:bl,bh=1,0;break
            for be in range(bl,bh+1):
                t=min(m[0][g]+(g//2)*al-(g%2)*be for g in range(4))
                s=min(m[1][g]+(g//2)*al-(g%2)*be for g in range(4))
                if u+ca*al+cb*be+5184*(s-t)==0:pairs.append((al,be,-t,s))
        if pairs:
            cnt['slope']+=1;cnt['pairs']+=len(pairs);cnt['maxq']=max(cnt['maxq'],q)
            out.write(' '.join(map(str,[q,u,ca,cb,*map(int,y),len(pairs),*(i for p in pairs for i in p)]))+'\n')
    def rec(k,rem):
        if k<0:
            q=int((sp.Matrix(v).T*Gr*sp.Matrix(v))[0]);assert 0<=q<=qmax
            if q%24==0:handle(q)
            return
        c=sum(L[j][k]*v[j] for j in range(k+1,4));r=rem/d[k]
        m,den=c.numerator,c.denominator;t=r*den*den;t=math.isqrt(t.numerator//t.denominator)
        for z in range((-t-m+den-1)//den,(t-m)//den+1):
            v[k]=z;cost=d[k]*(z+c)**2
            if cost<=rem:rec(k-1,rem-cost)
        v[k]=0
    rec(3,Fr(qmax));out.close();print(cnt)
    assert cnt==Counter(all=4961,mod=2919,support=2919,slope=1845,pairs=6403,maxq=1440)

def identify(ws,W45,rows,X,H,G15):
    W=W45[:,:50];index={w:i for i,w in enumerate(ws)}
    rev=[index[w[::-1]] for w in ws]
    assert all(W45[i,50]+W45[j,50]==len(ws[i])*(len(ws[i])-1)//2 for i,j in enumerate(rev))
    vals=[W[:,i+30]-W[:,j+30] for i,j in [(2,4),(3,4),(2,1),(3,1)]]
    t=np.array([sum(x<w[0] for x in w[1:]) for w in ws])
    asc=np.array([int(w[0]<w[1]) for w in ws])
    vals.extend([-t+asc+W[:,30]+2*W[:,32],-t+asc+W[:,30]+W[:,32]+W[:,33]])
    expect={tuple(np.zeros(len(ws),dtype=int)):0}
    for i,v in enumerate(vals):
        q=48 if i<4 else 288
        expect[tuple(v)]=q;expect[tuple(-v[rev])]=q
    assert len(expect)==13
    found={}
    for q,*r in rows:
        y=np.array(r[:15]);p=np.array(r[15:]);assert len(r)==34 and y@G15@y==q
        sig=tuple(W@(X[:,:15]@y+H@p));assert sig not in found;found[sig]=q
    assert found==expect
    print('All-order formula signatures exactly identified:',Counter(found.values()))

def main():
    with tempfile.TemporaryDirectory() as temp:
        td=Path(temp);X,H,G15,W45,ws,*args=data(td)
        directions(td,*args)
        exe=td/'census'
        sub.run(['g++','-std=c++17','-O3',str(HERE/'mak_extreme_census_agent7.cpp'),'-o',str(exe)],check=True)
        result=sub.run([str(exe),str(td/'census.txt'),str(td/'dirs.txt'),'0','1464'],check=True,text=True,stdout=sub.PIPE).stdout
        print(result)
        totals=[list(map(int,l.split()[2:])) for l in result.splitlines() if l.startswith('TOTAL ')]
        assert list(map(sum,zip(*totals)))==[1845,2330054,5994726,4725741,43,13]
        rows=[list(map(int,l.split()[1:])) for l in result.splitlines() if l.startswith('SOLUTION ')]
        identify(ws,W45,rows,X,H,G15)
        print('PASS: complete rank-23 domain, 13 all-order laws')
if __name__=='__main__':main()
