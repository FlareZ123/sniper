"""Exact certificates for equal opposite center-distance strata.
Requires SymPy and NumPy. Uses only integer polynomials and F_101.
"""
import itertools
import sympy as sp
from sympy.polys.rings import ring
from sympy import ZZ, GF
import numpy as np

R,x,y,z,t=ring('x,y,z,t',ZZ)

def arc(X,Y,Z,T,k):
    d=4-X; M=X+Y-1; N=X+Z-1
    B=4*X*Y-M*M; E=4*X*Z-N*N
    J=2*X*(Y+Z-T)-M*N; G=B*E-J*J
    a=Y-X+1; b=Z-X+1
    c0,c1=R.one,2-X
    for _ in range(2,k+1): c0,c1=c1,2*(2-X)*c1-d*d*c0
    c=c1
    f=(d*(B*E*d**(2*k)-c*c*J*J-(d**(2*k)-c*c)*G)
       -X*d**(2*k)*(a*a*E+b*b*B)+2*X*a*b*c*J*d**k)
    P=f*f-4*(X*d**k*a*b-d*c*J)**2*(d**(2*k)-c*c)*G
    for factor,n in [(X,4),(d,4*k)]:
        for _ in range(n):
            q,r=P.div(factor)
            if r: break
            P=q
    return P.primitive()[1]

def degree(f): return max(map(sum,f.monoms()))

def exact_factors(f):
    ring0=f.ring
    c,facs=sp.factor_list(f.as_expr())
    fs=[(ring0.from_expr(g),m) for g,m in facs]
    prod=ring0.ground_new(c)
    for g,m in fs: prod*=g**m
    assert prod==f
    return fs

def modrank(M,p):
    m,n=M.shape; r=0
    for j in range(n):
        piv=np.flatnonzero(M[r:,j])
        if not len(piv): continue
        k=r+int(piv[0]); M[[r,k]]=M[[k,r]]
        M[r,j:]=M[r,j:]*pow(int(M[r,j]),-1,p)%p
        if r+1<m:
            M[r+1:,j:]=(M[r+1:,j:]-M[r+1:,j,None]*M[None,r,j:])%p
        r+=1
        if r==m: break
    return r

def monoms(d):
    return [(i,j,d-i-j) for i in range(d,-1,-1)
            for j in range(d-i,-1,-1)]

def hyper(fs,p,D):
    F,X,Y,Z=ring('x,y,z',GF(p)); h=X+2*Y+3*Z
    ds=[degree(g) for g in fs]; polys=[]
    for g,d in zip(fs,ds):
        hp=[h**i for i in range(d+1)];g1=F.zero
        for (i,j,k),v in g.items():
            g1+=v*X**i*Y**j*Z**k*hp[d-i-j-k]
        assert all(sum(a)==d for a in g1.monoms())
        polys.append(g1)
    ms=monoms(D); mi={m:i for i,m in enumerate(ms)}; rows=[]
    for g,e in zip(polys,ds):
        for i,j,k in monoms(D-e):
            row=np.zeros(len(ms),np.int64)
            for (a,b,c),v in g.items():
                row[mi[(a+i,b+j,c+k)]]=int(v)%p
            rows.append(row)
    M=np.array(rows); return M.shape,modrank(M,p)

PATTERNS=[(1,1,1,3),(1,1,2,2),(1,2,1,2),(2,1,2,1)]

def y_equals_w(p):
    S,X,Y,Z=ring('x,y,z',ZZ)
    r=2*(X+Z)-1-(X-Z)**2; q=X+Z+1-2*Y; n=3*r-q*q
    def subst(f,swap=False):
        m=f.degree(t); f1=S.zero
        for (i,j,k,l),v in f.items():
            assert k==0
            f1+=v*(Z if swap else X)**i*Y**j*n**l*r**(m-l)
        return f1.primitive()[1]
    def parts(k,swap=False):
        fs=[]
        for g,_ in exact_factors(arc(x,y,y,t,k)):
            h=subst(g,swap)
            fs.extend(h0 for h0,_ in exact_factors(h))
        fs.sort(key=degree)
        assert list(map(degree,fs))==([4,8] if k==1 else [5,10])
        return fs
    A={k:parts(k) for k in (1,2)}
    C={k:parts(k,True) for k in (1,2)}
    B={k:S.from_dict({m[:3]:v for m,v in arc(y,z,x,1,k).items()})
       for k in (1,2,3)}
    B[1]=B[1].exquo((X-1)**2*(Z-1)**2)
    for a,b,c,d in PATTERNS:
        for i,j in itertools.product(range(2),repeat=2):
            fs=[A[a][i],C[c][j],B[b]]+([B[d]] if d!=b else [])
            ds=list(map(degree,fs)); D=sum(sorted(ds)[:3])-2
            shape,rank=hyper(fs,p,D)
            assert rank==shape[1],(a,b,c,d,i,j,shape,rank)
            print('y=w',p,(a,b,c,d),i,j,ds,D,shape,rank,'PASS')

