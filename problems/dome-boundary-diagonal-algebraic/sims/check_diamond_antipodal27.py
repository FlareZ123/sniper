"""Exact projective hyperplane rank certificates for t=3 diamond strata.
Requires sympy and numpy. Run python3 check_diamond_antipodal27.py.
No external data. All computations are integer polynomial or finite-field.
"""
from sympy.polys.rings import ring
from sympy import ZZ, GF
import numpy as np

R,x,y,z=ring("x,y,z",ZZ)
w=x+z+1-y

def arc(X,Y,Z,T,k):
    d=4-X
    M=X+Y-1; N=X+Z-1
    B=4*X*Y-M*M; E=4*X*Z-N*N
    J=2*X*(Y+Z-T)-M*N; G=B*E-J*J
    a=Y-X+1; b=Z-X+1
    c0,c1=R.one,2-X
    for _ in range(2,k+1):
        c0,c1=c1,2*(2-X)*c1-d*d*c0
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

def degree(f):
    return max(map(sum,f.monoms()))

def monoms(d):
    return [(i,j,d-i-j) for i in range(d,-1,-1)
            for j in range(d-i,-1,-1)]

def modrank(M,p):
    m,n=M.shape
    r=0
    for j in range(n):
        piv=np.flatnonzero(M[r:,j])
        if not len(piv): continue
        k=r+int(piv[0])
        M[[r,k]]=M[[k,r]]
        M[r,j:]=M[r,j:]*pow(int(M[r,j]),-1,p)%p
        if r+1<m:
            M[r+1:,j:]=(M[r+1:,j:]-M[r+1:,j,None]*M[None,r,j:])%p
        r+=1
        if r==m: break
    return r

def certificate(fs,p,D):
    F,X,Y,Z=ring("x,y,z",GF(p))
    h=X+2*Y+3*Z
    ds=[degree(g) for g in fs]
    polys=[]
    for g,d in zip(fs,ds):
        hp=[h**i for i in range(d+1)]
        g1=F.zero
        for (i,j,k),v in g.items():
            g1+=v*X**i*Y**j*Z**k*hp[d-i-j-k]
        assert all(sum(a)==d for a in g1.monoms())
        polys.append(g1)
    ms=monoms(D); mi={m:i for i,m in enumerate(ms)}
    rows=[]
    for g,e in zip(polys,ds):
        for i,j,k in monoms(D-e):
            r=np.zeros(len(ms),np.int64)
            for (a,b,c),v in g.items():
                r[mi[(a+i,b+j,c+k)]]=int(v)%p
            rows.append(r)
    M=np.array(rows)
    return (M.shape,modrank(M,p))

def main():
    A=[arc(x,y,w,3,k) for k in (1,2)]
    C=[arc(z,y,w,3,k) for k in (1,2)]
    B=[arc(y,z,x,1,k) for k in (1,2)]
    D=[arc(w,x,z,1,k) for k in (1,2,3)]
    B[0]=B[0].exquo((x-1)**2*(z-1)**2)
    D[0]=D[0].exquo((x-1)**2*(z-1)**2)
    cases=[
        ((1,1,1,3),(8,4,8,14),18,(267,190)),
        ((1,1,2,2),(8,4,12,12),22,(442,276)),
        ((1,2,1,2),(8,12,8,12),26,(620,378)),
        ((2,1,2,1),(12,4,12,4),18,(296,190)),
    ]
    for p in (101,103):
        for (a,b,c,d),ds,m,shape in cases:
            fs=[A[a-1],B[b-1],C[c-1],D[d-1]]
            assert tuple(map(degree,fs))==ds
            got,r=certificate(fs,p,m)
            assert got==shape and r==shape[1],(p,(a,b,c,d),got,r)
            print(p,(a,b,c,d),ds,m,got,r,"PASS")

if __name__=="__main__":
    main()
