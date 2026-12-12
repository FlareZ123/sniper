"""Finite-profile refinement of the weighted-forest reserve, exact arithmetic."""
from metric16_balanced117 import *
from collections import Counter
from metric16_profiles117 import SCALE, INF, lo, hi, T, dp, small, upper_q

@lru_cache(None)
def pair_expect(t,J,s,K):
    # Expected number of 2-vertex shores. A selected tree edge determines
    # such a shore via its unique internal tree edge. For t=4 this counts
    # both shores, safely overestimating.
    if t<4:return F(0)
    minc=max(4,30-2*J-2*s,30-2*(16-4)-2*s)
    if minc>K:return F(0)
    def prob(unit):
        vals=[]
        for c0 in range(minc,K+1,2):
            ccut=max(0,c0-s)
            # Conditioning on one included internal edge lowers the cut
            # trace by at most 1-w_internal.
            mu=max(F(1),ccut*max(w0,cut(c0) if c0<16 else w0)-1+(w0 if unit else 0))
            if mu>=c0: vals.append(F(0))
            else: vals.append(((c0-mu)/(c0-1))**(c0-1))
        return max(vals,default=F(0))
    a0=prob(True); a1=prob(False)
    return (t-1)*a0+min(s,t-1)*max(F(0),a1-a0)

