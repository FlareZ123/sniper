#!/usr/bin/env python3
"""Exact-certificate search for the seven remaining order-26 b=7 profiles.
Uses pinned A30 repair recurrence; floating point LP only proposes certificates.
New: simultaneous seed mixtures, W-defect strategies, and E-W incidence budgets.
Any uncovered profile is reported, not silently counted as an exclusion.
"""
import argparse,json,math,sys,time
from functools import lru_cache as cache
from fractions import Fraction as Q
from itertools import product, permutations
from collections import Counter
import numpy as np
from scipy.optimize import linprog
import order27_high_agent30 as B
B.M,B.A,B.LG=23,10,(2,1)
M,A,b,g,t,LG=23,10,7,4,3,(2,1)
C=B.C
X,Y,UN,I,PS,ADJ,PAIRS,MASKS=B.X,B.Y,B.UN,B.I,B.PS,B.ADJ,B.PAIRS,B.MASKS

def profiles(u):
    yield from B.profiles(u)

def valid_graphs(a):
    xs=[sum(a[j] for j in X[i]) for i in range(3)]
    for D in ADJ:
        if any(xs[i]+D[i].bit_count()<2 for i in range(3)):continue
        if any(a[Y[i]]+int((D[i]&(7^(1<<i)))==(7^(1<<i)))<1 for i in range(3)):continue
        if any(sum(c for c,k in zip(a,MASKS) if k&p==p or k&q==q)
            +sum(1 for i in range(3) if not((p|q)>>i&1) and (D[i]&p==p or D[i]&q==q))
            +(p|q).bit_count()<b for p,q in PAIRS):continue
        yield D

@cache(None)
def cost(d,l,p,q,r,s,x,y):
    return B.cost(M,b,g,(d,l),t,LG,p,q,r,s,x,y)
@cache(None)
def cap(d,l,r,s):
    return max(y for y in range(M+1-r-s) if cost(d,l,3,3,r,s,0,y)<=A-t-r-s)

@cache(None)
def frontier(d,l,p,q,r,s,K,cs,cx,cy):
    return tuple((x,y) for x,y in B.failfront(d,l,r,s,K,cs,cx,cy)) if p==q==3 else general_frontier(d,l,p,q,r,s,K,cs,cx,cy)
def general_frontier(d,l,p,q,r,s,K,cs,cx,cy):
    out=[];besty=cy+1
    for x in range(cx+1):
        hi=min(cy,cs-x,besty-1)
        if hi<0:break
        for y in range(hi+1):
            if cost(d,l,p,q,r,s,x,y)>K:
                out.append((x,y));besty=y;break
        if besty==0:break
    return tuple(out)

def lowdata(a,D,d):
    xs=tuple(sum(a[j] for j in X[i]) for i in range(3))
    lows=tuple(i for i in range(3) if xs[i]<=7 and d+a[Y[i]]+bool(D[i])>=10)
    dbl=tuple(i for i in range(3) if xs[i]>=21-2*d and any(
        xs[j]+bool(D[j]&(1<<(3-i-j)))<=7 for j in range(3) if j!=i))
    return xs,lows,dbl

