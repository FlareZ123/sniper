"""Exact hypergeometric support certificates; SciPy is a proposal engine only."""
from itertools import product
from math import comb
from fractions import Fraction
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def vectors(caps,total):
    if not caps:
        return ((),) if total==0 else ()
    rest=sum(caps[1:]); out=[]
    for i in range(max(0,total-rest),min(caps[0],total)+1):
        out.extend((i,)+u for u in vectors(caps[1:],total-i))
    return tuple(out)


def ceildiv(a,b): return -((-a)//b)


def msum(v,m): return sum(x for i,x in enumerate(v) if m>>i&1)


def intervals(caps,N,masks,extra=None):
    out={m:(max(0,N-msum(caps,((1<<len(caps))-1)^m)), min(N,msum(caps,m))) for m in masks}
    for m,(L,H) in (extra or {}).items():
        a,b=out.get(m,(max(0,N-msum(caps,((1<<len(caps))-1)^m)),min(N,msum(caps,m))))
        out[m]=(max(a,L),min(b,H))
    return out


def sample_domain(caps,N,k,iv):
    return [v for v in vectors(caps,k) if all(max(0,L-N+k)<=msum(v,m)<=min(k,H) for m,(L,H) in iv.items())]


def weights(N,k,s): return tuple(C(s,j)*C(N-s,k-j) for j in range(k+1))


def gauss(A,b):
    n=len(b); A=[list(map(Fraction,a))+[Fraction(t)] for a,t in zip(A,b)]
    for i in range(n):
        j=next(j for j in range(i,n) if A[j][i]); A[i],A[j]=A[j],A[i]
        v=A[i][i]; A[i]=[x/v for x in A[i]]
        for j in range(n):
            if j!=i and A[j][i]:
                v=A[j][i]; A[j]=[x-v*y for x,y in zip(A[j],A[i])]
    return [a[-1] for a in A]


def interpolation(N,k,L,H,f):
    q=min(k,H-L); D=C(N,q)
    pts=[L+(i*(H-L)//q if q else 0) for i in range(q+1)]
    a=gauss([weights(N,q,s) for s in pts],[D*f[s] for s in pts])
    D2=C(k,q)
    return [round(sum(w*v for w,v in zip(weights(k,q,j),a))/D2) for j in range(k+1)]


def conditional(N,k,L,H,f,a):
    D=C(N,k); r={s:D*f[s]-sum(w*x for w,x in zip(weights(N,k,s),a)) for s in range(L,H+1)}
    return [a[j]+ceildiv(max((r[s] for s in range(L,H+1) if j<=s<=N-k+j),default=0),D) for j in range(k+1)]


def polish(N,k,L,H,f,a,passes=2):
    D=C(N,k); ws={s:weights(N,k,s) for s in range(L,H+1)}
    slack={s:sum(w*x for w,x in zip(ws[s],a))-D*f[s] for s in ws}
    assert min(slack.values())>=0
    a=list(a)
    for _ in range(passes):
        for j in range(k+1):
            d=min((slack[s]//ws[s][j] for s in ws if ws[s][j]),default=0)
            if d:
                a[j]-=d
                for s in ws: slack[s]-=d*ws[s][j]
    assert min(slack.values())>=0
    return a


def check(N,k,iv,tables,coeff,alpha):
    D=C(N,k)
    for m,f in tables.items():
        L,H=iv[m]
        for s in range(L,H+1):
            assert sum(w*a for w,a in zip(weights(N,k,s),coeff[m]))>=D*f[s]
    return max(sum(coeff[m][msum(v,m)] for m in tables) for v in alpha)


def certificate(caps,N,k,tables,extra=None,lp=True):
    """tables[m][s] is exact signed integer potential; extra supplies necessary subset ranges."""
    caps=tuple(caps); assert 0<=k<=N<=sum(caps)
    iv=intervals(caps,N,tables,extra)
    alpha=sample_domain(caps,N,k,iv)
    if not alpha: return None
    D=C(N,k); masks=list(tables); w=k+1
    baseline={m:conditional(N,k,*iv[m],tables[m],interpolation(N,k,*iv[m],tables[m])) for m in masks}
    base=check(N,k,iv,tables,baseline,alpha)
    opt={m:polish(N,k,*iv[m],tables[m],baseline[m]) for m in masks}
    polished=check(N,k,iv,tables,opt,alpha)
    assert polished<=base
    if not lp: return (base,polished,polished,opt,len(alpha))
    # LP proposes integer majorants. Every proposed solution is repaired and rechecked exactly.
    scale=max(1,max(abs(v) for f in tables.values() for v in f))
    ii=[];jj=[];vv=[];rhs=[]
    def row(entries,b):
        j=len(rhs)
        for i,v in entries:
            if v: ii.append(j);jj.append(i);vv.append(v)
        rhs.append(b)
    for i,m in enumerate(masks):
        L,H=iv[m]
        for s in range(L,H+1):
            row([(i*w+j,-v/D) for j,v in enumerate(weights(N,k,s))],-tables[m][s]/scale)
    n=len(masks)*w
    for v in alpha:
        row([(i*w+msum(v,m),1) for i,m in enumerate(masks)]+[(n,-1)],0)
    A=coo_matrix((vv,(ii,jj)),shape=(len(rhs),n+1)).tocsr()
    obj=np.zeros(n+1);obj[-1]=1
    sol=linprog(obj,A_ub=A,b_ub=np.asarray(rhs),bounds=(None,None),method='highs')
    if not sol.success or not np.all(np.isfinite(sol.x)):
        return (base,polished,polished,opt,len(alpha))
    cand={}
    for i,m in enumerate(masks):
        L,H=iv[m]; f=tables[m]; a=[round(float(t)*scale) for t in sol.x[i*w:(i+1)*w]]
        # uniform exact correction, even if LP output inaccurate
        delta=ceildiv(max(D*f[s]-sum(wj*aj for wj,aj in zip(weights(N,k,s),a)) for s in range(L,H+1)),D)
        a=[aj+delta for aj in a]
        cand[m]=polish(N,k,L,H,f,a)
    new=check(N,k,iv,tables,cand,alpha)
    if new>polished: new,cand=polished,opt
    return (base,polished,new,cand,len(alpha))

from collections import defaultdict
import time
F=Fraction
import random,json,time
# Six exact signatures from the existing 67-core classification.
SIGNATURES={24:(1,2,3,4,8,9,12,16,18,23,27),36:(1,2,3,4,8,12,15,16,18,19,24),37:(1,2,3,4,8,12,15,16,18,19,24,28),53:(1,2,4,6,7,8,9,16,18,27,28),54:(1,2,4,6,7,8,9,16,20,22,24,31),63:(1,2,4,8,11,12,14,15,16,17,24,26)}
@lru_cache(None)
def terms(core):
    S=SIGNATURES[core]; p=len(S)
    code=[sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(32)]
    a=[[0]*6 for _ in range(1<<p)]
    for mask in range(1<<p):
        c=sum((w&mask)==w for w in code); a[mask][c.bit_length()-1]=1
    for i in range(p):
        for m in range(1<<p):
            if m>>i&1:
                for j in range(6): a[m][j]-=a[m^(1<<i)][j]
    return tuple((m,k,c) for m in range(1<<p) for k in range(6) if (c:=sum((-1)**k*comb(j,k)*a[m][j] for j in range(k,6))))

def center(lo,hi,M):
    x=list(lo)
    for _ in range(M-sum(lo)):
        i=min((i for i in range(len(x)) if x[i]<hi[i]),key=lambda i:(x[i],i)); x[i]+=1
    return tuple(x)

def pivot(core,lo,hi,M,z):
    x=center(lo,hi,M); t=terms(core)
    R=DR=0.
    for m,k,c in t:
        e=msum(x,m)-k; v=c*float(z)**e; R+=v; DR+=e*v
    if not R>0: return F(M-5,2)
    return F(max(0,min((M-5)*256,round(256*(DR/R+5*float(z)/(1-float(z)))))),256)

def make_tables(core,lo,hi,M,z,a,t):
    n=M-sum(lo); cap=tuple(h-l for l,h in zip(lo,hi)); reverse=sum(cap)-n<n
    if reverse: n=sum(cap)-n
    free=[i for i,c in enumerate(cap) if c]; caps=tuple(cap[i] for i in free); full=(1<<len(free))-1
    W=2**40
    value=[]
    for e in range(M+1):
        G=5+((1-z)*(e-t)+5*z)**2+(1-z)**2*(e-M-1/(1-a)**2)
        q=W*z**e*G; value.append(q.numerator//q.denominator)
    tables=defaultdict(lambda:[0]*(n+1)); norm=0
    for m,k,c in terms(core):
        off=msum(hi if reverse else lo,m)-k
        sm=sum(1<<j for j,i in enumerate(free) if m>>i&1); sign=-1 if reverse else 1
        if sm>full^sm: sm^=full; off+=sign*n; sign=-sign
        norm+=abs(c)
        L=max(0,n-msum(caps,full^sm)); H=min(n,msum(caps,sm))
        for s in range(L,H+1):
            e=off+sign*s; assert 0<=e<=M
            tables[sm][s]+=c*value[e]
    return caps,n,dict(tables),norm

def run_point(core,lo,hi,M,z,a,t,k):
    caps,n,tab,err=make_tables(core,lo,hi,M,z,a,t)
    k=min(k,n)
    result=certificate(caps,n,k,tab)
    return tuple((v+err)/2**40 for v in result[:3]),result,err


import sys,hashlib
from collections import Counter

def count(caps,N):
    p=[1]+[0]*N
    for c in caps:
        p=[sum(p[j-i] for i in range(min(c,j)+1)) for j in range(N+1)]
    return p[N]

def check_family(core,lo,hi,M,depth=12):
    assert 46<=M<=55
    # Low z <=1/2: stochastic NB comparison, E[J(J+1)]<=40<d.
    # High z >=949/1024: prior uniform theorem, rank-independent n<=51.
    # Endpoints below use exact signed integer tangent bounds.
    stats=Counter(); digest=hashlib.sha256(); margin=None
    def recurse(a,b,dep):
        nonlocal margin
        t=pivot(core,lo,hi,M,(a+b)/2)
        stats['nodes']+=1
        for k in (3,4,5):
            good=True; data=[]
            for z in (a,b):
                caps,n,tab,err=make_tables(core,lo,hi,M,z,a,t)
                kk=min(k,n); r=certificate(caps,n,kk,tab)
                stats['endpoint_calls']+=1
                if r is None or r[2]+err>=0:
                    good=False; break
                data.append((z,kk,r,err))
            if good:
                stats['leaves']+=1;stats['degree'+str(k)]+=1
                for z,kk,r,err in data:
                    margin=max(margin if margin is not None else -10**30,r[2]+err)
                    stats['new_endpoint']+=int(r[0]+err>=0)
                    digest.update(repr((a,b,t,z,kk,r[2],err,sorted(r[3].items()))).encode())
                return True
        if dep>=depth:
            print('FAIL',core,a,b,'pivot',t,flush=True);return False
        mid=(a+b)/2
        return recurse(a,mid,dep+1) and recurse(mid,b,dep+1)
    start=time.monotonic(); good=recurse(F(1,2),F(949,1024),0)
    print('FULL',core,'M',M,'count',count(tuple(h-l for l,h in zip(lo,hi)),M-sum(lo)), 'ok',good,'stats',dict(stats),'worst accepted integer margin',margin,'digest',digest.hexdigest(),'sec',round(time.monotonic()-start,2),flush=True)
    return good
if __name__=='__main__':
    for arg in sys.argv[1:] or list(map(str,SIGNATURES)):
        core=int(arg);p=len(SIGNATURES[core]); M=55; L=8;prefix=[1,2]+[L]*(p-9)
        lo=tuple(prefix+[1]*7); hi=tuple(prefix+[L]*7)
        assert check_family(core,lo,hi,M)