@lru_cache(None)
def chaincount(A,C,S):
    # C disjoint chains of degree-two nodes, each contiguous subchain
    # has mass in [0,S] or [17-S,infinity).  Each chain may be empty.
    if S==8:return A
    P=17-S
    if 2*S<P:
        return max(b+min(A-b*P,(C+b)*S) for b in range(A//P+1))
    # Exact maximum number of positive gaps, given total chain mass m,
    # with no two prefix positions separated by S+1,...,P-1.
    vals=prefix_chain_counts(A,S)
    arr=[0]+[-INF]*A
    for _ in range(C):
        arr=[max(arr[x-m]+vals[m] for m in range(x+1)) for x in range(A+1)]
    return max(arr)

@lru_cache(None)
def prefix_chain_counts(A,S):
    P=17-S; K=P-1; bad=sum(1<<(j-1) for j in range(S+1,P));mask=(1<<K)-1
    states={1:1}; vals=[0]
    for i in range(1,A+1):
        nxt={}; vv=-INF
        for m,v in states.items():
            x=(m<<1)&mask
            nxt[x]=max(nxt.get(x,-INF),v)
            if not (m&bad):
                nxt[x|1]=max(nxt.get(x|1,-INF),v+1)
                vv=max(vv,v)
        vals.append(vv);states=nxt
    return tuple(vals)

@lru_cache(None)
def qlarge(t,K,J,s):
    u=2*(J+s); S1=small(K+u);P1=17-S1
    if S1==8:return t-1
    S2=small(2*K+u);lg=0
    for L0 in range(2,t//P1+1):
        for U0 in range(min(L0-2,t-L0*P1)+1):
            mass=t-L0*P1-U0
            lg=max(lg,L0+U0+chaincount(mass,L0+U0-1,S2)-1)
    return lg

@lru_cache(None)
def better_Q(t,K,J,s):
    u=2*(J+s); S1=small(K+u)
    if S1==8:return t-1
    start=1 if K<16 else 2
    sm=0
    for m in range(start,min(S1,t//2)+1):
        zz=max(0,f(m)-K);z2=max(0,f(t-m)-K)
        if zz+z2>u:continue
        if m==1:sm+=min(t,2*J//(16-K))
        else:sm+=min(t//m,u//zz) if zz else t//m
    return min(t-1,sm+qlarge(t,K,J,s))

@lru_cache(None)
def refined_Q(t,K,J,s):
    u=2*(J+s); S1=small(K+u)
    if S1==8:return F(t-1)
    start=1 if K<16 else 2
    sm=F(0)
    for m in range(start,min(S1,t//2)+1):
        zz=max(0,f(m)-K);z2=max(0,f(t-m)-K)
        if zz+z2>u:continue
        if m==1:sm+=min(t,2*J//(16-K))
        else:
            x=min(t//m,u//zz) if zz else t//m
            if m==2:x=min(x,pair_expect(t,J,s,K))
            sm+=x
    return min(t-1,sm+qlarge(t,K,J,s))

@lru_cache(None)
def partition_min(t,N):
    # Lower bound on sum (m(17-m)-4)_+ over N positive masses summing to t.
    if N==1:return max(0,f(t)-4)
    return min(max(0,f(m)-4)+partition_min(t-m,N-1) for m in range(1,t-N+2))

@lru_cache(None)
def ref_cut(B,t,J,s):
    """Return intercept A and slope z for the upper expectation correction.
    E sum W_K q_K - d_K M^U_K <= A+z*sum_{nonunit e} x_e.
    """
    intercept=F(0); slope=F(0);u=2*(J+s)
    for K in range(4,B,2):
        d=e(K)-e(K+2) if K+2<B else e(K);ak=W(K)-d
        if not d:
            intercept+=W(K)*refined_Q(t,K,J,s)
            continue
        Q=better_Q(t,K,J,s)
        if not Q:continue
        A=max(ak*q0-2*d-d/2*max(0,partition_min(t,q0+1)-u) for q0 in range(1,Q+1))
        # q=0 contributes zero. Positive part is convex on [0,s].
        intercept+=max(F(0),A)
        if s:slope+=(max(F(0),A+d*s)-max(F(0),A))/s
    return intercept,slope

@lru_cache(None)
def leaf_data(B,J,s):
    beta=F(2,B);coef=max(F(0),F(1,8)-beta)
    L=lambda b:F(b+14,16*b-1)
    mu=lambda b,k:max(F(1),(b-k)*L(b))
    def leaf_f(b,m):return coef*((b-m)/(b-1))**(b-1)
    leaf=lambda b,k:leaf_f(b,mu(b,k))
    theta=min(leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
    theta=F(lo(theta),SCALE)
    rr=lambda b,k:max(F(0),1-(b-k)*L(b))
    # Use the orientation trace bonus and reserve remaining unit degree.
    H={b:3*h[b]-(C4(b)-(F(1,2)-beta))-leaf(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
    Q=lambda b,k:leaf(b,k)+theta*rr(b,k)-theta*k*(L(b)-w0)
    I=max(((Q(b,k)-Q(b,0))/k for b in bs if b>=max(4,16-2*J) for k in range(1,min(b,s)+1)),default=F(0))-theta*w0/2
    return H,I,theta

FB2=list(range(24,62,2))
HF={B:[lo(leaf_data(B,0,0)[0][b]) for b in bs] for B in FB2}
DPF={B:dp(HF[B],T) for B in FB2}
def refined(t,p,root,J,q):
    ss=p+q;fixed=[] if root in (None,2) else [(16-root)//2];n=t-len(fixed);jf=J-sum(fixed)
    best=-INF; bestB=None
    for B in FB2:
        hmin=DPF[B][n][jf]+sum(HF[B][j] for j in fixed)
        A,z=ref_cut(B,t,J,ss); H,I,theta=leaf_data(B,J,ss)
        assert 0<=z<=e(4)
        # z*sum x on original nonunits, z*x+e4*w <= e4 on virtuals.
        rr=hmin-hi(F(1,2)-F(2,B)+theta+A+2*ss*I)+lo(gamma-z)*q-hi(e(4))*p
        if rr>best:best=rr;bestB=B
    return F(best,SCALE),bestB
def refine_profiles(rows,verbose=False):
    residual=[];counts=Counter()
    for i,(t,p,r,J,q) in enumerate(rows):
        req=3*Rroot[r]-(3-A0) if p==0 else alpha-sigp*(p-1)
        rr,B=refined(t,p,r,J,q)
        if rr>=req:counts[B]+=1
        else:residual.append((t,p,r,J,q))
        if verbose and (i+1)%500==0:print('refined',i+1,'closed',sum(counts.values()),'residual',len(residual),flush=True)
    assert sum(counts.values())+len(residual)==len(rows)
    print('REFINEMENT',len(rows),sum(counts.values()),len(residual),dict(counts),flush=True)
    return counts,residual