def trace_types(a,D,d,l,e,c1):
    xs,lows,dbl=lowdata(a,D,d)
    checks=[]
    for p,q in PAIRS:
        for p,q in ((p,q),(q,p)):
            wc=sum(c for c,k in zip(a,MASKS) if k&q==q)
            z=sum(1 for i in range(3) if not((p|q)>>i&1) and (D[i]&q)==q)
            need=b-(p|q).bit_count()-1-wc-z
            if need>0:checks.append((tuple(j for j,k in enumerate(MASKS) if k&p==p and k&q!=q),need))
    degs=[]
    for q in range(1,8):
        js=tuple(j for j,k in enumerate(MASKS) if k&q==q)
        wc=sum(a[j] for j in js)
        z=sum(1 for i in range(3) if not(q>>i&1) and (D[i]&q)==q)
        degs.append((js,b-1-q.bit_count()-wc-z))
    # If an exterior trace in X_i dominates E by the double exchange,
    # use that trace plus D blue and the exact red-repair capacity.
    forbidden={s for s in range(1,8) if cost(d,l,0,3,0,s,23-s,0)<=7-s}
    raw=[[],[]]
    for m in product(*(range(v+1) for v in a)):
        if any(sum(m[j] for j in X[i])<1 for i in range(3)):continue
        if any(m[Y[i]]==0 for i in lows):continue
        if any(sum(m[j] for j in X[i]) in forbidden for i in dbl):continue
        if any(sum(m[j] for j in js)<need for js,need in checks):continue
        dv=max(d,max(z+sum(m[j] for j in js) for js,z in degs))
        if sum(m)<dv-e+1:continue
        if any(m[Y[i]]==0 and sum(m[j] for j in UN[i])<dv-a[I[i]]+int(bool(D[i]))+int(dv>xs[i]+D[i].bit_count()) for i in range(3)):continue
        # The exact exchange union lower bound may eliminate additional
        # traces for a low displaced anchor (arbitrary-D low-degree theorem).
        if any(m[Y[i]]==0 and xs[i]<=7 and dv+sum(a[j]-m[j] for j in UN[i])+bool(D[i])>=10 for i in range(3)):continue
        raw[0].append(m)
        if sum(m)>=dv-e+c1+2:raw[1].append(m)
    def minima(L):
        ret=[]
        for m in sorted(L,key=sum):
            if not any(all(x<=y for x,y in zip(o,m)) for o in ret):ret.append(m)
        return tuple(ret)
    return tuple(minima(L) for L in raw)

def direct_bin(a,D,d,l):
    xs,lows,dbl=lowdata(a,D,d)
    e=M-sum(a)
    for i in lows:
        yi=a[Y[i]]
        if not yi:return True
        if yi<=7 and cost(d,l,1,2,yi,0,0,e+a[I[i]])<=7-yi:return True
        if any(yi+a[Y[j]]<=8 for j in lows if i!=j):return True
    return False

def qprob(n,k,r):
    return Q(C(n-k,r),C(n,r)) if 0<=r<=n else Q(0)

def forced_strategies(a,D):
    # All unselected W are served by both anchor colours; each white
    # anchor has selected neighbours of both colours (literal count).
    yield from B.strategies(a,D)

