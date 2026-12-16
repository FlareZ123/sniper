#!/usr/bin/env python3
"""Exact parameter cutoff and triangle-free order-eight rank, Agent 11."""
from math import isqrt, comb
from fractions import Fraction

def turan(a,r):
    q,t=divmod(a,r)
    return (a*a-(r-t)*q*q-t*(q+1)**2)//2

def param_bounds(v,d,lam,mu,h,clique_cap=None):
    assert 0<mu<=d<v-1 and 0<=lam<d
    assert (v-d-1)*mu==d*(d-lam-1) and d>=3 and h>=3
    D=(lam-mu)**2+4*(d-mu)
    rt=isqrt(D); rt+=rt*rt<D
    r=min(d,(lam-mu+rt+1)//2)
    omega=min(lam+2,v*(1+r)//(v-d+r))
    if clique_cap is not None: omega=min(omega,clique_cap)
    assert omega>=2
    R=h*(d-2); bmax=h*d-2
    giant=max(Fraction(d*v*v,4*(2*v-d-2)),Fraction((d-r)*v,4))
    if v<=2*h or giant<=bmax:
        return dict(ok=False,reason="giant",giant=str(giant))
    route=lambda a: Fraction(d*a*(v-a),2*v-d-2)
    spec=lambda a: Fraction((d-r)*a*(v-a),v)
    K=max((a for a in range(1,min(v//2,4*h-1)+1)
           if max(route(a),spec(a))<=bmax),default=0)
    N=max(h,K); E=[0]*(N+1); ES=E.copy()
    for a in range(1,N+1):
        for e in range(turan(a,omega),-1,-1):
            q,t=divmod(2*e,a)
            wedges=(a-t)*q*(q-1)//2+t*q*(q+1)//2
            sq=(a-t)*q*q+t*(q+1)**2
            if wedges<=lam*e+mu*(a*(a-1)//2-e) and sq<=e*(a+lam):
                E[a]=e; break
        ES[a]=min(E[a],(d*a*a+r*a*(v-a))//(2*v))
    B=[0]*(N+1)
    for a in range(1,N+1):
        B[a]=min(2*E[a]+1,max(B[a-t]+2*ES[t]+1
                              for t in range(1,a+1) if ES[t]>=t-1))
    rho=[None]*(h+1); rho[0]=0
    for a in range(3,h+1):
        candidates=[rho[a-t]+2*ES[t]-t+1 for t in range(3,a+1)
                    if ES[t]>=t and rho[a-t] is not None]
        if candidates: rho[a]=min(B[a]-a,max(candidates))
    omissions=[(a,a*d-B[a]-R) for a in range(h+1,K+1)]
    overlap=[(a,a*(d-1)-rho[a]-(a-1)*(d-2))
             for a in range(4,h+1) if rho[a] is not None]
    completion=(h+1)*(d-1)-max(x for x in rho if x is not None)-R
    return dict(ok=all(g>0 for _,g in omissions+overlap) and completion>0,
                omega=omega,r=r,K=K,giant=str(giant),omissions=omissions,
                overlap=overlap,completion=completion,E=E,ES=ES,B=B,rho=rho)

def bip(a,b,k=0):
    return [(i,a+j) for i in range(a) for j in range(b) if not (i==j and i<k)]

def flow_column(n,edges):
    m=len(edges); f=[0]*(m+1)
    for mask in range(1<<m):
        parent=list(range(n)); c=n; cnt=0
        def find(x):
            while parent[x]!=x:x=parent[x]
            return x
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:
                cnt+=1; a,b=find(u),find(v)
                if a!=b: parent[a]=b; c-=1
        f[cnt-n+c]+=(-1)**(m-cnt)
    out=[0]*(2*m+1)
    for i,coef in enumerate(f):
        for j in range(i+1):
            out[m+j]+=coef*comb(i,j)*(-1)**(i-j)
    return out

def det(M):
    A=[[Fraction(x) for x in row] for row in M]; d=Fraction(1)
    for i in range(len(A)):
        k=next((k for k in range(i,len(A)) if A[k][i]),None)
        if k is None:return 0
        if k!=i:A[k],A[i]=A[i],A[k];d=-d
        p=A[i][i]; d*=p
        for k in range(i+1,len(A)):
            c=A[k][i]/p
            for j in range(i,len(A)): A[k][j]-=c*A[i][j]
    return d

def check():
    C5=[(i,(i+1)%5) for i in range(5)]
    G12=C5+[(5,0),(6,1),(6,3),(7,2),(7,4),(5,6),(5,7)]
    G13=C5+[(5,0),(5,2),(6,1),(6,3),(7,1),(7,4),(5,6),(5,7)]
    graphs=[bip(3,5)]+[bip(4,4,k) for k in range(5)]+[G12,G13]
    columns=[flow_column(8,g) for g in graphs]
    rows=[25,23,21,20,19,17,15,14]
    M=[[p[i] if i<len(p) else 0 for p in columns] for i in rows]
    assert det(M)==12
    print("order-eight exact subdeterminant",det(M))
    for h,expect in [(6,[22,22,26,28,30]),(7,[26,30,36,38,40]),
                     (8,[30,40,46,50,52]),(12,[62,90,104,112,118])]:
        assert [max(4*h-2,2*turan(h+1,r)+2-2*h) for r in range(2,7)]==expect
    for pars,h in [((50,7,0,1),6),((56,10,0,2),6),((77,16,0,4),7),
                   ((100,22,0,6),8),((704,37,0,2),12),((275,112,30,56),12)]:
        res=param_bounds(*pars,h)
        assert res["ok"],(pars,h,res)
        print(pars,h,res)
    print("PASS")
if __name__=="__main__":check()
