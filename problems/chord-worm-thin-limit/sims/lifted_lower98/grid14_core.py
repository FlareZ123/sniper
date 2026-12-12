#!/usr/bin/env python3
"""Normalized horizontal-grid LP; exact secant hull bounds, no rounding penalty."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import isqrt
from pathlib import Path
import json,sys,time
from graph_pool import pool,orient,energy,safe
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def hull(ps):
    p=sorted(set(ps));L=[];U=[]
    for q in p:
        while len(L)>1 and cross(sub(L[-1],L[-2]),sub(q,L[-1]))<=0:L.pop()
        L.append(q)
    for q in p[::-1]:
        while len(U)>1 and cross(sub(U[-1],U[-2]),sub(q,U[-1]))<=0:U.pop()
        U.append(q)
    return L[:-1]+U[:-1]
T=F(37,100);WMIN=F(209,200);WMAX=F(259,200);HCAP=F(29323,46875)
M=2*T;D=WMAX-1;Q=10**9

def sqrtlo(a):return F(isqrt(a.numerator*Q*Q//a.denominator),Q)
def grid(m):
    a=[F(j*j,2*m*m) for j in range(m+1)];return a+[1-x for x in reversed(a[:-1])]

def graph_orbits():
    gs=pool();seen={orient(g)[0] for g in gs}
    for i in range(1,24):
        a=F(i,48);h=sqrtlo(a/2);g=safe(((F(0),F(0)),(a,h),(1-a,h),(F(1),F(0))))
        k=orient(g)[0]
        if k not in seen:seen.add(k);gs.append(g)
    assert all(energy(g)<=1 for g in gs)
    return [tuple(orient(g)) for g in gs]
G=graph_orbits()
H=[tuple(tuple(hull(g)) for g in gs) for gs in G]
# anchor parabola positive; reflect x for the positive-first-quarter zigzag;
# centered tent sign forced by mixed area against anchor.
INITIAL=((0,len(G[0])-1),(1,next(i for i,g in enumerate(G[1]) if g[1][1]>0)),(2,len(G[2])-1))

@lru_cache(maxsize=None)
def chains(k,o):
    v=H[k][o];U=[];L=[]
    for p,q in zip(v,v[1:]+v[:1]):
        a,b=sub(q,p)
        if not a:continue
        m=b/a;c=p[1]-m*p[0]
        (L if a>0 else U).append((m,c))
    assert U and L
    return tuple(U),tuple(L)

def value(k,o,t,upper):
    a=chains(k,o)[0 if upper else 1]
    return (min if upper else max)(m*t+b for m,b in a)

def secant(k,o,l,u,upper):
    a=value(k,o,l,upper)
    if l==u:return F(0),a
    m=(value(k,o,u,upper)-a)/(u-l)
    return m,a-m*l

# Robust exact interval using all affine pieces: each line of convex PL must <=cap globally.
@lru_cache(maxsize=None)
def mix(k,o,j,p):
    A=H[k][o];B=H[j][p];events=[];a=b=F(0)
    for x,y in zip(A,A[1:]+A[:1]):
        dx,dy=sub(y,x);lines={}
        for t,h in B:
            u=-dx*t;v=dy*t-dx*h;lines[u]=max(lines.get(u,v),v)
        E=[]
        for u,v in sorted(lines.items()):
            while E:
                x,y,l=E[-1];w=(y-v)/(u-x)
                if l is None or w>l:break
                E.pop()
            E.append((u,v,None if not E else w))
        a+=E[0][0];b+=E[0][1]
        for (u,v,w),(r,s,z) in zip(E,E[1:]):events.append((z,r-u,s-v))
    lo=-4*M;hi=4*M
    for z,da,db in sorted(events)+[(None,F(0),F(0))]:
        if a>0:hi=min(hi,(2*T-b)/a)
        elif a<0:lo=max(lo,(2*T-b)/a)
        elif b>2*T:return None
        if lo>hi:return None
        a+=da;b+=db
    return lo,hi

@lru_cache(maxsize=None)
def domain(k,selected):
    return tuple(o for o in range(len(G[k])) if all(mix(j,p,k,o) is not None for j,p in selected))

@lru_cache(maxsize=None)
def thick(x,w):
    m=min(x,1-x);d=w-1;best=F(0)
    for a in map(F,['1/16','1/8','3/16','1/4','5/16','3/8','7/16','1/2']):
        best=max(best,min(a,a*w*m/(d+4*a*a)))
    v=(1-w*(1-m))/4
    if v>=0:best=max(best,min(F(1,2),sqrtlo(v)))
    return best

class Model:
    def add(self,d,b):self.rows.append((tuple(sorted((i,F(v)) for i,v in d.items() if v)),F(b)))
    def dual(self,weights,c=None):
        if c is None:c=self.c
        r=list(c);v=F(0)
        for i,a in weights:
            assert 0<=i<len(self.rows) and a>0
            row,b=self.rows[i];v-=a*b
            for j,x in row:r[j]+=a*x
        return v+sum(min(a*l,a*u) for a,(l,u) in zip(r,self.bounds))
    def arrays(self):
        import numpy as np
        from scipy.sparse import csr_matrix
        rr=[];cc=[];dd=[];B=[]
        for i,(r,b) in enumerate(self.rows):
            B.append(float(b))
            for j,v in r:rr.append(i);cc.append(j);dd.append(float(v))
        return csr_matrix((dd,(rr,cc)),shape=(len(B),len(self.bounds))),np.array(B),np.array(self.bounds,float)
    def solve(self):
        import numpy as np
        from scipy.optimize import linprog
        from scipy.sparse import hstack
        A,B,bounds=self.arrays();c=np.array(self.c,float);fallback=None
        # All numerical results are proposals; stricter tolerances rescue narrow cells.
        for method,opts in [('highs',{}),('highs-ds',{'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9}),('highs-ipm',{'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})]:
            opts=dict(opts,time_limit=0.8,maxiter=15000)
            R=linprog(c,A_ub=A,b_ub=B,bounds=bounds,method=method,options=opts)
            if R.success:
                if R.fun>=float(self.limit)-1e-8:
                    for Q0 in (10**10,10**13):
                        w=weights(R,Q0);q=self.dual(w)
                        if q>=self.limit:return R,('dual',[[i,str(x)] for i,x in w],str(q-self.limit))
                    fallback=R
                else:return R,None
            elif R.status==2:
                n=len(self.bounds);AA=hstack((A,-np.ones((len(B),1))))
                P=linprog(np.r_[np.zeros(n),1.],A_ub=AA,b_ub=B,bounds=np.vstack((bounds,[0,100])),method=method,options=opts)
                if P.success:
                    for Q0 in (10**10,10**13):
                        w=weights(P,Q0);q=self.dual(w,[F(0)]*n)
                        if q>0:return None,('phase',[[i,str(x)] for i,x in w],str(q))
        return fallback,None

def weights(R,Q0=10**10):
    return [(i,F(round(-x*Q0),Q0)) for i,x in enumerate(R.ineqlin.marginals) if round(-x*Q0)>0]

# fixed candidate polygon support oracle, floating proposals only.
@lru_cache(maxsize=None)
def hull_float(k,o):
    import numpy as np
    return np.array(H[k][o],float)

def oracle(Md,R,k,o,box=None):
    import numpy as np
    from scipy.optimize import linprog
    W=R.x[0];X=np.array(Md.X,float)*W;n=Md.n
    L=R.x[Md.li:Md.li+n];U=R.x[Md.ui:Md.ui+n]
    # represent upper and lower boundaries by their piecewise linear edge supports.
    mU=np.diff(U)/np.diff(X);mL=np.diff(L)/np.diff(X)
    au=U[:-1]-mU*X[:-1];al=L[:-1]-mL*X[:-1]
    g=hull_float(k,o);t=g[:,0];y=g[:,1];N=len(t)
    a=np.concatenate((-mU,mL));b=np.concatenate((np.ones(n-1),-np.ones(n-1)));c=np.concatenate((au,-al))
    # normalize each row to keep extreme grid slopes from dominating.
    scale=np.maximum(1,abs(a));a=a/scale;b=b/scale;c=c/scale
    A=np.column_stack((np.repeat(a,N),np.repeat(b,N),np.repeat(b,N)*np.tile(t,len(a)),-np.ones(len(a)*N)))
    rhs=np.repeat(c,N)-np.repeat(a,N)*np.tile(t,len(a))-np.repeat(b,N)*np.tile(y,len(a))
    sb=[0,max(0.,W-1)] if box is None else [max(0.,float(box[0])),min(max(0.,W-1),float(box[1]))]
    if sb[0]>sb[1]+1e-7:return 100.,None
    sb[1]=max(sb[0],sb[1]);bounds=[sb,(None,None),(None,None),(None,None)]
    if k==0:bounds[1]=(0,0);bounds[2]=(0,0)
    r=linprog([0,0,0,1.],A_ub=A,b_ub=rhs,bounds=bounds,method='highs',options={'time_limit':0.15,'maxiter':5000})
    return (r.fun,r.x) if r.success else (-1.,None)


def check_assumptions():
    # A7 width transfer + height cap, A106 W cap are cited dependencies.
    a=F(1,100);b=F(1,4);f=lambda x:x-F(4,3)*x**3
    assert HCAP==b+2*(T-a*(2-4*a*a)/2-f(b)+f(a))/(1-4*b*b)
    d=WMIN-1;r=sqrtlo(d)
    assert T+d*HCAP-d*r/2<F(787,2000) and HCAP*HCAP>9*d/16
    assert INITIAL[0][0]==0 and INITIAL[1][0]==1 and INITIAL[2][0]==2
    assert mix(*INITIAL[0],2,0) is None

