#!/usr/bin/env python3
"""Exact integer certificates for the aligned equal-row pair theorem.
No external libraries. Sparse rings check universal inequalities; dense
univariate rings check the finite-parameter infinite tails; integer endpoint
transforms check the remaining finite region. Independent determinants are
also compared on representative shapes.
"""
from math import factorial as fac, comb, prod
from itertools import permutations

class Poly:
    def __init__(self, terms):
        self.terms = {k:v for k,v in terms.items() if v}
    @staticmethod
    def lift(x):
        return x if isinstance(x,Poly) else Poly({(0,0,0):x})
    def __add__(self, other):
        out = self.terms.copy()
        for k,v in self.lift(other).terms.items(): out[k]=out.get(k,0)+v
        return Poly(out)
    __radd__=__add__
    def __neg__(self): return Poly({k:-v for k,v in self.terms.items()})
    def __sub__(self, other): return self+-self.lift(other)
    def __rsub__(self, other): return self.lift(other)+-self
    def __mul__(self, other):
        out={}
        for k,v in self.terms.items():
            for j,w in self.lift(other).terms.items():
                b=tuple(x+y for x,y in zip(k,j));out[b]=out.get(b,0)+v*w
        return Poly(out)
    __rmul__=__mul__
    def __pow__(self,n):
        out=self.lift(1)
        for _ in range(n):out=out*self
        return out

def signs():
    X,Y,Z=(Poly({tuple(int(i==j) for i in range(3)):1}) for j in range(3))
    q,r=3+X,3+Y;a=q+r-1;A=a-1;den=a*(a+1)*(a+2);num=(q+1)*q*r
    P1=A*q;R0=-(A+1)*((r+1)*A-2*q);R1=(r+1)*A-2*q*(A+2)
    checks=[den*P1+2*num*R1,den*P1*(A-1)+2*num*R0]
    for first in (True,False):
        y=2+Z
        if first:u,v=1+X,1+X+Y
        else:u,v=1+X+Y,1+Y
        q,r=y+u,y+v;a=y+u+v;A=a-1;den=a*(a+1)*(a+2);num=q*r
        if first:m,M,s,w=q,r,u,v
        else:m,M,s,w=r,q,v,u
        P0=A*(A-1)*(v-1);P1=A*((A-1)*q+v-1);P2=A*q
        b2=(u+2)*(a+2)-(u+1)*(q+1)
        b1=(q+y)*(a+2)+(q+1)*(q-2*y+2);b0=2*q*(q+1)
        S0=b2*A*A-b1*A+b0;S1=b1*A-2*b0;S2=b0
        R0=-(A+1)*S0;R1=S0-(A+1)*S1;R2=S1-(A+1)*S2
        ps=[(m-1)*den*P0+den*P1*w*s,(m-1)*den*P0+den*w*(P0*M+P1),den*P1,den*P2]
        zs=[(m-1)*num*R0,(m-1)*num*R0,num*R1,num*R2]
        checks.extend(A*A*(p+z)-p for p,z in zip(ps,zs))
    sizes=[];constants=[]
    for p in checks:
        assert min(p.terms.values())>0 and p.terms[(0,0,0)]>0
        sizes.append(len(p.terms));constants.append(p.terms[(0,0,0)])
    assert sizes==[19,27,266,279,160,118,268,268,161,119]
    assert constants==[1080,3960,9504,9504,756,5238,9504,9504,756,5238]
    assert 4**20*80**12>100*5**20*fac(20)
    assert 4**100>2*201*101*120**24 and 101**26<4*100**26
    print('PASS universal sign certificates',len(checks),'positive coefficients',sum(sizes))

# Polynomials as dense ascending coefficient lists.
def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def sc(a,c): return [c*x for x in a]
def sub(a,b): return add(a,sc(b,-1))
def mul(a,b):
    o=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):o[i+j]+=x*y
    return o
def pw(a,n):
    z=[1]
    for _ in range(n):z=mul(z,a)
    return z
def pp(v):
    z=[1]
    for a in v:z=mul(z,a)
    return z
def zzmul(a,b):
    o=[[0] for _ in range(len(a)+len(b)-1)]
    for i,x in enumerate(a):
        for j,y in enumerate(b):o[i+j]=add(o[i+j],mul(x,y))
    return o
def zzprod(v):
    z=[[1]]
    for a in v:z=zzmul(z,a)
    return z
def zzadd(a,b):return [add(a[i] if i<len(a) else [0],b[i] if i<len(b) else [0]) for i in range(max(len(a),len(b)))]
def zscale(a,b):return [mul(x,b) for x in a]

