"""Finite mixed-strip frontier for arbitrary active dimensions."""
from fractions import Fraction as F
from math import lcm
from collections import Counter
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog

@lru_cache(None)
def chains(a, budget, minus):
    out=[]
    def rec(ps,rs,ex,P,R,lam):
        if len(ps)==a:
            out.append((ps,rs,ex,lam));return
        for p in range(2,budget-ex+3):
            for r in range(2,((budget+2-minus)*(P+p-minus)-1)//2-R+1):
                if ps and (ps[-1]-1)*(r-1)<=rs[-1]*p:continue
                rec(ps+(p,),rs+(r,),ex+p-2,P+p,R+r,max(lam,F(R+r,P+p-minus)))
    rec((),(),0,0,0,F(0));return out

def pair_exists(a,b,budget,minus):
    # Prefix incompatibility exactly, by minimum ratio per excess budget.
    right=chains(b,budget,minus)
    rm=[min((r[3] for r in right if r[2]<=e),default=F(10**9)) for e in range(budget+1)]
    return any(l[3]*rm[budget-l[2]]<1 for l in chains(a,budget,minus))

def prefix_limit(budget,minus):
    for m in range(2,20):
        if not any(pair_exists(a,m-a,budget,minus) for a in range((m+1)//2,m)):
            return m-1
    raise RuntimeError('prefix limit not found')

def cases(E,delta,eps):
    budget=E-delta-eps
    exact=delta==0 and eps==0
    minus=int(exact)
    maxm=prefix_limit(budget,minus)
    print('geometry',E,delta,eps,'maxm',maxm,flush=True)
    for m in range(2,maxm+1):
        for a in range(1,m):
            b=m-a
            # Reverse and exchange columns. If delta!=eps only one orientation
            # selected by the outer loop, so don't also restrict a>=b.
            if delta==eps and a<b:continue
            for left in chains(a,budget,minus):
                ps,rs,EL,lamL=left
                for right in chains(b,budget,minus):
                    qs,ss,ER,lamR=right
                    if EL+ER>budget or lamL*lamR>=1:continue
                    if delta==eps and a==b and (ps,rs)>(qs,ss):continue
                    p,q=ps[0],qs[0];P,R=sum(ps),sum(rs);Q,S=sum(qs),sum(ss)
                    alphaL=max(F(sum(ps[:i])-1,sum(rs[:i])) for i in range(1,a+1))
                    alphaR=max(F(sum(qs[:i])-1,sum(ss[:i])) for i in range(1,b+1))
                    for eta in range(budget-EL-ER+1):
                        H=2*m+1+eta+EL+ER
                        # Rounding errors are less than the number of rows in
                        # the group, unless exact. Use weak lower mass bounds.
                        HF=H+(0 if exact else a+1)
                        HG=H+(0 if exact else b+1)
                        cmax=HF*q*max(alphaL,1/lamL)
                        dmax=HG*p*max(alphaR,1/lamR)
                        if exact:cmax=HF*q*alphaL;dmax=HG*p*alphaR
                        Qmin=4*m+3+E
                        for C in range(Qmin-delta,(cmax.numerator-1)//cmax.denominator+1):
                            for D in range(Qmin-eps,(dmax.numerator-1)//dmax.denominator+1):
                                lam=F(D,C)
                                if not lamL<lam<1/lamR:continue
                                X=C+delta;Y=D+eps
                                if delta<=1 and any(sum(rs[:i])*X>=(sum(ps[:i])-1)*Y for i in range(1,a+1)):continue
                                if eps<=1 and any(sum(ss[:i])*Y>=(sum(qs[:i])-1)*X for i in range(1,b+1)):continue
                                px,ry=C-P-S,D-R-Q
                                if px<2 or ry<2:continue
                                if (ps[-1]-1)*(ry-1)<=rs[-1]*px:continue
                                if (px-1)*(qs[-1]-1)<=ry*ss[-1]:continue
                                pts=[(0,0)]+[(sum(ps[:i]),-sum(rs[:i])) for i in range(1,a+1)]
                                pts += [(C-sum(ss[:i]),-D+sum(qs[:i])) for i in range(b,0,-1)] + [(C,-D)]
                                yield (pts,a,b,EL,ER,eta,delta,eps)

def inequalities(case):
    points,a,b,EL,ER,eta,delta,eps=case
    n=len(points); C=points[-1][0];D=-points[-1][1]
    coords=points+[(points[j][0],points[j+1][1]) for j in range(n-1)]
    stride=2*n+2; tau=n*stride;dim=tau+1
    rows,rhs=[],[]
    def add(d,L=None,H=None):
        vec=[0]*dim
        for i,v in d.items():vec[i]+=v
        if H is not None:rows.append(tuple(vec));rhs.append(H)
        if L is not None:rows.append(tuple(-v for v in vec));rhs.append(-L)
    def resid(z,j):
        x,y=coords[j];d={z:-x,z+1:-y,z+2:1,z+3:1};d[z+3+j]=d.get(z+3+j,0)-1;return d
    for i in range(n):
        z=stride*i
        for w in range(3):add({z+w:1},0,1)
        for j in range(2*n-1):add({z+3+j:1},0 if j==i else 1,0 if j==i else None)
        add({z:1,z+1:1,tau:-1},L=0)
        for j in range(2*n-1):
            d=resid(z,j);add(d,L=0)
            if j<n:
                for w in (z,z+1):
                    dd=d.copy();dd[w]=dd.get(w,0)+1;dd[tau]=1;add(dd,H=1)
            else:
                dd=d.copy();dd[tau]=1;add(dd,H=1)
        # w = X*u-Y*v integer, cW-cL-w is in [-max(delta-1,0), max(eps-1,0)].
        add({z:C+delta,z+1:-D-eps,z+3:-1,z+3+n-1:1},-max(eps-1,0),max(delta-1,0))
        for j in range(n-1):
            for e in (j,j+1):add({z+3+n+j:1,z+3+e:-1},L=0)
    add({tau:1},0,1)
    for w in (0,1):add({stride*i+w:1 for i in range(n)},1,1)
    for j,(x,y) in enumerate(points):
        v=C-n+1-eta-x-y;add({stride*i+3+j:1 for i in range(n)},v,v)
    for j in range(n-1):
        gapx=points[j+1][0]-points[j][0];gapy=points[j][1]-points[j+1][1]
        for e,g in [(j,gapy),(j+1,gapx)]:
            d={stride*i+3+n+j:1 for i in range(n)};d.update({stride*i+3+e:-1 for i in range(n)});add(d,H=g-1)
    add({stride*i+3:1 for i in range(1,a+1)},H=a+EL)
    add({stride*i+3+n-1:1 for i in range(n-b-1,n-1)},H=b+ER)
    return rows,rhs

def verify(rows,rhs,support,weights):
    return (len(support)==len(weights) and all(w>0 for w in weights)
        and sum(rhs[i]*w for i,w in zip(support,weights))<0
        and all(sum(rows[i][j]*w for i,w in zip(support,weights))==0
                for j in range(len(rows[0]))))

def prove(case):
    rows,rhs=inequalities(case)
    mat=np.vstack([np.asarray(rows,dtype=np.int64).T,rhs]);target=np.zeros(len(rows[0])+1);target[-1]=-1
    res=linprog(np.ones(len(rows)),A_eq=mat,b_eq=target,bounds=(0,None),method='highs')
    if not res.success: return False
    supp=np.flatnonzero(res.x>1e-8).tolist()
    fs=[F(float(res.x[i])).limit_denominator(10**8) for i in supp]
    den=lcm(*(x.denominator for x in fs));ws=[int(x*den) for x in fs]
    if not verify(rows,rhs,supp,ws):
        import sympy as sp
        sub=sp.Matrix([[int(x) for x in row] for row in mat[:,supp]])
        sol,params=sub.gauss_jordan_solve(sp.Matrix([int(x) for x in target]))
        if params.rows:raise RuntimeError(('nonunique fallback support',case))
        den=lcm(*(int(x.q) for x in sol));ws=[int(x*den) for x in sol]
    if not verify(rows,rhs,supp,ws):raise RuntimeError(('exact certificate failed',case))
    return True

if __name__=='__main__':
    import sys,time
    E=int(sys.argv[1]) if len(sys.argv)>1 else 5
    check='count' not in sys.argv
    expected={4:1467,5:9390,6:50284};total=0
    pairs=[(0,0)]+[(d,e) for d in range(1,E) for e in range(d,E-d+1)]
    for delta,eps in pairs:
        t=time.time();counts=Counter();bad=[]
        for case in cases(E,delta,eps):
            n=len(case[0]);counts[n]+=1
            if check and not prove(case):
                raise RuntimeError(('UNRESOLVED',case))
            if check and sum(counts.values())%1000==0:print('at',sum(counts.values()),'sec',time.time()-t,flush=True)
        print('RESULT',E,delta,eps,dict(counts),'unresolved',len(bad),'sec',time.time()-t,flush=True)
        total+=sum(counts.values())
    if E in expected and total!=expected[E]:raise RuntimeError(('case count mismatch',E,total,expected[E]))
    print(('PASS: exact Farkas certificates' if check else 'ENUMERATION ONLY'),E,total,flush=True)
