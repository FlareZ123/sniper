#!/usr/bin/env python3
"""Exact projective collar exclusion, GF(p) resultants with fixed degrees.
No external solver.  Every operation is in a polynomial ring over GF(p).
"""
import itertools
from sympy import symbols, Poly
from sympy.polys.rings import ring
from sympy.polys.domains import GF as Field


def original(p):
    a=pow(4,-1,p);b=pow(2,-1,p)
    return [(-a%p,0,0),(0,b,a),(a,0,0),(0,-b%p,a)]

def bases(p,pts):
    inv=lambda x:pow(x%p,-1,p)
    q=lambda x:sum(a*b*b for a,b in zip((1,3,3),x))%p
    dot=lambda x,y:sum(a*b*c for a,b,c in zip((1,3,3),x,y))%p
    add=lambda x,y:tuple((a+b)%p for a,b in zip(x,y))
    sub=lambda x,y:tuple((a-b)%p for a,b in zip(x,y))
    mul=lambda a,x:tuple(a*b%p for b in x)
    assert all(q(sub(pts[i],pts[(i+1)%4]))==1 for i in range(4))
    M=[];U=[];V=[]
    for i in range(4):
        a,b=pts[i],pts[(i+1)%4];d=sub(b,a); e=(1,0,0) if d[0]!=1 else (-1,0,0)
        w=sub(d,e); assert q(w)!=0
        def refl(x):return sub(x,mul(2*dot(w,x)*inv(q(w)),w))
        M.append(mul(inv(2),add(a,b))); U.append(mul(inv(2),refl((0,1,0))));V.append(mul(inv(2),refl((0,0,1))))
        assert q(U[-1])==q(V[-1])==3*inv(4)%p and dot(U[-1],V[-1])==dot(U[-1],d)==dot(V[-1],d)==0
    return pts,M,U,V

# determinant over any commutative polynomial ring; sparse recursive minors.
def det(A):
    n=len(A)
    if n==1:return A[0][0]
    row=min(range(n),key=lambda i:sum(bool(t) for t in A[i]));out=0
    for j,x in enumerate(A[row]):
        if x:out+=(-1)**(row+j)*x*det([a[:j]+a[j+1:] for i,a in enumerate(A) if i!=row])
    return out

def res(f,g,var,m,n):
    # Coefficients in remaining variables, including zero high terms.
    R=f.ring;fs=[];gs=[]
    for P,k,L in [(f,m,fs),(g,n,gs)]:
        for i in range(k+1):
            L.append(R.from_dict({tuple(0 if j==var else t for j,t in enumerate(exp)):coef for exp,coef in P.items() if exp[var]==i}))
        assert all(exp[var]<=k for exp in P)
    # fixed homogeneous Sylvester matrix for x^(m-i)y^i etc.
    mat=[]
    for L,k,count in [(fs,m,n),(gs,n,m)]:
        for j in range(count):mat.append([R.zero]*j+L+[R.zero]*(count-1-j))
    return det(mat)

def collar_pts(p,pts):
    pts,M,U,V=bases(p,pts)
    R,*t=ring('t0,t1,t2,t3',Field(p));d=[1+x*x for x in t];
    N=[tuple(U[i][j]*(1-t[i]*t[i])+2*V[i][j]*t[i] for j in range(3)) for i in range(4)]
    dot=lambda x,y:sum(a*b*c for a,b,c in zip((1,3,3),x,y))
    def F(i,j):
        w=tuple(a-b for a,b in zip(M[i],M[j]));return (dot(w,w)+pow(2,-1,p))*d[i]*d[j]+2*dot(w,N[i])*d[j]-2*dot(w,N[j])*d[i]-2*dot(N[i],N[j])
    # A-C or B-D reflection of outer quad gives equivalence of inner diagonals.
    E={ij:F(*ij) for ij in [(0,1),(1,2),(2,3),(0,3),(0,2)]}
    X=res(E[0,1],E[1,2],1,2,2);Y=res(E[0,3],E[2,3],3,2,2)
    a=res(E[0,2],X,2,2,4);b=res(E[0,2],Y,2,2,4)
    assert all(e[1:]==(0,0,0) and e[0]<=16 for h in (a,b) for e in h)
    aa=[int(a.get((i,0,0,0),0))%p for i in range(17)];bb=[int(b.get((i,0,0,0),0))%p for i in range(17)]
    z=symbols('z'); A=Poly.from_list(aa[::-1],z,modulus=p);B=Poly.from_list(bb[::-1],z,modulus=p)
    G,H,C=A.gcdex(B)
    assert G*A+H*B==C
    ok=C==Poly(1,z,modulus=p) and (aa[-1]!=0 or bb[-1]!=0)
    return ok,pts,aa,bb,[int(x)%p for x in G.all_coeffs()[::-1]],[int(x)%p for x in H.all_coeffs()[::-1]],str(C.as_expr())

