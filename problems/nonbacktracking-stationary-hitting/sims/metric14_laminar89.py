"""A89 finite d14 refinement, exact arithmetic. Parent A82/A139 pinned.
This program tests sufficient local dual bounds, not graph enumeration.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
import json, os, sys
import metric14_unrestricted82 as P
from crossing_class_transport82 import crossing_possible
import metric14_span89 as Span
from metric14_pair89 import qbound_pair

beta2=F(299,14640)
BORDER=[26,28,30,34,38,42,46,50,54,58,24,32,36,40,44,48,52,56,60,22,20,18]

def ceildiv(a,b):return -((-a)//b)

@lru_cache(None)
def cut_feasible(t,J,s,K,r):
    """Necessary conditions on both connected shores of a selected cut."""
    jr=None if r in (None,2) else (14-r)//2
    for m in range(1,t//2+1):
        n=t-m
        for c in range(4,K+1,2):
            for root_left in (False,True) if jr is not None else (False,):
                jl=jr if root_left else None
                jright=jr if jr is not None and not root_left else None
                def bounds(m,jfixed):
                    if m==1:
                        j=(14-c)//2
                        return (j,j) if 0<=j<=5 and (jfixed is None or j==jfixed) else (1,0)
                    return (0 if jfixed is None else jfixed,
                            min(5*m if jfixed is None else jfixed+5*(m-1),6*m+1-c//2))
                low,high=bounds(m,jl); low2,high2=bounds(n,jright)
                for j in range(max(low,J-high2),min(high,J-low2)+1):
                    if max(0,(P.f(m)-c)//2-j)+max(0,(P.f(n)-c)//2-(J-j))<=s:
                        return True
    return False

@lru_cache(None)
def long_extra(Q,M,k,laminar):
    """Guaranteed extra unit credit beyond all nested charges and g4."""
    if Q<2 or M==3*Q:return F(0)
    if Q==2 and M==4:return beta2*max(0,4-k)
    if not laminar:
        return beta2*max(0,ceildiv(3*Q-M,Q-1)-k)
    slope=F(2*Q-1,3*(Q*Q+5*Q-2))
    out=[]
    # One long chord, span 3Q-M+1.
    if 2*Q+1<=M<3*Q:
        out.append(F(0) if k else beta2+slope*(3*Q-M-1))
    # L>=2, S=3Q-M+L. Rich-short bound follows from S and R>=2Q+3-M-L.
    lo=max(2,ceildiv(2*Q+6-M,3),ceildiv(3*Q-M,Q-1))
    hi=min(M,3*Q-M)
    if lo<=hi:
        A=3*Q+9-2*M; B=3*Q-M-k*(Q-2)
        cand={lo,hi}
        # Piecewise-linear integer minimum at endpoints or neighboring breakpoints.
        for x in (F(A,4),F(A-k,3),F(k),F(B)):
            cand.update((max(lo,min(hi,x.__floor__())),max(lo,min(hi,x.__ceil__()))))
        out.extend(beta2*max(0,L-k,A-3*L-k)+slope*max(0,B-L) for L in cand)
    return min(out) if out else None # impossible abstract Q,M

@lru_cache(None)
def intercept_k(t,K,J,s,k,Q,mode,laminar):
    """Upper bound for a deterministic threshold net correction at k omitted specials.
    k crossing special paths are unavailable to fund internal atom defects.
    mode=1 budget; mode=2 budget plus long/rich unit credit.
    """
    d=P.e(K)-P.e(K+2); W=P.W(K); u=2*(J+s-k)
    # Include zero as an upper bound even at infeasible positive k, safely relaxing.
    ans=F(0)
    for Ncut in range(1,Q+1):
        N=Ncut+1
        if k>(K-1)*Ncut:continue
        hlow=max(0,ceildiv(P.partmin(t,N,4)-u,2))
        hhigh=(K-2)*Ncut-2
        if hlow>hhigh:continue
        if K!=4:
            val=(W-d)*Ncut-2*d-d*hlow+d*k
            ans=max(ans,val);continue
        g=P.g4
        if Ncut==1:
            ans=max(ans,W-3*d+d*k);continue
        z8=F(max(0,P.partmin(t,N,8)-u),2)
        if Ncut==2:
            for H in range(hlow,hhigh+1):
                M=Ncut+2+H
                if k>M:continue
                if H==0:val=2*W-4*(d+g)+(d+g)*k
                else:val=2*W-d*M+d*k
                if mode>=2:
                    extra=long_extra(Ncut,M,k,laminar)
                    if extra is None:continue
                    val-=extra
                if mode>=3:
                    v=Span.bound(Ncut,M,k,laminar)
                    if v is None:continue
                    val=min(val,v)
                ans=max(ans,val)
            continue
        # A82 penalty P(D)=(d-2g)(D-4)/2+g max(0,D-8)/2.
        # Preserve its tradeoff with M; no reuse of the omitted special budget.
        for H in range(hlow,hhigh+1):
            M=Ncut+2+H
            if k>M:continue
            val=(W-d-g)*Ncut-2*(d+g)-(d-2*g)*H-g*z8+(d+g)*k
            if mode>=2:
                extra=long_extra(Ncut,M,k,laminar)
                if extra is None:continue
                val-=extra
            if mode>=3:
                v=Span.bound(Ncut,M,k,laminar,z8)
                if v is None:continue
                val=min(val,v)
            ans=max(ans,val)
    return ans

@lru_cache(None)
def affine_candidates(t,K,J,s,r,mode,laminar):
    if K<14 and not cut_feasible(t,J,s,K,r):return ((F(0),F(0)),)
    opts=[P.ref_K(t,K,J,s,True,True)]
    if K<=24:
        opts.append(P.bal_K(K,t,J,s,0))
        if K==16:opts.append(P.bal_K(K,t,J,s,1))
    if mode>=4 and K>=14:
        opts.append((P.W(K)*qbound_pair(t,K,J,s),F(0)))
    if mode and K<14:
        Q=int(P.qbound(t,K,J,s,True))
        vals=[intercept_k(t,K,J,s,k,Q,mode,laminar) for k in range(s+1)]
        d=P.e(K)-P.e(K+2)+(Span.gstar if K==4 and mode>=3 else P.g4 if K==4 else F(0))
        slopes={F(0),d}
        for i in range(s+1):
            for j in range(i+1,s+1):
                z=(vals[j]-vals[i])/(j-i)
                if 0<=z<=d:slopes.add(z)
        opts.extend((max(v-z*k for k,v in enumerate(vals)),z) for z in slopes)
    # Drop dominated pairs.
    out=[]
    for a,z in sorted(set(opts),key=lambda p:(p[0],p[1])):
        if not out or z<out[-1][1]:out.append((a,z))
    return tuple(out)

@lru_cache(None)
def specialcost(zs,root2):
    """Use intrinsic lowest cut level to couple resistance and omission cost."""
    floor_z=[(P.a,F(0))]+[(h,sum(v for j,v in zs if j>=K)) for K,h in P.rlevels.items()]
    nu=[];vc=[]
    for h,z in floor_z:
        assert 0<=z<=1
        def f(l):return (1-P.w0-z)*l/(l+h)-F(l,(l+h)**2)+F(l-1,2)*h/(l+h)
        v=min(F(1,2),f(2))
        if root2:v=min(F(1,2),f(2)+F(3,52)*(2/(2+h))**3,f(3))
        nu.append(v)
        # The old bonus is enough here; improved long bonuses need path labels.
        vc.append(z+max(F(0),P.E-(h/P.a)*z)*P.a/(2+P.a+h)-P.bon*(h-P.a))
    return min(nu),max(vc)

@lru_cache(None)
def new_parts(B,t,J,s,r,mode,laminar,weight,root2):
    A=F(0);zs={}
    for K in range(4,B,2):
        a,z=min(affine_candidates(t,K,J,s,r,mode,laminar),key=lambda p:p[0]+p[1]*weight*s)
        A+=a;zs[K]=z
    H,I,theta=P.leaf_data(B,J,s)
    nu,vc=specialcost(tuple(zs.items()),root2)
    return P.hi(F(1,2)-F(2,B)+theta+A+2*s*I),P.lo(nu),P.hi(vc)


def best_margin(row,mode,laminar):
    t,p,r,J,q=row;s=p+q
    fixed,n,j=P.fixed_data(t,r,J);rq=P.req(p,r)
    best=-P.INF
    for B in BORDER:
        hmin=P.DPF[B][n][j]+sum(P.HF[B][k] for k in fixed)
        for wt in ((F(1),) if not s else (F(1),F(4,5),F(1,2),F(0))):
            A,eta,V=new_parts(B,t,J,s,r,mode,laminar,wt,p==0 and r==2 and q==1)
            margin=hmin-A+eta*q-V*p-rq
            if margin>=0:return margin
            best=max(best,margin)
    return best


def baseline():
    checked,c,rows=P.coarse()
    print('coarse',checked,c,len(rows),flush=True)
    assert checked==23479535 and len(rows)==84563
    c,rows=P.coarse2(rows);print('nonunit',len(rows),flush=True)
    P.build_chain_tables();P.build_leaf_tables()
    for stage in (1,2):
        c,rows=P.refine(rows,stage);print('refine',stage,len(rows),flush=True)
    c,rows=P.coarse2(rows,True);print('class bonus',len(rows),flush=True)
    c,rows=P.refine(rows,3);print('hybrid',len(rows),flush=True)
    rem=[]
    for t,p,r,J,q in rows:
        if p==0 and r==2 and q==1:
            fixed,n,j=P.fixed_data(t,r,J);rq=P.req(p,r)
            vals=[]
            for B in P.FB:
                A,eta,V=P.parts(B,t,J,q,3)
                vals.append(P.DPF[B][n][j]-A+eta*q-rq)
            for B,DP,Dtab in zip(P.Ps,P.DG,P.Ds):
                vals.append(DP[n][j]+Dtab[t]+P.lo(P.nonunit(B['E'])-B['slope2'])*q-rq)
            if max(vals)+P.lo(F(686,14625))>=0:continue
        rem.append((t,p,r,J,q))
    assert len(rem)==1705,len(rem)
    return rem


def main():
    resumed=len(sys.argv)>2 and sys.argv[1]=='--residual'
    if resumed:
        prior=json.load(open(sys.argv[2]))
        if len(prior)<=55:
            from metric14_final89 import run
            P.build_chain_tables();P.build_leaf_tables()
            return run(prior,sys.modules[__name__])
        rows=[tuple(x[0]) for x in prior]
        assert len(rows)==len(set(rows))
        assert all(len(row)==5 and row[1]+row[4]<=2 and row[4]==0 for row in rows)
        P.build_chain_tables();P.build_leaf_tables()
        print('span thresholds',Span.verify_thresholds(),flush=True)
    elif len(sys.argv)>1:
        rows=[tuple(x) for x in json.load(open(sys.argv[1]))]
        P.build_chain_tables();P.build_leaf_tables()
    else:rows=baseline()
    print('baseline',len(rows),'t range',min(x[0] for x in rows),max(x[0] for x in rows),flush=True)
    print('by special/root',Counter((p,r,q) for t,p,r,J,q in rows),flush=True)
    print('by J',Counter(J for t,p,r,J,q in rows),flush=True)
    if 'SNIPER_REPLAY_OUT' in os.environ:
        with open(os.path.join(os.environ['SNIPER_REPLAY_OUT'],'baseline.json'),'w') as f:json.dump(rows,f)
    # First stage: no-fourcut exclusion only for unsplit blocks (A139 target).
    # For p>=1 still require the stronger compensated A82 local target.
    rem=[];counts=Counter();margins={}
    for idx,row in enumerate(rows):
        t,p,r,J,q=row;s=p+q
        if p==0 and not cut_feasible(t,J,s,4,r):counts['sixcut-unsplit']+=1;continue
        laminar=not crossing_possible(t,J,s)
        if resumed and p>0 and t<=P.S.T:
            spec=P.S.spectral(t,J,q,p,r)
            if spec is not None and P.lo(spec-p*P.E/16)>=P.req(p,r):
                counts['dense-spectral']+=1;continue
        for mode in ((3,4) if resumed else (0,1,2)):
            v=best_margin(row,mode,laminar)
            if v>=0:
                counts[('scalar','defect-budget','long-rich','span-caps','pair-shore-packing')[mode]]+=1
                margins[('scalar','defect-budget','long-rich','span-caps','pair-shore-packing')[mode]]=min(v,margins.get(('scalar','defect-budget','long-rich','span-caps','pair-shore-packing')[mode],P.INF))
                break
        else:rem.append((row,v,laminar))
        if idx%100==99:print('progress',idx+1,counts,'remaining',len(rem),flush=True)
    print('CLOSED',counts,'minimum scaled margins',margins,flush=True)
    print('RESIDUAL',len(rem),'laminar',sum(x[2] for x in rem),'by special/root',Counter((x[0][1],x[0][2],x[0][4]) for x in rem),flush=True)
    # Print compact machine-readable results in manageable lines for further research.
    for i in range(0,len(rem),50):print('RESIDUAL_BLOCK',i,json.dumps(rem[i:i+50],separators=(',',':')),flush=True)
    if 'SNIPER_REPLAY_OUT' in os.environ:
        with open(os.path.join(os.environ['SNIPER_REPLAY_OUT'],'residual.json'),'w') as f:json.dump(rem,f)
    return rem

if __name__=='__main__':main()
