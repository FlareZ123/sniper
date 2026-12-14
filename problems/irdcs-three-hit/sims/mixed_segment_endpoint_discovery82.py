#!/usr/bin/env python3
"""Agent82 exact continuum primal from rational-slope segments paired with reflection."""
from fractions import Fraction as F
from collections import defaultdict
from math import gcd,lcm
import argparse,json
def eliminate(eqs,n):
    def primitive(d):
        d={j:v for j,v in d.items() if v}
        if not any(j!=n for j in d):
            assert not d,('inconsistent',d);return None
        g=gcd(*d.values());g=-g if d[min(d)]<0 else g
        return {j:v//g for j,v in d.items()}
    rows={};cols=defaultdict(set);keys={};seq=0
    def insert(d):
        nonlocal seq
        d=primitive(d)
        if d is None:return
        key=tuple(sorted(d.items()))
        if key in keys:return
        i=seq;seq+=1;rows[i]=d;keys[key]=i
        for j in d:
            if j!=n:cols[j].add(i)
    def remove(i):
        row=rows.pop(i);keys.pop(tuple(sorted(row.items())))
        for j in row:
            if j!=n:cols[j].remove(i)
        return row
    for d in eqs:
        l=lcm(*(v.denominator for v in d.values()))
        insert({j:int(v*l) for j,v in d.items()})
    piv=[];free=set(range(n))
    while rows:
        i,j=min(((i,j) for i,row in rows.items() for j in row if j!=n),key=lambda p:((len(rows[p[0]])-1)*(len(cols[p[1]])-1),len(rows[p[0]]),len(cols[p[1]]),p[1],p[0]))
        p=remove(i);v=p[j];free.remove(j);piv.append((j,p));affected=list(cols[j])
        for ii in affected:
            r=remove(ii);w=r[j];g=gcd(v,w);a=v//g;b=w//g
            rr={k:a*z for k,z in r.items() if k!=j}
            for k,z in p.items():
                if k!=j:rr[k]=rr.get(k,0)-b*z
            insert(rr)
    assert not free,('nonunique system',free)
    z={}
    for j,row in reversed(piv):z[j]=(F(row.get(n,0))-sum(v*z[k] for k,v in row.items() if k not in (j,n)))/row[j]
    return z



def candidates(M,slopes=(1,)):
    ans=[];seen=set()
    for k in range(4,10):
        directions={(1,1)}
        for h in slopes:
            if h>1:
                for r in range(1,(k-1)*h):
                    if r%h and gcd(r,h)==1:directions.add((h,-r))
        for a in range(M//(k+1),(M+k-2)//(k-1)):
            for h,v in sorted(directions):
                low=max(0,-v,M-k*a,M-k*(a+h)-v)
                high=min(a,a+h-v,M-(k-1)*a,M-(k-1)*(a+h)-v)
                for b in range(low,high+1):
                    cell=(k,a,b,h,v)
                    refl=(k,a,M-b-(k-1)*a,h,-v-(k-1)*h)
                    cell=min(cell,refl)
                    if cell not in seen:seen.add(cell);ans.append(cell)
    return ans
def rows(M,support):
    P=[defaultdict(F) for _ in range(M//2)]
    Q=[defaultdict(F) for _ in range(M//3+1)]
    for w,(k,a,b,h,v) in enumerate(support):
        assert all(type(x) is int for x in (k,a,b,h,v)) and 4<=k<=9 and h>0
        for aa,bb in ((a,b),(a+h,b+v)):
            assert 0<=bb<=aa and bb+(k-1)*aa<=M<=bb+k*aa
        for aa in range(a,a+h):Q[aa][w]=F(1)
        for j in range(k):
            l=b+j*a;r=l+v+j*h
            assert l!=r
            l,r=sorted((l,r))
            for x in range(l,r):
                P[min(x,M-1-x)][w]+=F(h,2*(r-l))
    return P,Q
def mat(rows,n):
    import numpy as np
    from scipy.sparse import coo_array
    ii=[];jj=[];dd=[]
    for i,r in enumerate(rows):
        for j,v in r.items():
            if v:ii.append(i);jj.append(j);dd.append(float(v))
    return coo_array((dd,(ii,jj)),shape=(len(rows),n)).tocsr()
def replay(data):
    M=data['M'];cap=F(data['cap']);support=[tuple(c) for c in data['support']]
    assert type(M) is int and M>0 and M%2==0 and 0<cap<=1 and len(set(support))==len(support)
    P,Q=rows(M,support);n=len(support)
    eq=[{**r,n:F(1)} for r in P]+[{**Q[i],n:cap} for i in data['active']]
    eq += [{j:F(1),n:F(v)} for j,v in data.get('free',[])]
    z=eliminate(eq,n)
    assert all(v>0 for v in z.values())
    assert all(sum(z[j]*v for j,v in r.items())==1 for r in P)
    load=max(sum(z[j]*v for j,v in r.items()) for r in Q)
    assert load<=cap
    mass=sum(c[3]*z[j]/M for j,c in enumerate(support) if c[0]==9)
    assert sum(c[0]*c[3]*z[j]/M for j,c in enumerate(support))==1
    if 'upper_bound' in data:assert mass<F(data['upper_bound'])
    return {'M':M,'segments':n,'cap':str(cap),'load':str(load),'mass':str(mass),'mass_float':float(mass),'strict_modulus_slack':cap<1}
def discover(M,cap,slopes=(1,)):
    import numpy as np
    from scipy.optimize import linprog
    support=candidates(M,slopes)
    for it in range(6):
        P,Q=rows(M,support);n=len(support)
        c=np.array([v[3]/M if v[0]==9 else 0 for v in support])
        r=linprog(c,A_eq=mat(P,n),b_eq=np.ones(len(P)),A_ub=mat(Q,n),b_ub=np.full(len(Q),float(cap)),bounds=(0,None),method='highs-ipm',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
        assert r.success,r.message
        keep=[j for j,v in enumerate(r.x) if v>1e-9]
        if len(keep)==n:break
        support=[support[j] for j in keep]
    else:raise AssertionError('support reduction')
    active=[i for i,row in enumerate(Q) if abs(sum(r.x[j]*float(v) for j,v in row.items())-float(cap))<1e-7]
    data={'M':M,'cap':str(cap),'support':support,'active':active,'free':[]}
    try:out=replay(data)
    except AssertionError as e:
        if e.args and isinstance(e.args[0],tuple) and e.args[0][0]=='nonunique system':
            data['free']=[(j,str(F(round(r.x[j]*10**12),10**12))) for j in sorted(e.args[0][1])]
            out=replay(data)
        else:raise
    return data,out

def price_discover(base,denominators=(1,2,3),max_positive=3,max_rounds=40,batch=250,progress=False):
    import numpy as np
    from scipy.optimize import linprog
    M=base["M"];cap=F(base["cap"])
    pool=set(candidates(M,denominators))
    for k in range(4,10):
        for h in denominators:
            for v in range(1,max_positive*h+1):
                if gcd(h,v)!=1:continue
                for a in range(M//(k+1),(M+k-2)//(k-1)):
                    low=max(0,-v,M-k*a,M-k*(a+h)-v)
                    high=min(a,a+h-v,M-(k-1)*a,M-(k-1)*(a+h)-v)
                    for b in range(low,high+1):
                        cell=(k,a,b,h,v)
                        refl=(k,a,M-b-(k-1)*a,h,-v-(k-1)*h)
                        pool.add(min(cell,refl))
    pool=sorted(pool);index={c:j for j,c in enumerate(pool)}
    support=[]
    for c in base["support"]:
        if len(c)==4:k,a,b,v=c;h=1
        else:k,a,b,h,v=c
        support.append(min((k,a,b,h,v),(k,a,M-b-(k-1)*a,h,-v-(k-1)*h)))
    selected=sorted(set(index[c] for c in support))
    pv=np.array(pool,dtype=np.int32);ks,aa,bb,hh,vv=pv.T
    records=[]
    for it in range(max_rounds):
        support=[pool[j] for j in selected]
        P,Q=rows(M,support);n=len(support)
        cost=np.array([v[3]/M if v[0]==9 else 0 for v in support])
        r=linprog(cost,A_eq=mat(P,n),b_eq=np.ones(len(P)),A_ub=mat(Q,n),b_ub=np.full(len(Q),float(cap)),bounds=(0,None),method="highs-ipm",options={"dual_feasibility_tolerance":1e-8,"primal_feasibility_tolerance":1e-8})
        assert r.success,r.message
        point=np.r_[r.eqlin.marginals,r.eqlin.marginals[::-1]]
        pp=np.r_[0,np.cumsum(point)]
        qp=np.r_[0,np.cumsum(r.ineqlin.marginals)]
        prices=np.where(ks==9,hh/M,0.)-(qp[aa+hh]-qp[aa])
        for j in range(9):
            use=np.flatnonzero(ks>j)
            left=bb[use]+j*aa[use];step=vv[use]+j*hh[use];right=left+step
            assert np.all(step!=0)
            lo=np.minimum(left,right);hi=np.maximum(left,right)
            prices[use]-=hh[use]*(pp[hi]-pp[lo])/(2*np.abs(step))
        prices[selected]=np.inf
        good=np.flatnonzero(prices < -1e-9)
        record={"iteration":it,"mass":float(r.fun),"selected":n,"candidates":len(pool),"negative_prices":len(good),"min_price":float(np.min(prices))}
        records.append(record)
        if progress:print(json.dumps({"progress":record}),flush=True)
        if len(good)==0:break
        take=good[np.argsort(prices[good])[:batch]]
        selected=sorted(set(selected[j] for j,z in enumerate(r.x) if z>1e-9)|set(map(int,take)))
    # The final solve yields a feasible upper bound even if pricing has not converged.
    support=[support[j] for j,z in enumerate(r.x) if z>1e-9]
    for _ in range(6):
        P,Q=rows(M,support);n=len(support)
        c=np.array([v[3]/M if v[0]==9 else 0 for v in support])
        r=linprog(c,A_eq=mat(P,n),b_eq=np.ones(len(P)),A_ub=mat(Q,n),b_ub=np.full(len(Q),float(cap)),bounds=(0,None),method="highs-ipm",options={"dual_feasibility_tolerance":1e-8,"primal_feasibility_tolerance":1e-8})
        assert r.success,r.message
        keep=[j for j,z in enumerate(r.x) if z>1e-9]
        if len(keep)==n:break
        support=[support[j] for j in keep]
    else:raise AssertionError("support reduction")
    active=[i for i,row in enumerate(Q) if abs(sum(r.x[j]*float(v) for j,v in row.items())-float(cap))<1e-7]
    data={"M":M,"cap":str(cap),"support":support,"active":active,"free":[]}
    if progress:print(json.dumps({"numerical_candidate":data,"mass":float(r.fun)}),flush=True)
    try:out=replay(data)
    except AssertionError as e:
        if e.args and isinstance(e.args[0],tuple) and e.args[0][0]=="nonunique system":
            data["free"]=[(j,str(F(round(r.x[j]*10**12),10**12))) for j in sorted(e.args[0][1])]
            out=replay(data)
        else:raise
    out["pricing_rounds"]=records
    return data,out

def incremental_price(base,denominators=(1,2,3),max_positive=3,max_rounds=30,batch=1000,progress=False):
    import numpy as np
    from scipy.optimize import linprog
    import scipy.optimize._highspy._core as highs
    M=base["M"];cap=F(base["cap"])
    pool=set(candidates(M,denominators))
    for k in range(4,10):
        for h in denominators:
            for v in range(1,max_positive*h+1):
                if gcd(h,v)!=1:continue
                for a in range(M//(k+1),(M+k-2)//(k-1)):
                    low=max(0,-v,M-k*a,M-k*(a+h)-v)
                    high=min(a,a+h-v,M-(k-1)*a,M-(k-1)*(a+h)-v)
                    for b in range(low,high+1):
                        cell=(k,a,b,h,v)
                        refl=(k,a,M-b-(k-1)*a,h,-v-(k-1)*h)
                        pool.add(min(cell,refl))
    initial=[]
    for c in base["support"]:
        if len(c)==4:k,a,b,v=c;h=1
        else:k,a,b,h,v=c
        cc=min((k,a,b,h,v),(k,a,M-b-(k-1)*a,h,-v-(k-1)*h))
        initial.append(cc);pool.add(cc)
    pool=sorted(pool);index={c:j for j,c in enumerate(pool)}
    selected=sorted(set(index[c] for c in initial))
    pv=np.array(pool,dtype=np.int32);ks,aa,bb,hh,vv=pv.T
    support=[pool[j] for j in selected]
    P,Q=rows(M,support);n=len(support);nP=len(P);nQ=len(Q);N=nP+nQ
    A=mat(P+Q,n).tocsc()
    lp=highs.HighsLp();lp.num_col_=n;lp.num_row_=N
    lp.col_cost_=np.array([v[3]/M if v[0]==9 else 0 for v in support]);lp.col_lower_=np.zeros(n);lp.col_upper_=np.full(n,highs.kHighsInf)
    lp.row_lower_=np.r_[np.ones(nP),np.full(nQ,-highs.kHighsInf)];lp.row_upper_=np.r_[np.ones(nP),np.full(nQ,float(cap))]
    lp.a_matrix_.format_=highs.MatrixFormat.kColwise;lp.a_matrix_.num_col_=n;lp.a_matrix_.num_row_=N;lp.a_matrix_.start_=A.indptr.astype(np.int32);lp.a_matrix_.index_=A.indices.astype(np.int32);lp.a_matrix_.value_=A.data
    solver=highs._Highs();solver.setOptionValue("threads",1);solver.setOptionValue("output_flag",False);solver.setOptionValue("presolve","off");solver.setOptionValue("solver","simplex");solver.setOptionValue("simplex_strategy",4)
    solver.setOptionValue("dual_feasibility_tolerance",1e-8);solver.setOptionValue("primal_feasibility_tolerance",1e-8);solver.passModel(lp)
    records=[]
    for it in range(max_rounds):
        solver.run();assert solver.getModelStatus()==highs.HighsModelStatus.kOptimal,str(solver.getModelStatus())
        sol=solver.getSolution();alpha=np.array(sol.row_dual[:nP]);beta=np.array(sol.row_dual[nP:])
        pp=np.r_[0,np.cumsum(np.r_[alpha,alpha[::-1]])];qp=np.r_[0,np.cumsum(beta)]
        prices=np.where(ks==9,hh/M,0.)-(qp[aa+hh]-qp[aa])
        for j in range(9):
            use=np.flatnonzero(ks>j);left=bb[use]+j*aa[use];step=vv[use]+j*hh[use];right=left+step
            assert np.all(step!=0)
            prices[use]-=hh[use]*(pp[np.maximum(left,right)]-pp[np.minimum(left,right)])/(2*np.abs(step))
        prices[selected]=np.inf;good=np.flatnonzero(prices < -1e-9)
        record={"iteration":it,"mass":solver.getObjectiveValue(),"selected":len(selected),"candidates":len(pool),"negative_prices":len(good),"min_price":float(np.min(prices))}
        records.append(record)
        if progress:print(json.dumps({"progress":record}),flush=True)
        if len(good)==0 or it+1==max_rounds:break
        take=list(map(int,good[np.argsort(prices[good])[:batch]]))
        added=[pool[j] for j in take];PP,QQ=rows(M,added);B=mat(PP+QQ,len(added)).tocsc()
        solver.addCols(len(added),np.array([v[3]/M if v[0]==9 else 0 for v in added]),np.zeros(len(added)),np.full(len(added),highs.kHighsInf),B.nnz,B.indptr.astype(np.int32),B.indices.astype(np.int32),B.data)
        selected.extend(take)
    xx=np.array(sol.col_value);support=[pool[j] for j,x in zip(selected,xx) if x>1e-9]
    for _ in range(6):
        P,Q=rows(M,support);n=len(support)
        c=np.array([v[3]/M if v[0]==9 else 0 for v in support])
        r=linprog(c,A_eq=mat(P,n),b_eq=np.ones(len(P)),A_ub=mat(Q,n),b_ub=np.full(len(Q),float(cap)),bounds=(0,None),method="highs-ipm",options={"dual_feasibility_tolerance":1e-8,"primal_feasibility_tolerance":1e-8})
        assert r.success,r.message
        keep=[j for j,z in enumerate(r.x) if z>1e-9]
        if len(keep)==n:break
        support=[support[j] for j in keep]
    else:raise AssertionError("support reduction")
    active=[i for i,row in enumerate(Q) if abs(sum(r.x[j]*float(v) for j,v in row.items())-float(cap))<1e-7]
    data={"M":M,"cap":str(cap),"support":support,"active":active,"free":[]}
    if progress:print(json.dumps({"numerical_candidate":data,"mass":float(r.fun)}),flush=True)
    try:out=replay(data)
    except AssertionError as e:
        if e.args and isinstance(e.args[0],tuple) and e.args[0][0]=="nonunique system":
            data["free"]=[(j,str(F(round(r.x[j]*10**12),10**12))) for j in sorted(e.args[0][1])]
            out=replay(data)
        else:raise
    out["pricing_rounds"]=records
    return data,out
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--M",type=int,default=360);p.add_argument("--cap",default="99999/100000");p.add_argument("--slopes",default="1,2,3");p.add_argument("--replay");p.add_argument("--base");p.add_argument("--positive",type=int,default=3);p.add_argument("--rounds",type=int,default=40)
    a=p.parse_args()
    if a.replay:print(json.dumps(replay(json.load(open(a.replay))),indent=2))
    elif a.base:
        d,r=incremental_price(json.load(open(a.base)),tuple(map(int,a.slopes.split(","))),a.positive,a.rounds,progress=True)
        print(json.dumps({"certificate":d,"receipt":r},indent=2))
    else:
        d,r=discover(a.M,F(a.cap),tuple(map(int,a.slopes.split(","))))
        print(json.dumps({"certificate":d,"receipt":r},indent=2))