def strategy_rows(a,D,d,l,e,types,h,c1):
    """yield (spec, exact vector scores) ; W expected contribution is spread
    equally across all e exterior vertices, hence the vector sums correctly."""
    n=len(types);u=sum(a);tm=np.array(types,dtype=np.int16)
    @cache(None)
    def probs(R):
        return tuple(math.prod((qprob(c,k,r) for c,k,r in zip(a,m,R)),start=Q(1)) for m in types)
    # First use novel uniform W sampling, with W allowed to be deficient.
    # All anchors are selected; their colour partition is fixed.
    for redmask in range(4): # 0 all blue; otherwise i=0 present; complements cover all
        if redmask not in (0,1,3):continue
        # use every split, not merely representatives after fixing anchor labels
    for rm in (0,1,2,3,4,5,6):
        bm=7^rm
        for r in range(8):
            for s in range(8-r):
                if not(r or rm) or not(s or bm):continue
                if r+s>u:continue
                p,q=rm.bit_count(),bm.bit_count()
                cx=e+sum(c for c,k in zip(a,MASKS) if not(k&rm))
                cy=e+sum(c for c,k in zip(a,MASKS) if not(k&bm))
                cx=min(cx,M-r-s);cy=min(cy,M-r-s)
                cs=2*e+u-r-s
                f=frontier(d,l,p,q,r,s,7-r-s,cs,cx,cy)
                for al,be in B.lin2(f):
                    if not f:
                        yield ("uniform",rm,r,s,str(al),str(be)),tuple(Q(0) for _ in types)
                        continue
                    # W closed E coverage gives W-degree lower bound outside C.
                    wt=max(0,d-e+c1+1);ct=max(0,d-e)
                    wprob=Q(u-r-s,u)
                    wg=wb=Q(0);diff=[]
                    for count,k in zip(a,MASKS):
                        v=wprob*(al*qprob(u-1,wt,r)*int(not(k&rm))+be*qprob(u-1,wt,s)*int(not(k&bm)))
                        w=wprob*(al*qprob(u-1,ct,r)*int(not(k&rm))+be*qprob(u-1,ct,s)*int(not(k&bm)))
                        wg+=count*v;diff.extend([max(Q(0),w-v)]*count)
                    wscore=wg+sum(sorted(diff,reverse=True)[:l-h])
                    val=tuple(al*qprob(u,sum(m),r)+be*qprob(u,sum(m),s)+wscore/e for m in types)
                    yield ("uniform",rm,r,s,str(al),str(be)),val
    # Then exploit all bin strategies, which cost zero on W.
    for Dc,R,S in forced_strategies(a,D):
        r,s=sum(R),sum(S);nd=sum(x!=0 for x in Dc);K=A-nd-r-s
        pr,pb=probs(R),probs(S)
        both=tuple(x+y for x,y in zip(R,S));cs=e if not any(probs(both)) else 2*e
        f=frontier(d,l,3,3,r,s,K,cs,e if any(pr) else 0,e if any(pb) else 0)
        for al,be in B.lin2(f):
            val=tuple(al*x+be*y for x,y in zip(pr,pb))
            yield ("forced",Dc,R,S,str(al),str(be)),val

def incidence(a,e,l,h,c1):
    # If C has h exterior vertices, l-h W vertices have no E-coverage cap.
    nc=l-h;capE=e-c1-1
    assert capE>=0
    return tuple(a[j]*capE+min(a[j],nc)*(c1+1) for j in range(6))+(sum(a)*capE+nc*(c1+1),)

def exact_bound(weights,vals,lam,types,groups,counts,caps):
    score=sum(x*y for x,y in zip(lam,caps))
    for group,count in zip(groups,counts):
        if not count:continue
        score+=count*max(sum(w*V[j] for w,V in zip(weights,vals))-sum(v*m for v,m in zip(lam,types[j]+(sum(types[j]),))) for j in group)
    return score

def mixed(a,D,d,l,e,h,c1,raw0,raw1):
    types=raw0+raw1 if h else raw1
    groups=(tuple(range(len(raw0))),tuple(range(len(raw0),len(types)))) if h else (tuple(range(len(types))),)
    counts=(h,e-h) if h else (e,)
    caps=incidence(a,e,l,h,c1)
    if not types or any(count and not group for count,group in zip(counts,groups)):return ("empty",)
    if any(sum(count*min((types[j]+(sum(types[j]),))[k] for j in group) for group,count in zip(groups,counts) if count)>caps[k] for k in range(7)):
        return ("incidence",)
    # Check every direct strategy exactly, with no numerical certificate.
    rows=[];fs=[];seen=set()
    for spec,V in strategy_rows(a,D,d,l,e,types,h,c1):
        value=sum(count*max(V[j] for j in group) for group,count in zip(groups,counts) if count)
        if value<1:return ("single",str(value),spec)
        if all(v>=Q(1,e) for v in V):continue
        if V in seen:continue
        seen.add(V);rows.append((spec,V));fs.append([float(v) for v in V])
    if not rows:return None
    # Keep strong and diverse rows; discarding rows can cause only unresolved
    # cases, not a false exclusion. Full LP if reduced subset fails.
    mat=np.array(fs)
    n=len(types); G=len(groups)
    NN=np.array([m+(sum(m),) for m in types],dtype=float)
    Z=np.zeros((n,G))
    for gi,group in enumerate(groups):Z[list(group),gi]=-1
    for reduce in (True,False):
        ix=np.arange(len(rows))
        if reduce and len(ix)>400:
            ix=np.unique(np.r_[np.argsort(mat.max(1))[:160],np.argsort(mat.mean(1))[:120],
                    np.argmin(mat,axis=0),np.argsort(mat.min(1))[:120]])
        m=len(ix)
        obj=np.r_[np.zeros(m),np.array(counts,dtype=float),np.array(caps,dtype=float)]
        cons=np.column_stack([mat[ix].T,Z,-NN])
        eq=np.r_[np.ones(m),np.zeros(G+7)][None,:]
        res=linprog(obj,A_ub=cons,b_ub=np.zeros(n),A_eq=eq,b_eq=[1.0],
                    bounds=[(0,None)]*m+[(None,None)]*G+[(0,None)]*7,method="highs")
        if not res.success or res.fun>=1-1e-8:continue
        active=[i for i in range(m) if res.x[i]>1e-10]
        for den in (100000,1000000000):
            w=[Q(max(0,round(float(res.x[i])*den)),den) for i in active]
            if not sum(w):continue
            w=[x/sum(w) for x in w]
            lam=[Q(max(0,round(float(x)*den)),den) for x in res.x[m+G:]]
            vals=[rows[ix[i]][1] for i in active]
            bound=exact_bound(w,vals,lam,types,groups,counts,caps)
            if bound<1:
                return ("mixture",str(bound),[(rows[ix[i]][0],str(v)) for i,v in zip(active,w)],list(map(str,lam)))
    return None

