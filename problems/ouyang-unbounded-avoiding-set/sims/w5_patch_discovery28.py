#!/usr/bin/env python3
"""Targeted finite W5 relation-patch certificate search.
A found weighted half-bound would imply global exclusion by translation averaging.
A found rational distribution is only a certificate against this patch, not W5.
Numerical LP or solver timeout is never labeled an exclusion."""
import argparse,itertools,json,math,random
from fractions import Fraction
from pathlib import Path
from collections import defaultdict
from ortools.sat.python import cp_model
from scipy.optimize import linprog
import numpy as np
S=((1,0,0,0),(0,1,0,0),(0,0,0,1),(0,0,0,0),(0,0,1,0),(2,2,-2,1))
M=(2,2,1,2,2,1)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def dot(v): return tuple(sum(v[i]*S[i][j] for i in range(6)) for j in range(4))
def patch(mode):
    rows={k:defaultdict(list) for k in (5,6)}
    for v in itertools.product(*(range(m+1) for m in M)):
        if sum(v) in rows: rows[sum(v)][dot(v)].append(v)
    L=set(rows[6]); R=set(rows[5])
    h=dot(M)
    if mode.startswith("paired"):
        if mode=="paired-shift": h=add(h,sub(S[0],S[3]))
        L,R=L|{sub(h,r) for r in R},R|{sub(h,l) for l in L}
    L,R=sorted(L),sorted(R)
    V=[(0,v) for v in L]+[(1,v) for v in R]
    idx={v:i for i,v in enumerate(V)}
    nbr=[set() for _ in V]
    for j,r in enumerate(R,len(L)):
        for s in S:
            i=idx.get((0,add(r,s)))
            if i is not None: nbr[i].add(j);nbr[j].add(i)
    perms=[]
    for a,b,c in itertools.product((0,1),repeat=3):
        p=list(range(6))
        if a:p[0],p[1]=p[1],p[0]
        if b:p[3],p[4]=p[4],p[3]
        if c:p=[(i+3)%6 for i in p]
        perms.append(p)
    if mode=="canonical":
        autos=[]
        for p in perms:
            perm=[]
            for side,q in V:
                v=rows[6-side][q][0]
                z=[0]*6
                for i in range(6):z[p[i]]=v[i]
                perm.append(idx[side,dot(z)])
            autos.append(perm)
    else:
        autos=[list(range(len(V))),[idx[1-side,sub(h,q)] for side,q in V]]
    for perm in autos:
        assert len(set(perm))==len(V)
        assert all({perm[j] for j in nbr[i]}==nbr[perm[i]] for i in range(len(V)))
    roots=[min(p[i] for p in autos) for i in range(len(V))]
    unique=sorted(set(roots)); remap={r:i for i,r in enumerate(unique)}
    orbit=[remap[r] for r in roots]
    O=len(unique); counts=[[0]*O for _ in range(2)]
    for i,(side,_) in enumerate(V): counts[side][orbit[i]]+=1
    print("PATCH",mode,"left",len(L),"right",len(R),"edges",sum(map(len,nbr))//2,"orbits",O,flush=True)
    return V,nbr,orbit,counts,autos
def legal(A,nbr):
    return all(len(nbr[i]&A)<=1 for i in A)
def pattern(A,orb,O):
    c=[0]*O
    for i in A:c[orb[i]]+=1
    return tuple(c)
def greedy(nbr,order,start=()):
    A=set(start)
    assert legal(A,nbr)
    for i in order:
        if i in A:continue
        n=nbr[i]&A
        if len(n)>1:continue
        if n and any(nbr[j]&A for j in n):continue
        A.add(i)
    assert legal(A,nbr);return A
def master(counts,cuts,W,secs):
    O=len(counts[0]);m=cp_model.CpModel()
    w=[m.new_int_var(0,W,f"w{i}") for i in range(O)]
    for row in counts:m.add(sum(a*b for a,b in zip(row,w))==W)
    for c in cuts:m.add(sum(a*b for a,b in zip(c,w))<=W)
    t=m.new_int_var(0,W,"minw")
    for x in w:m.add(t<=x)
    m.maximize(t)
    sl=cp_model.CpSolver();sl.parameters.max_time_in_seconds=secs;sl.parameters.num_search_workers=4
    st=sl.solve(m)
    if st in (cp_model.OPTIMAL,cp_model.FEASIBLE):return [sl.value(x) for x in w]
    print("MASTER",sl.status_name(st),flush=True);return None
def separate(nbr,weights,W,secs,hint,seed):
    m=cp_model.CpModel();x=[m.new_bool_var(f"x{i}") for i in range(len(nbr))]
    for i,N in enumerate(nbr):
        for j,k in itertools.combinations(sorted(N),2):m.add_bool_or([x[i].Not(),x[j].Not(),x[k].Not()])
    obj=sum(a*b for a,b in zip(weights,x))
    m.add(obj>=W+1);m.maximize(obj)
    if hint is not None:
        for i,b in enumerate(x):m.add_hint(b,int(i in hint))
    sl=cp_model.CpSolver();sl.parameters.max_time_in_seconds=secs;sl.parameters.num_search_workers=4;sl.parameters.random_seed=seed
    st=sl.solve(m)
    if st in (cp_model.OPTIMAL,cp_model.FEASIBLE):
        A={i for i,b in enumerate(x) if sl.value(b)}
        assert legal(A,nbr) and sum(weights[i] for i in A)>W
        return st,A
    return st,None
def rational_pseudowitness(cuts,counts,paired):
    # Patterns are averaged over the exact patch automorphisms, so orbit
    # occupancy frequencies are their normalized counts.
    O=len(counts[0]);K=len(cuts);dim=1 if paired else 2
    sizes=[sum(counts[s][o] for s in (0,1)) for o in range(O)]
    A=np.zeros((O,K+dim))
    for o in range(O):
        A[o,:K]=[-c[o]/sizes[o] for c in cuts]
        side=0 if paired else int(counts[1][o]>0)
        A[o,K+side]=1
    eq=np.zeros((1,K+dim));eq[0,:K]=1
    res=linprog([0]*K+([-2] if paired else [-1,-1]),A_ub=A,b_ub=np.zeros(O),A_eq=eq,b_eq=[1],bounds=[(0,None)]*K+[(0,1)]*dim,method="highs")
    if not res.success or -res.fun<=1+1e-8:return None
    lamb=[Fraction(float(z)).limit_denominator(10**7) for z in res.x[:K]]
    total=sum(lamb)
    if total<=0:return None
    lamb=[x/total for x in lamb]
    occ=[sum(lamb[i]*cuts[i][o] for i in range(K))/sizes[o] for o in range(O)]
    if paired: val=2*min(occ)
    else:val=sum(min(occ[o] for o in range(O) if counts[s][o]) for s in (0,1))
    if val>1:
        print("EXACT PATCH BARRIER",val,"patterns",sum(x>0 for x in lamb),flush=True)
        return lamb,val
    return None
def main():
    p=argparse.ArgumentParser();p.add_argument("mode",choices=("canonical","paired","paired-shift"));p.add_argument("--rounds",type=int,default=80);p.add_argument("--seconds",type=float,default=5);p.add_argument("--W",type=int,default=100800);p.add_argument("--out",default="patch-result.json");args=p.parse_args()
    V,nbr,orb,counts,autos=patch(args.mode);O=len(counts[0]);rng=random.Random(28)
    records={};hint=None
    def addcut(A):
        assert legal(A,nbr)
        c=pattern(A,orb,O)
        if c in records:return False
        records[c]=sorted(A);return True
    for side in (0,1):addcut({i for i,(s,_) in enumerate(V) if s==side})
    for i in range(200):
        order=list(range(len(V)));rng.shuffle(order);addcut(greedy(nbr,order))
    status="unresolved"; payload={}
    for it in range(args.rounds):
        cuts=list(records)
        if it%10==0:
            pw=rational_pseudowitness(cuts,counts,args.mode!="canonical")
            if pw:
                lam,val=pw;status="exact_patch_barrier";payload={"value":str(val),"distribution":[[str(w),records[c]] for w,c in zip(lam,cuts) if w]};break
        w=master(counts,cuts,args.W,max(2,args.seconds))
        if w is None:
            pw=rational_pseudowitness(cuts,counts,args.mode!="canonical")
            if pw:
                lam,val=pw;status="exact_patch_barrier";payload={"value":str(val),"distribution":[[str(q),records[c]] for q,c in zip(lam,cuts) if q]}
            break
        weights=[w[o] for o in orb]
        assert sum(weights[i] for i,(s,_) in enumerate(V) if s==0)==args.W
        assert sum(weights[i] for i,(s,_) in enumerate(V) if s==1)==args.W
        st,A=separate(nbr,weights,args.W,args.seconds,hint,28+it)
        if A is not None:
            assert addcut(A),"exact master accepted a previously forbidden pattern"
            hint=A
            print("CUT",it,len(records),"occupancy",len(A),"weighted surplus",sum(weights[i] for i in A)-args.W,flush=True)
        elif st==cp_model.INFEASIBLE:
            status="candidate_half_bound"
            payload={"weights":weights,"side_weight":args.W,"warning":"CP-SAT infeasibility only; independent proof certificate required"}
            print("CANDIDATE weighted half-bound, NOT independently certified",flush=True);break
        else:
            print("SEPARATOR UNKNOWN",it,flush=True)
            # An unknown search is not an exclusion. Continue with new greedy cuts.
            for j in range(50):
                order=list(range(len(V)));rng.shuffle(order);addcut(greedy(nbr,order))
    result={"mode":args.mode,"status":status,"vertices":V,"adjacency":[sorted(n) for n in nbr],"automorphisms":autos,"rounds":it+1,"cuts":len(records),**payload}
    Path(args.out).write_text(json.dumps(result,indent=2))
    print("RESULT",status,flush=True)
if __name__=="__main__":main()