def x_equals_z(p):
    S,X,Y,W=ring('x,y,w',ZZ)
    r=4*X-1; u=2*X+1-2*Y; v=2*X+1-2*W
    L=12*r-4*u*v; K=12*r*(u-v)**2
    def mul(a,b):
        c,d=a; e,f=b
        return (c*e-K*d*f,c*f+d*e+L*d*f)
    def norm(k):
        F=arc(x,y,z,t,k); m=F.degree(t)
        powers=[(S.one,S.zero)]
        for _ in range(m): powers.append(mul(powers[-1],(S.zero,S.one)))
        c,d=S.zero,S.zero
        for (i,j,k0,l),a in F.items():
            fac=a*X**i*Y**j*W**k0*(4*r)**(m-l)
            c+=fac*powers[l][0]; d+=fac*powers[l][1]
        n=c*c+L*c*d+K*d*d
        for _ in range(20):
            q,rem=n.div(r)
            if rem: break
            n=q
        return n.primitive()[1]
    def bfactors(k,swap=False):
        out=[]
        for g,_ in exact_factors(arc(y,x,x,1,k)):
            if g in (x-1,1-x): continue
            assert all(i[2:]==(0,0) for i in g.monoms())
            f=S.from_dict({(i,0,j) if swap else (i,j,0):v for (i,j,_,_),v in g.items()})
            deg=f.degree(2 if swap else 1)
            lc=[(m,v) for m,v in f.items() if m[2 if swap else 1]==deg]
            assert len(lc)==1 and lc[0][0][0]==0
            assert lc[0][1]%p!=0
            out.append(f)
        out.sort(key=lambda f:f.degree(2 if swap else 1))
        assert [f.degree(2 if swap else 1) for f in out]=={1:[1,2],2:[3,6],3:[2,3,4]}[k]
        return out
    def mat(N,B,D,x0):
        F,y0,w0=ring('y,w',GF(p))
        def specialise(f):
            return sum((v*pow(x0,i,p)*y0**j*w0**k for (i,j,k),v in f.items()),F.zero)
        b=specialise(B); d=specialise(D); n=specialise(N)
        by=B.degree(1); dw=D.degree(2)
        assert b.degree(y0)==by and d.degree(w0)==dw
        b=b.monic(); d=d.monic(); n=n.div([b,d])[1]
        basis=[(i,j) for i in range(by) for j in range(dw)]
        ind={m:i for i,m in enumerate(basis)}
        M=np.zeros((len(basis),len(basis)),np.int64)
        for i,j in basis:
            q=(y0**i*w0**j*n).div([b,d])[1]
            for m,v in q.items(): M[ind[m],ind[(i,j)]]=int(v)%p
        return len(basis),modrank(M,p)
    Ns={k:norm(k) for k in (1,2)}
    assert [degree(Ns[k]) for k in (1,2)]==[24,32]
    B={k:bfactors(k) for k in (1,2,3)}
    D={k:bfactors(k,True) for k in (1,2,3)}
    for a,b,c,d in PATTERNS:
        for i,j in itertools.product(range(len(B[b])),range(len(D[d]))):
            n,rank=mat(Ns[a],B[b][i],D[d][j],2)
            assert n==rank,(a,b,c,d,i,j,n,rank)
            print('x=z',p,(a,b,c,d),i,j,n,rank,'PASS')

if __name__=='__main__':
    y_equals_w(101)
    x_equals_z(101)
