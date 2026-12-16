#!/usr/bin/env python3
"""Exact anchored Green completion cuts. Numerical proposals only."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from functools import lru_cache
from math import gcd
import numpy as np
import sympy as sp


def inv(a):
    z=sp.Matrix(a).inv()
    return [[F(int(z[i,j].p),int(z[i,j].q)) for j in range(z.cols)] for i in range(z.rows)]


def matmul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]


def grounded(A,r,idx):
    return [[A[i][j]-A[i][r]*A[r][j]/A[r][r] for j in idx] for i in idx]


def combine(*terms):
    """Linear expression = sparse coefficient dictionary plus constant."""
    out={};c=F(0)
    for weight,(a,b) in terms:
        if not weight:continue
        c+=weight*b
        for k,v in a.items():out[k]=out.get(k,F(0))+weight*v
    return {k:v for k,v in out.items() if v},c


def le(lp,expr,b):
    a,c=expr;lp.le(list(a.items()),b-c)


class Geometry:
    def __init__(self,G,m,B):
        # B is the exact scaled grounded covariance on anchors 1..b-1;
        # vertex zero is the root, and anchors 0..b-1 are saturated.
        self.G=G;self.m=m;self.n=n=len(G);self.b=b=len(B)+1
        self.B=B;self.Bi=Bi=inv(B);self.T=T=list(range(b,n));self.tloc={v:i for i,v in enumerate(T)}
        s=[3-len(row) for row in G];assert all(x>=0 for x in s) and any(s) and not any(s[:b])
        self.front=front=[i for i in range(n) if s[i]];q=len(front);self.q=q
        core=[i for i in range(1,n) if not s[i]];self.xp=xp=[(i,j) for i in range(q) for j in range(i,q)]
        A=[[F(3*int(i==j)-int(j in G[i])) for j in range(n)] for i in range(n)]
        D=inv([[A[i][j] for j in core] for i in core]);E=[[F(int(j in G[i])) for j in front] for i in core]
        Z=[[F(0)]*q for _ in range(n)];K=[[F(0)]*n for _ in range(n)]
        for i,v in enumerate(front):Z[v][i]=F(1)
        for i,v in enumerate(core):
            Z[v]=matmul([D[i]],E)[0]
            for j,w in enumerate(core):K[v][w]=m*D[i][j]
        self.Z=Z;self.K=K;self.Zf=np.array(Z,dtype=float);self.Kf=np.array(K,dtype=float)
        # Wired and free matrix sandwich on the unknown frontier covariance.
        W=inv(A);self.low=[[m*x for x in row] for row in grounded(W,0,front)]
        Astar=[[A[i][j]-F(s[i],3)*int(i==j) for j in range(n)] for i in range(n)]
        self.Wstar=Wstar=inv(Astar)
        Lf=[[F(len(G[i])*int(i==j)-int(j in G[i])) for j in range(1,n)] for i in range(1,n)]
        Uf=inv(Lf);self.up=[[m*Uf[i-1][j-1] for j in front] for i in front]
        self.lowf=np.array(self.low,dtype=float);self.upf=np.array(self.up,dtype=float)
        # Conditional Green entrywise lower bound for all choices of root.
        wf=np.array(Wstar,dtype=float)
        self.rlow=np.array([m*(wf-np.outer(wf[:,r],wf[r,:])/wf[r,r]) for r in range(n)])
        # All anchor neighbors are exposed. Astar retains row-sum leakage
        # 2*s/3, hence h0 and its residual upper envelope are exact.
        self.Kt=Kt=inv([[Astar[i][j] for j in T] for i in T])
        C=[[F(int(j in G[i])) for j in range(b)] for i in T];h0=matmul(Kt,C)
        LB=[[F(0)]*b for _ in range(b)]
        for i in range(1,b):
            for j in range(1,b):LB[i][j]=m*Bi[i-1][j-1]
        for i in range(1,b):LB[i][0]=LB[0][i]=-sum(LB[i][1:])
        LB[0][0]=-sum(LB[0][1:])
        self.src=src=[[self.tloc[x] for x in G[j] if x>=b] for j in range(b)]
        self.flux=flux=[[A[i][j]-LB[i][j] for j in range(b)] for i in range(b)]
        H=[max((flux[j][j]-sum(h0[y][j] for y in src[j] if y!=x) for x in src[j]),default=F(0)) for j in range(b)]
        # h_j is at most 1; the source maximum cap may be stronger.
        H=[min(F(1),v) for v in H]
        self.hlo=h0;self.hhi=[[min(H[j],h0[i][j]+H[j]*(1-sum(h0[i]))) for j in range(b)] for i in range(len(T))]
        self.hlof=np.array(self.hlo,dtype=float);self.hhif=np.array(self.hhi,dtype=float)
        self.Bf=np.array(B,dtype=float);self.Bif=np.array(Bi,dtype=float);self.Ktf=np.array(Kt,dtype=float)
        self.seen=set()
        self.y=lru_cache(None)(self.y);self.h=lru_cache(None)(self.h)

    def y(self,i,j):
        a=self.Z[i];b=self.Z[j]
        return ({t:a[u]*b[v]+(a[v]*b[u] if u!=v else 0) for t,(u,v) in enumerate(self.xp) if a[u]*b[v]+(a[v]*b[u] if u!=v else 0)},self.K[i][j])

    def h(self,x,j):
        if j==0:return combine((1,({},F(1))),*((-1,self.h(x,k)) for k in range(1,self.b)))
        return combine(*((self.Bi[k-1][j-1],self.y(x,k)) for k in range(1,self.b)))

    def static(self,lp):
        for i,x in enumerate(self.T):
            for j in range(self.b):
                expr=self.h(x,j);le(lp,expr,self.hhi[i][j]);le(lp,combine((-1,expr)),-self.hlo[i][j])
        for i,src in enumerate(self.src):
            for j in range(self.b):
                expr=combine(*((1,self.h(self.T[x],j)) for x in src))
                le(lp,expr,self.flux[i][j]);le(lp,combine((-1,expr)),-self.flux[i][j])
        # Every rooted diagonal and pair entry at root zero has the stronger
        # entrywise bound. Add frontier rows eagerly; others are separated.
        for a,b in self.xp:
            self.rootcut(lp,0,self.front[a],self.front[b])

    def rootcut(self,lp,r,x,y):
        key=('root',r,min(x,y),max(x,y))
        if key in self.seen:return 0
        self.seen.add(key);w=self.Wstar
        low=self.m*(w[x][y]-w[x][r]*w[r][y]/w[r][r])
        le(lp,combine((-1,self.y(x,y)),(1,self.y(x,r)),(1,self.y(y,r)),(-1,self.y(r,r))),-low)
        return 1

    def psdcut(self,lp,t,y):
        y=tuple(int(x) for x in y);g=gcd(*y)
        if not g:return 0
        y=tuple(x//g for x in y)
        if next(x for x in y if x)<0:y=tuple(-x for x in y)
        key=('psd',t,y)
        if key in self.seen:return 0
        self.seen.add(key);sg=-1 if t==0 else 1;A=self.low if t==0 else self.up
        lp.le([(k,sg*(1 if i==j else 2)*y[i]*y[j]) for k,(i,j) in enumerate(self.xp)],sg*sum(y[i]*A[i][j]*y[j] for i in range(self.q) for j in range(self.q)))
        return 1

    def anchorcut(self,lp,i,j,h):
        x,y=self.T[i],self.T[j];b=self.b-1;B=self.B
        # Two exact McCormick lower planes per coordinate product. The
        # choice is numeric, but either plane is valid independently.
        a=self.hlo[i][1:];c=self.hlo[j][1:];A=self.hhi[i][1:];C=self.hhi[j][1:]
        use=np.outer(np.array(a,dtype=float),h[j,1:])+np.outer(h[i,1:],np.array(c,dtype=float))-np.outer(np.array(a,dtype=float),np.array(c,dtype=float))
        alt=np.outer(np.array(A,dtype=float),h[j,1:])+np.outer(h[i,1:],np.array(C,dtype=float))-np.outer(np.array(A,dtype=float),np.array(C,dtype=float))
        sel=alt>use;key=('anchor',i,j,tuple(bool(z) for z in sel.flat))
        if key in self.seen:return 0
        self.seen.add(key);cx=[F(0)]*b;cy=[F(0)]*b;const=F(0)
        for k in range(b):
            for l in range(b):
                u,v=(A[k],C[l]) if sel[k,l] else (a[k],c[l]);w=B[k][l]
                cx[k]+=w*v;cy[l]+=w*u;const+=w*u*v
        le(lp,combine((-1,self.y(x,y)),*((cx[k],self.h(x,k+1)) for k in range(b)),*((cy[k],self.h(y,k+1)) for k in range(b))),const-self.m*self.Kt[i][j])
        return 1

    def diagcut(self,lp,i,h):
        x=self.T[i];t=tuple(F(int(z),10000) for z in np.rint(h[i,1:]*10000));key=('diag',i,t)
        if key in self.seen:return 0
        self.seen.add(key);v=[sum(self.B[j][k]*t[k] for k in range(len(t))) for j in range(len(t))]
        le(lp,combine((-1,self.y(x,x)),*((2*v[k],self.h(x,k+1)) for k in range(len(t)))),sum(a*b for a,b in zip(t,v))-self.m*self.Kt[i][i])
        return 1

    def propose(self,lp,z):
        X=np.zeros((self.q,self.q))
        for k,(i,j) in enumerate(self.xp):X[i,j]=X[j,i]=z[k]
        Y=self.Kf+self.Zf@X@self.Zf.T;new=Counter()
        for t,M in enumerate((X-self.lowf,self.upf-X)):
            vals,U=np.linalg.eigh((M+M.T)/2)
            for k,v in enumerate(vals):
                if v>=-1e-7:break
                new['matrix']+=self.psdcut(lp,t,np.rint(U[:,k]*10000))
        # Rooted entrywise inequalities: rank candidates numerically, retain
        # exact rational constants in rows. Limit cuts per iteration.
        candidates=[]
        for r in range(self.n):
            M=Y-Y[:,r,None]-Y[None,r,:]+Y[r,r]
            D=self.rlow[r]-M
            for i,j in zip(*np.where(np.triu(D)>1e-7)):
                if ('root',r,int(i),int(j)) not in self.seen:candidates.append((D[i,j],r,int(i),int(j)))
        for _,r,i,j in sorted(candidates,reverse=True)[:48]:new['root']+=self.rootcut(lp,r,i,j)
        T=self.T;H=Y[np.ix_(T,range(1,self.b))]@self.Bif;h=np.c_[1-H.sum(axis=1),H]
        lower=self.hlof[:,1:];upper=self.hhif[:,1:];cand=[]
        for i in range(len(T)):
            val=self.m*self.Ktf[i,i]+H[i]@self.Bf@H[i]-Y[T[i],T[i]]
            if val>1e-7:new['diag']+=self.diagcut(lp,i,h)
            for j in range(i+1,len(T)):
                p=np.outer(lower[i],H[j])+np.outer(H[i],lower[j])-np.outer(lower[i],lower[j])
                q=np.outer(upper[i],H[j])+np.outer(H[i],upper[j])-np.outer(upper[i],upper[j])
                val=self.m*self.Ktf[i,j]+np.sum(self.Bf*np.maximum(p,q))-Y[T[i],T[j]]
                if val>1e-7:cand.append((val,i,j))
        for _,i,j in sorted(cand,reverse=True)[:32]:new['anchor']+=self.anchorcut(lp,i,j,h)
        return new


def mixed_gram(m):
    from Qdeep108 import data,dmat
    _,PP,VP=data((1,)*5,m);D=dmat((2,)*5,(1,)*5)
    def r(i,j):
        if i==j:return F(0)
        if i>j:return r(j,i)
        if j<5:return (F(2,3) if (i-j)%5 in (1,4) else F(1))-F(D[i][j],m)
        if i>=5:return PP[i-5][j-5]
        return VP[i][j-5]
    return [[m*(r(0,i)+r(0,j)-r(i,j))/2 for j in range(1,10)] for i in range(1,10)]


def gate(G,ctx,pairinfo=None,maxiter=20):
    from Qdeep108 import graph_gram
    from Qfront108 import ExactLP
    old,n0,why=graph_gram(G,ctx,pairinfo)
    if why:return why,None,{}
    if old is None:return 'skipped',None,{}
    lp=ExactLP(old.n);lp.A=[list(a) for a in old.A];lp.b=list(old.b)
    geo=Geometry(G,ctx.m,mixed_gram(ctx.m));assert len(geo.xp)==n0
    geo.static(lp);st=Counter()
    for _ in range(maxiter):
        st['iterations']+=1;r=lp.solve()
        if r.status==2:
            cert=lp.farkas()
            if cert:return 'cert',{'cert':cert,'rows':[[i,lp.A[i],lp.b[i]] for i,_ in cert]},dict(st)
            return 'unknown',None,dict(st)
        if r.status!=0:return 'unknown',None,dict(st)
        new=geo.propose(lp,r.x);st.update(new)
        if not sum(new.values()):return 'relax',None,dict(st)
    return 'limit',None,dict(st)