def shift(p,pts,axis):
    """All residue shifts about fixed opposite pair. Require affine line
    intersection degree 2 with all roots in F_p (including double roots)."""
    # fix axis 0,2 and shift vertex 3; or fix 1,3 and shift vertex 0
    i,j,k=(0,2,3) if axis=='AC' else (1,3,0)
    a,b,c=[pts[l] for l in (i,j,k)]
    dot=lambda x,y:sum(m*u*v for m,u,v in zip((1,3,3),x,y))%p
    sub=lambda x,y:tuple((u-v)%p for u,v in zip(x,y))
    # W=a+u: 2 dot(u,b-a)=q(b-a); 2 dot(u,c-a)=q(c-a)=1
    d,e=sub(b,a),sub(c,a)
    mat=[[2*m*x%p for m,x in zip((1,3,3),v)] for v in (d,e)]
    rhs=[dot(d,d),dot(e,e)]
    for i0,j0 in itertools.combinations(range(3),2):
        de=(mat[0][i0]*mat[1][j0]-mat[0][j0]*mat[1][i0])%p
        if de:break
    else:return None
    h=3-i0-j0
    def solution(t):
        r,s=[(rhs[l]-mat[l][h]*t)%p for l in range(2)]
        u=[0]*3;u[h]=t
        u[i0]=(r*mat[1][j0]-s*mat[0][j0])*pow(de,-1,p)%p
        u[j0]=(mat[0][i0]*s-mat[1][i0]*r)*pow(de,-1,p)%p
        return tuple(u)
    u0,u1=solution(0),solution(1);v=sub(u1,u0)
    A=dot(v,v);B=2*dot(u0,v)%p;C=(dot(u0,u0)-1)%p
    if A==0:return None
    roots=[t for t in range(p) if (A*t*t+B*t+C)%p==0]
    if len(roots)!=2 and not(len(roots)==1 and (B*B-4*A*C)%p==0):return None
    out=[]
    for t in roots:
        w=tuple((u+v)%p for u,v in zip(a,solution(t)));q=list(pts);q[k]=w
        assert dot(sub(w,c),sub(w,c))==1
        out.append(q)
    return out

def replay():
    cases=set()
    for first,second,p in [('AC','AC',7),('BD','BD',7),('AC','BD',11),('BD','AC',11)]:
        Q=shift(p,original(p),first)
        assert Q is not None
        for q in Q:
            W=shift(p,q,second)
            assert W is not None
            cases.update((p,tuple(w)) for w in W)
    assert len(cases)==6
    for p,q in sorted(cases):
        ok,_,a,b,g,h,_=collar_pts(p,list(q))
        assert ok
        # Independent coefficient-level replay of Bezout identity.
        z=[0]*max(len(a)+len(g)-1,len(b)+len(h)-1)
        for f,c in [(a,g),(b,h)]:
            for i,x in enumerate(f):
                for j,y in enumerate(c):z[i+j]=(z[i+j]+x*y)%p
        assert z[0]==1 and not any(z[1:])
        assert a[-1] or b[-1]
        print(p,q,'PASS',flush=True)
    print('TOTAL',len(cases),flush=True)
if __name__=='__main__':replay()
