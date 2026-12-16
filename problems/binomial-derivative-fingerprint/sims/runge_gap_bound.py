#!/usr/bin/env python3
"""Exact Runge certificate construction. Requires SymPy."""
import sys,math
import sympy as s
from sympy.polys.domains import QQ,ZZ
from sympy.polys.rings import ring
from sympy.polys.matrices import DomainMatrix
from math import gcd,lcm

def runge(g,h):
    n=g+h;d=gcd(g,h);assert d>1
    k=n//d;D=2*k-1
    R,t=ring('t',QQ)
    Q=t**(h//d)*(1+t)**(g//d)-1
    Ft=-(t**h*(1+t)**g).diff(t)
    inv,_,gg=Ft.gcdex(Q);assert gg==1;inv%=Q
    zero=R.zero;one=R.one
    def mul(x,y,N):
        out=[zero]*(N+1)
        for i,a in enumerate(x[:N+1]):
            if not a:continue
            for j,b in enumerate(y[:N+1-i]):
                if b:out[i+j]=out[i+j]+a*b
        return [a%Q for a in out]
    L=[one]
    for i in range(n):L=mul(L,[one,R(i)],D)
    ts=[t]
    for j in range(1,D+1):
        ts.append(zero)
        a=[one]
        for i in range(h):
            b=ts.copy();b[1]=b[1]-i;a=mul(a,b,j)
        for i in range(1,g+1):
            b=ts.copy();b[0]+=1;b[1]+=i;a=mul(a,b,j)
        ts[j]=((a[j]-L[j])*inv)%Q
    powers=[[one]+[zero]*D]
    for j in range(1,D+1):powers.append(mul(powers[-1],ts,D))
    mons=[(i,j) for i in range(D+1) for j in range(D+1-i)]
    M=[[QQ.zero]*len(mons) for _ in range((D+1)*k)]
    for col,(i,j) in enumerate(mons):
        for z in range(i+j+1):
            for (p,),c in powers[j][z].items():
                M[(D-i-j+z)*k+p][col]=c
    MI=[]
    for row in M:
        den=lcm(*(int(v.denominator) for v in row));MI.append([int(v*den) for v in row])
    dm=DomainMatrix.from_list(MI,ZZ)
    Mred,den,piv=dm.rref_den()
    red=Mred.to_Matrix();den=int(den);free=[j for j in range(len(mons)) if j not in piv];dim=len(free)
    V=s.zeros(len(mons),dim)
    for i,j in enumerate(free):V[j,i]=1
    for i,j in enumerate(piv):
        for l,f in enumerate(free):V[j,l]=-red[i,f]/den
    B=s.eye(dim)
    for i in range(V.rows):
        q=V[i,:]*B
        denom=lcm(*(int(v.q) for v in q))
        if denom==1:continue
        w=[int(v*denom) for v in q]
        for j in range(1,dim):
            a,b=w[0],w[j]
            if not b:continue
            u,v,g0=map(int,s.gcdex(a,b));assert g0>0
            c0=B[:,0].copy();cj=B[:,j].copy()
            B[:,0]=u*c0+v*cj;B[:,j]=-(b//g0)*c0+(a//g0)*cj
            w[0],w[j]=g0,0
        B[:,0]*=denom//gcd(denom,w[0])
        from sympy.matrices.normalforms import hermite_normal_form
        B=hermite_normal_form(B)
    NS=(V*B).T
    assert all(v.q==1 for v in NS)
    assert s.Matrix(MI)*NS.T==s.zeros(len(MI),NS.rows)
    rows=[]
    for row in NS.tolist():
        d0=math.gcd(*row);rows.append([int(v//d0) for v in row])
    from fractions import Fraction as Qf
    def gs(B):
        n=len(B);orth=[];mu=[[Qf(0)]*n for _ in range(n)];norm=[]
        for i,b in enumerate(B):
            v=list(map(Qf,b))
            for j,u in enumerate(orth):
                mu[i][j]=sum(x*y for x,y in zip(b,u))/norm[j]
                v=[x-mu[i][j]*y for x,y in zip(v,u)]
            orth.append(v);norm.append(sum(x*x for x in v));assert norm[-1]>0
        return mu,norm
    B=rows
    mu,norm=gs(B);kidx=1
    while kidx<len(B):
        for j in range(kidx-1,-1,-1):
            q=round(mu[kidx][j])
            if q:
                B[kidx]=[x-q*y for x,y in zip(B[kidx],B[j])]
                for i in range(j):mu[kidx][i]-=q*mu[j][i]
                mu[kidx][j]-=q
        if norm[kidx]>=(Qf(3,4)-mu[kidx][kidx-1]**2)*norm[kidx-1]:kidx+=1
        else:
            B[kidx],B[kidx-1]=B[kidx-1],B[kidx]
            mu,norm=gs(B);kidx=max(1,kidx-1)
    N=s.Matrix(B)
    assert s.Matrix(MI)*N.T==s.zeros(len(MI),N.rows)
    a,r=s.symbols('a r')
    Gs=[]
    for row in N.tolist():
        G=s.Poly(sum(v*a**i*r**j for v,(i,j) in zip(row,mons) if v),a,r).primitive()[1]
        Gs.append(G)
    Gs.sort(key=lambda P:(P.total_degree(),max(abs(x) for x in P.coeffs())))
    G=Gs[0].as_expr()
    F=s.prod(a+i for i in range(n))-s.prod(r-i for i in range(h))*s.prod(a+r+i for i in range(1,g+1))
    print('G degree',s.total_degree(G),'coeff digits',len(str(max(abs(x) for x in Gs[0].coeffs()))),'terms',len(Gs[0].terms()),flush=True)
    assert s.gcd(F,G)==1
    print('G',G if h<=4 else str(G)[:200],flush=True)
    return a,r,F,G

def cutoff(a,r,F,G):
    Rs=[]
    for v in [-1,0,1]:
        R=s.Poly(s.resultant(F,G-v,r),a);print('res',v,R.degree(),flush=True)
        assert not R.is_zero
        p=[int(c) for c in R.all_coeffs()[::-1]]
        if p[-1]<0:p=[-c for c in p]
        Rs.append(p)
    def positive(p,A):
        q=[]
        for c in reversed(p):
            rr=[0]*(len(q)+1)
            for i,v in enumerate(q):rr[i]+=A*v;rr[i+1]+=v
            rr[0]+=c;q=rr
        return min(q)>0
    A=1
    while not all(positive(p,A) for p in Rs):A*=2
    print('cutoff',A,flush=True)
    return A
if __name__=='__main__':
    g=int(sys.argv[1]);h=int(sys.argv[2]);arfg=runge(g,h)
    if len(sys.argv)>3:cutoff(*arfg)
