"""Final histogram and marked-shore refinement of the 55 residual profiles.
Exact rational certificates; no floating-point comparisons or graph sampling.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product,combinations_with_replacement
from collections import Counter
import json,os,sys
import metric14_unrestricted82 as P
from metric14_pair89 import pair_upper,small_table,marked_large
import metric14_span89 as Span

def dense16():
    # The complement of the unit graph has degree sequence (2,2,1^14).
    # If terminal pair is missing, P4; otherwise two disjoint P3's.
    margins=[]
    for missing in [{(0,1),(0,2),(1,3)}|{(i,i+1) for i in range(4,16,2)},
                    {(0,2),(0,3),(1,4),(1,5)}|{(i,i+1) for i in range(6,16,2)}]:
        n=16;edges=[(i,j) for i in range(n) for j in range(i+1,n) if (i,j) not in missing]
        A=[[F(0) for j in range(n)] for i in range(n)]
        for i,j in edges:A[i][i]+=1;A[j][j]+=1;A[i][j]-=1;A[j][i]-=1
        mat=[[A[i][j]+F(1,n) for j in range(n)]+[F(i==j) for j in range(n)] for i in range(n)]
        for i in range(n):
            k=next(k for k in range(i,n) if mat[k][i])
            mat[i],mat[k]=mat[k],mat[i]
            v=mat[i][i];mat[i]=[x/v for x in mat[i]]
            for j in range(n):
                if i!=j:
                    v=mat[j][i];mat[j]=[x-v*y for x,y in zip(mat[j],mat[i])]
        Q=[[mat[i][j+n]-F(1,n) for j in range(n)] for i in range(n)]
        v=[Q[i][0]-Q[i][1] for i in range(n)]
        R=v[0]-v[1];wm=R/(R+2+P.a)
        def margin(w):
            M=[[Q[i][j]-w*v[i]*v[j]/R for j in range(n)] for i in range(n)]
            diag=[M[i][i] for i in range(n)]
            assert diag[0]==diag[1]
            sq=w*w+sum((diag[i]+diag[j]-2*M[i][j])**2 for i,j in edges)
            grad=sum((diag[i]-diag[j])**2 for i,j in edges)+4*sum(diag)/n
            return 3*n*P.h[14]-(3-P.A0)-F(3,2)*(sq+grad)+(1-w)*(P.w0+(R*(1-w)-3*w)/2)-P.E*P.a*w/R-P.alpha
        c=margin(F(0));u=margin(F(1))-c;v2=margin(F(1,2))-c
        a=2*u-4*v2;b=u-a
        assert a<0 and b<0
        m=margin(wm);assert m>0
        margins.append(m)
        print('DENSE16',R,wm,a,b,c,m,flush=True)
    return min(margins)

def histograms(t,J):
    for n5 in range(J//5+1):
      for n4 in range((J-5*n5)//4+1):
       for n3 in range((J-5*n5-4*n4)//3+1):
        for n2 in range((J-5*n5-4*n4-3*n3)//2+1):
         n1=J-5*n5-4*n4-3*n3-2*n2;n0=t-n1-n2-n3-n4-n5
         if n0>=0:yield (n0,n1,n2,n3,n4,n5)

def endpoints(hist,p):
    if not p:yield ();return
    for i,j in combinations_with_replacement(range(6),2):
        if hist[i] and hist[j]>(i==j):yield (i,j)

def types(hist,ends):
    for j,n in enumerate(hist):
        k=ends.count(j)
        if n>k:yield (14-2*j,0,n-k)
        if k:yield (14-2*j,1,k)

@lru_cache(None)
def leaf(B,hist,ends):
    zeta=F(1,2)-F(2,B);coef=F(1,7)-F(2,B)
    L=lambda b:F(b+12,14*b-1)
    mu=lambda b,k:max(F(1),(b-k)*L(b))
    def lf(b,x):return coef*((b-x)/(b-1))**(b-1)
    def cap(b,k):return F(1) if k else 1-L(b)
    ty=tuple(types(hist,ends))
    theta=min((lf(b,mu(b,k))-lf(b,mu(b,k)+cap(b,k)))/cap(b,k) for b,k,n in ty)
    assert theta>=0
    return sum(n*(3*P.h[b]-P.C4(b)+zeta-lf(b,mu(b,k))+
                  theta*(1-P.w0*(b-k)/2-(b-k)*(L(b)-P.w0)-max(F(0),1-(b-k)*L(b)))) for b,k,n in ty)-zeta-theta

@lru_cache(None)
def bal(K,hist,ends,variant):
    c=P.coef(26,variant)
    A=max(F(0),c['rho'][K]*sum(hist)-c['C'][K])+sum(n*c['chi'][K](b,k) for b,k,n in types(hist,ends))
    if K>=14:A=P.W(K)*(A/P.W(K)).__floor__()
    return A,c['zs'].get(K,F(0))

@lru_cache(None)
def hbase(ends):
    b,c=(14-2*j for j in ends)
    return F(b+c-4,(b-1)*(c-1)-1)

def vc(h,z):
    a=P.a;U=F(2893,67200);E=P.E
    levels=[a]+list(P.rlevels.values())
    hh=max(x for x in levels if x<=h)
    bonus=P.bon*(hh-a)
    if h>=F(1,2):
        H=F(1,2);T=2+H+a
        W=2/T**2-(F(11,15)+H*a)/T
        bonus=max(bonus,U+F(61064290715671,2648686547794560)-W+E*a/T-max(F(0),F(34829441,341941080)/T-F(43317091,2013968320)))
    return z+max(F(0),E-h/a*z)*a/(2+a+h)-bonus

def special(ends,zs):
    if not ends:return F(0)
    h=hbase(ends)
    return max([vc(h,F(0))]+[vc(max(h,H),sum(z for K,z in zs if K>=k)) for k,H in P.rlevels.items()])

@lru_cache(None)
def small_count(hist,s,K,m):
    t=sum(hist)
    if 2*m>t:return 0
    if m==1:return sum(n for j,n in enumerate(hist) if 14-2*j<=K)
    need=max(0,(P.f(m)-K)//2)
    if not need:return t//m
    d=sorted([j for j,n in enumerate(hist) for _ in range(n)],reverse=True)
    if sum(d[:m])+s<need:return 0
    # Equal-sized smaller shores form a disjoint family. Every group pays need.
    cap=0
    for g in range(1,t//m+1):
        if sum(d[:g*m])+s>=g*need:cap=g
        else:break
    return cap

@lru_cache(None)
def hist_q(K,hist,s):
    t=sum(hist);J=sum(j*n for j,n in enumerate(hist));u=2*(J+s);ss=P.small(K+u)
    ans=F(P.qbound(t,K,J,s,True,K>=14,True))
    # Separate all smaller shores of size at most mcut. Remaining quotient
    # leaves must have at least low original vertices, even with arbitrary defects.
    start=0 if K<14 else 2
    for mcut in range(start,min(7,t//2)+1):
        low=mcut+1
        if ss<low:low=max(low,15-ss)
        if 2*low>t:large=0
        else:large=marked_large(t,K,u,low)
        if K<14:
            small=sum(small_count(hist,s,K,m) for m in range(1,mcut+1))
        else:
            small=pair_upper(t,J,s,K)+sum(small_count(hist,s,K,m) for m in range(3,mcut+1))
        ans=min(ans,large+small)
    return ans

def pareto(opts):
    out=[]
    for a,z in sorted(set(opts)):
        if not out or z<out[-1][1]:out.append((a,z))
    return out

def margin(row,hist,ends,laminar,L,mode):
    t,p,r,J,q=row
    cand={}
    for K in range(4,max(L.BORDER),2):
        opts=list(L.affine_candidates(t,K,J,p,r,4,laminar))
        if mode>=1 and K<=24:
            opts.append(bal(K,hist,ends,0))
            if K==16:opts.append(bal(K,hist,ends,1))
        if mode>=2:
            Q=hist_q(K,hist,p)
            if K>=14:opts.append((P.W(K)*Q,F(0)))
            else:
                vals=[L.intercept_k(t,K,J,p,k,int(Q),3,laminar) for k in range(p+1)]
                if p:opts.extend(((max(vals),F(0)),(vals[0],max(F(0),vals[1]-vals[0]))))
                else:opts.append((vals[0],F(0)))
        cand[K]=pareto(opts)
    ks=list(range(4,14,2))
    if p:
        # Exact minimization over the finite nondominated list. Low thresholds
        # are common to every tested B (B>=18); all high slopes are zero.
        best=None
        for cs in product(*(cand[K] for K in ks)):
            val=sum(a for a,z in cs)+special(ends,tuple((K,z) for K,(a,z) in zip(ks,cs)))
            if best is None or val<best:best=val
    else:best=sum(min(a for a,z in cand[K]) for K in ks)
    totals={};v=best
    for K in range(14,max(L.BORDER),2):
        v+=min(a for a,z in cand[K]);totals[K+2]=v
    target=F(P.req(p,r),P.SCALE)
    return max(leaf(B,hist,ends)-totals[B]-target for B in L.BORDER)

def run(prior,L):
    rem=[];counts=Counter();hist_count=0;worst=None
    for row,old,laminar in prior:
        row=tuple(row);t,p,r,J,q=row
        assert q==0 and p in (0,1)
        if row==(16,1,None,0,0):
            m=dense16();counts['dense16']+=1;worst=m if worst is None else min(worst,m);continue
        fails=[];mn=None;mc=Counter()
        for hist in histograms(t,J):
            if r is not None and hist[(14-r)//2]==0:continue
            for ends in endpoints(hist,p):
                hist_count+=1
                for mode in range(3):
                    m=margin(row,hist,ends,laminar,L,mode)
                    if m>=0:mc[mode]+=1;mn=m if mn is None else min(mn,m);break
                else:fails.append((P.lo(m),hist,ends))
        if fails:
            fails.sort();v,h,e=fails[0];rem.append((row,v,laminar))
            print('FAIL',row,'count',len(fails),'worst',v,h,e,'passed',dict(mc),flush=True)
            print('HISTFAIL',json.dumps([row,fails],separators=(',',':')),flush=True)
        else:
            counts['histogram']+=1
            if mn is not None:worst=mn if worst is None else min(worst,mn)
            print('PASS',row,'combinations',sum(mc.values()),dict(mc),'margin',P.lo(mn) if mn is not None else None,flush=True)
    print('FINAL CLOSED',counts,'histograms',hist_count,'minimum scaled margin',P.lo(worst) if worst is not None else None,flush=True)
    print('RESIDUAL',len(rem),flush=True)
    for i in range(0,len(rem),50):print('RESIDUAL_BLOCK',i,json.dumps(rem[i:i+50],separators=(',',':')),flush=True)
    if 'SNIPER_REPLAY_OUT' in os.environ:
        with open(os.path.join(os.environ['SNIPER_REPLAY_OUT'],'residual.json'),'w') as f:json.dump(rem,f)
    return rem