def symbolic(q,y):
    # r=100+X, q fixed, r>=q. H is K times F(A,Z-1).
    r=[100,1];a=add(r,[q-y]);A=add(a,[-1]);s=q-y;d=s+(2 if y==1 else 3)
    K=fac(q+1)*fac(q)*fac(y-1)
    Dscaled=sc(pp(add(r,[i]) for i in range(1,2*q+1)),fac(y-1))
    L=zzprod(([A[0]-i,A[1]],[i]) for i in range(y,q))
    U=zzprod(([s-1-k],add(r,[k])) for k in range(s))
    if y==1:
        Bscaled=sc(pp(add(r,[i]) for i in range(q+2,2*q+1)),fac(q+1))
        P=[mul(A,add(A,[-q])),sc(A,q)]
        S0=sub(mul(add(r,[1]),A),[2*q])
        R=[sc(mul(add(A,[1]),S0),-1),sub(S0,sc(add(A,[1]),2*q)),[2*q]]
    else:
        Bscaled=sc(pp(add(r,[i]) for i in range(q-y+3,2*q+1)),fac(q))
        P=[mul(mul(A,add(A,[-1])),add(A,[-q])),mul(A,add(sc(add(A,[-1]),q),add(A,[-q]))),sc(A,q)]
        b2=sub(sc(add(a,[2]),q-y+2),[(q-y+1)*(q+1)])
        b1=add(sc(add(a,[2]),q+y),[(q+1)*(q-2*y+2)])
        b0=[2*q*(q+1)]
        S0=add(sub(mul(b2,pw(A,2)),mul(b1,A)),b0)
        S1=sub(mul(b1,A),sc(b0,2));S2=b0
        R=[sc(mul(add(A,[1]),S0),-1),sub(S0,mul(add(A,[1]),S1)),sub(S1,mul(add(A,[1]),S2)),S2]
    H=zzadd(zscale(zzmul(L,P),Dscaled),zscale(zzmul(U,R),Bscaled))
    assert len(H)==d+1
    ct=0
    for i,h in enumerate(H):
        g=[1] if i==d else sc(add(A,[-1]),d)
        Q=sub(h,sc(mul(pw(A,d),g),K))
        assert all(c>=0 for c in Q),(q,y,i,Q)
        ct+=sum(c!=0 for c in Q)
    return ct

def quotient(q,r,y):
    N=2*q+r;a=q+r-y;A=a-1;m=min(q,r);M=max(q,r);s=m-y
    D=comb(N,q)*comb(q+r,q);D1=D//(q+1);B1=D-D1
    assert D1*(q+1)==D
    B2=comb(N,q)*comb(q+r,y-1);C=B2*q//(a+2)
    assert C*(a+2)==B2*q
    L=pp([j,1] for j in range(y,m));U=pp([j,1] for j in range(M,a))
    if y==1:
        F=sub(mul(L,[0,B1,D1]),mul(U,mul([-1,1],[2*C,B2-C])))
    else:
        E=C*(y-1)//q;V=B2*(y-1)//(q+1)
        assert E*q==C*(y-1) and V*(q+1)==B2*(y-1)
        F=add(mul(L,mul([0,1,1],[B1,D1])),mul(U,mul([-1,1],[-2*C,-B2-C+2*E-V,-B2+C-E+V])))
    assert len(F)==s+(3 if y==1 else 4) and F[-1]>0
    return F,A

def transform(F,A):
    d=len(F)-1;H=[0]*(d+1)
    for k,f in enumerate(F):
        p=f*A**k
        for i in range(d-k+1):H[i]+=p*comb(d-k,i)*(-1)**(d-k-i)
    return H

def finite():
    count=0
    for q in range(3,100):
        for r in range(3,100):
            m=min(q,r)
            for y in range(1,m):
                A=q+r-y-1
                if m>=20 and A>=80:continue
                F,A=quotient(q,r,y);H=transform(F,A);d=len(F)-1
                if H[0]==0:
                    assert r==y+1 and y>=2
                    G=[0]*d;G[-1]=F[-1]
                    for i in range(d-2,-1,-1):G[i]=F[i+1]-A*G[i+1]
                    assert G[0]*A==F[0] and mul(G,[A,1])==F
                    F=G;H=transform(F,A);d-=1
                assert all(h>=(1 if i==d else d*(A-1))*A**d for i,h in enumerate(H)),(q,r,y,H)
                count+=1
    assert count==90743
    print('PASS exact finite endpoint conductor',count)

def determinant(q,r,y):
    N=2*q+r;a=q+r-y;lam=[a,a,r];mu=[r-y,r-y,0];total=[0]*(N+1)
    for perm in permutations(range(3)):
        coeff=fac(N);word=[1];valid=True
        for i,j in enumerate(perm):
            k=lam[i]-mu[j]-i+j
            if k<0:valid=False;break
            coeff//=fac(k) # individual factors divide the current remainder by multinomial integrality
            word=mul(word,pp([lam[i]-mu[j]-1-h,1] for h in range(k)))
        if valid:
            sign=(-1)**sum(perm[i]>perm[j] for i in range(3) for j in range(i+1,3))
            total=add(total,sc(word,sign*coeff))
    F,A=quotient(q,r,y);M=max(q,r)
    G=pp([j,1] for j in [0]+list(range(1,q))+list(range(1,M))+(list(range(2,y)) if y>=2 else []))
    assert mul(G,F)==total,(q,r,y)

def main():
    signs()
    ct=sum(symbolic(q,y) for q in range(3,20) for y in range(1,q))
    assert ct==63136
    print('PASS symbolic unbounded tails',ct,'nonzero coefficients')
    finite()
    ct=0
    for q in range(3,17):
        for r in range(3,17):
            for y in range(1,min(q,r)):
                determinant(q,r,y);ct+=1
    for q,r in [(3,100),(19,100),(100,19),(20,80),(80,20),(64,64),(100,101)]:
        for y in sorted({1,2,min(q,r)-1}):
            determinant(q,r,y);ct+=1
    print('PASS independent six-term determinant products',ct)
if __name__=='__main__':main()