def main():
    ap=argparse.ArgumentParser();ap.add_argument("d",type=int);ap.add_argument("l",type=int);ap.add_argument("u",type=int)
    ap.add_argument("--shard",type=int,default=0);ap.add_argument("--shards",type=int,default=1);ap.add_argument("--limit",type=int,default=0);args=ap.parse_args()
    d,l,u=args.d,args.l,args.u;e=M-u;c0=cap(d,l,l,0);c1=cap(d,l,l,1)
    print("PARAM",d,l,u,"e",e,"c0",c0,"c1",c1,"shard",args.shard,args.shards,flush=True)
    q=min(l,e-c0-1)
    if q<0:print("MONO CLOSE");return
    counts=Counter();bad=[];worst=Q(0);t0=time.time();k=0
    outname=f"frontier144_{d}_{l}_{u}_{args.shard}.jsonl"
    with open(outname,"w") as out:
        for a in profiles(u):
            for D in valid_graphs(a):
                k+=1
                if (k-1)%args.shards!=args.shard:continue
                counts["total"]+=1
                if args.limit and counts["total"]>args.limit:break
                if direct_bin(a,D,d,l):
                    counts["bin"]+=1;continue
                raw0,raw1=trace_types(a,D,d,l,e,c1)
                if not raw1 and q<e:
                    counts["trace"]+=1;continue
                result=[]
                for h in range(q+1):
                    rec=mixed(a,D,d,l,e,h,c1,raw0,raw1)
                    if rec is None:
                        bad.append((a,D,h));counts["unresolved"]+=1
                        if len(bad)<=12:print("OPEN",a,D,h,len(raw0),len(raw1),flush=True)
                        break
                    counts[rec[0]]+=1
                    if rec[0] in ("single","mixture"):worst=max(worst,Q(rec[1]))
                    result.append(rec)
                out.write(json.dumps([a,D,result,rec is not None])+"\n")
                if counts["total"]%100==0:print("PROGRESS",dict(counts),"worst",worst,"secs",round(time.time()-t0,1),flush=True)
            if args.limit and counts["total"]>args.limit:break
    print("SUMMARY",json.dumps(dict(d=d,l=l,u=u,shard=args.shard,shards=args.shards,counts=dict(counts),bad=bad,worst=str(worst),seconds=time.time()-t0)),flush=True)
    print("COMPLETE" if not bad and not args.limit else "INCOMPLETE",flush=True)
if __name__=="__main__":main()
