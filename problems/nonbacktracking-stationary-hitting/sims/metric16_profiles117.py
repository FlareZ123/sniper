"""First-stage finite abstract core profile certificate, d=16.
All comparisons use integers with directed rounding or exact Fraction.
Call sweep() to return the profiles requiring the second stage.
"""
from metric16_balanced117 import *
from collections import Counter
from itertools import combinations
SCALE=10**7;INF=10**30
lo=lambda v:(F(v)*SCALE).__floor__()
hi=lambda v:(F(v)*SCALE).__ceil__()
P30=coefficients(30,F(1,200));P26=coefficients(26)
req0=3*Rmax-(3-A0)
T=140; QMAX=23; PMAX=26
assert min(P30['G'].values())>0 and P30['eta']>0 and sigp>P30['V']
assert min(P30['G'].values())*(T+1)+P30['D'](T+1)-P30['zeta']-P30['theta']>req0
assert min(P30['G'].values())*(T+1)+P30['D'](T+1)-P30['zeta']-P30['theta']-P30['V']>alpha
assert min(P26['G'].values())>0 and P26['eta']>0 and sigp>P26['V']
assert 2*min(P26['G'].values())+P26['D'](2)-P26['zeta']-P26['theta']+P26['eta']*(QMAX+1)>req0
assert 2*min(P26['G'].values())+P26['D'](2)-P26['zeta']-P26['theta']+P26['eta']*(QMAX+1)-P26['V']>alpha
assert 2*min(P26['G'].values())+P26['D'](2)-P26['zeta']-P26['theta']+(sigp-P26['V'])*(PMAX+1)>alpha+sigp
print('all-order tails PASS',T,QMAX,PMAX,flush=True)
def dp(costs,maxn):
    out=[[0]]
    for n in range(1,maxn+1):
        prev=out[-1]; nxt=[INF]*(6*n+1)
        for j,cj in enumerate(costs):
            for i,z in enumerate(prev):
                v=z+cj
                if v<nxt[i+j]:nxt[i+j]=v
        out.append(nxt)
    return out

def leafdp(costs,leaves,maxn):
    out=[[[0],[INF],[INF]]]
    for n in range(1,maxn+1):
        prev=out[-1]; nxt=[[INF]*(6*n+1) for _ in range(3)]
        for j,cj in enumerate(costs):
            for k in range(3):
                for i,z in enumerate(prev[k]):
                    if z<INF and z+cj<nxt[k][i+j]:nxt[k][i+j]=z+cj
                if k:
                    for i,z in enumerate(prev[k-1]):
                        v=z+cj+leaves[j]
                        if z<INF and v<nxt[k][i+j]:nxt[k][i+j]=v
        out.append(nxt)
    return out
variants=[(30,F(1,200)),(28,F(0)),(26,F(0)),(24,F(0)),(22,F(0)),(20,F(0)),(18,F(0)),(16,F(0)),(14,F(0)),(30,F(9,500)),(28,F(1,50))]
PP=[coefficients(B,g) for B,g in variants]
GG=[[lo(P['G'][b]) for b in bs] for P in PP]
DG=[dp(G,T) for G in GG]
etaL=[lo(P['eta']) for P in PP];VU=[hi(P['V']) for P in PP]
assert min(etaL)>=0
Dt=[[lo(P['D'](t)-P['zeta']-P['theta']) for t in range(T+1)] for P in PP]
SS=[lo(s_b[b]) for b in bs];LC=[lo(F(1,2)-F(2,b)) for b in bs]
DS=leafdp(SS,LC,T)
incDP={t:dp([max(0,b-t+1) for b in bs],t) for t in range(2,17)}
@lru_cache(None)
def small(Z):return max([0]+[j for j in range(1,9) if f(j)<=Z])
@lru_cache(None)
def upper_q(t,K,J,s):
    u=2*(J+s); S1=small(K+u);P1=17-S1
    if S1==8:return t-1
    start=1 if K<16 else 2
    sm=0
    for m in range(start,min(S1,t//2)+1):
        zz=max(0,f(m)-K);z2=max(0,f(t-m)-K)
        if zz+z2>u:continue
        if m==1:sm+=min(t,2*J//(16-K))
        else:sm+=min(t//m,u//zz) if zz else t//m
    S2=small(2*K+u);P2=17-S2;lg=0
    for L in range(2,t//P1+1):
        for U in range(min(L-2,t-L*P1)+1):
            mass=t-L*P1-U
            if S2<8 and mass<P2:mass=min(mass,(L+U-1)*S2)
            lg=max(lg,L+U+mass-1)
    return min(t-1,sm+lg)
@lru_cache(None)
def finite_cut(B,t,J,s):
    P=coefficients(B);cost=F(0)
    for K,d in P['ds'].items():
        Q=upper_q(t,K,J,s)
        if Q:cost+=max(F(0),P['aa'][K]*Q-2*d+d*s)
    return cost
@lru_cache(None)
def incidence_leaf(B,J,s):
    if not s:return F(0)
    P=coefficients(B);l=P['leaf']
    return max((l(b,k)-l(b,0))/k for b in bs if b>=max(4,16-2*J) for k in range(1,min(b,s)+1))
FBS=[14,16,20,24,26,30]
FHC=[];FDH=[]
for B in FBS:
    P=coefficients(B);H=[lo(3*h[b]-(C4(b)-P['zeta'])-P['leaf'](b,0)) for b in bs]
    FHC.append(H);FDH.append(dp(H,T))
HC=[lo(h[b]) for b in bs]; DH=dp(HC,T)
def fill_sq(m,cap):
    q,r=divmod(m,cap);return q*cap*cap+r*r
@lru_cache(None)
def spectral(t,J,q,p,root):
    s=q+p;u=2*(J+s);ell=34-t-u
    if ell<=0:return None
    mu=F(16*t,t-1);fixed=[] if root in (None,2) else [(16-root)//2]
    n=t-len(fixed);j0=J-sum(fixed)
    hs=F(DH[n][j0]+sum(HC[j] for j in fixed),SCALE)
    d2=sum((2*j)**2 for j in fixed)+fill_sq(2*j0,12)
    var=F(16*t)*(1-F(16,t-1))-2*J+2*(mu-16)*u+d2+4*J*s+F(5,2)*s*s
    if var<0:return None
    U=F(t-1)/mu**2+2*u/mu**3+var*(2*ell+mu)/(mu**3*ell**2)
    cap=min(16,min(12,2*J)+s); lower=max(0,17-t)
    if cap<lower or u<t*lower:return None
    uu=u-t*lower;cc=cap-lower
    if cc:
        a1,r=divmod(uu,cc)
        if a1+bool(r)>t:return None
        HH=F(a1,17-cap)+F(t-a1-bool(r),17-lower)+(F(1,17-lower-r) if r else 0)
    else:
        if uu:return None
        HH=F(t,17-lower)
    vmin=2+a;Wv=min(F(1),F(2,ell)/vmin)
    z=w0-F(2,ell)*(F(3,2)/vmin-F(1,2))
    virt=min(z,(1-Wv)*z)-e(4)*Wv
    return 3*hs-(3-A0)-3*(HH+U)+F(q,2)+p*virt
def sweep(verbose=False):
    counts=Counter();residual=[];checked=0
    for t in range(2,T+1):
        for p in range(PMAX+1):
            for root in (tuple(range(2,16,2)) if p==0 else (None,)):
                fixed=[] if root in (None,2) else [(16-root)//2];n=t-len(fixed);jfix=sum(fixed)
                req=3*Rroot[root]-(3-A0) if p==0 else alpha-sigp*(p-1); reqi=hi(req)
                addG=[sum(G[j] for j in fixed) for G in GG]
                addH=[sum(H[j] for j in fixed) for H in FHC]
                kL=min(2,t-1);fixedleaves=[]
                for k in range(min(kL,len(fixed))+1):
                    for js in combinations(fixed,k):fixedleaves.append((kL-k,sum(SS[j] for j in fixed)+sum(LC[j] for j in js)))
                for jf in range(6*n+1):
                    J=jfix+jf;E=8*t-J
                    if p>E:continue
                    qmin=max(0,E-p-t*(t-1)//2)
                    if t<=16:qmin=max(qmin,(incDP[t][n][jf]+sum(max(0,bs[j]-t+1) for j in fixed)+1)//2-p)
                    if p==0 and root==2:qmin=max(qmin,1)
                    qmax=min(QMAX,E-p)
                    if qmin>qmax:continue
                    checked+=qmax-qmin+1
                    Rs=[DP[n][jf]+ad+D[t]-V*p for DP,ad,D,V in zip(DG,addG,Dt,VU)]
                    Rleaf=min(DS[n][k][jf]+z for k,z in fixedleaves)-hi(e(4))*p
                    def coarse(q):return max([Rleaf+lo(gamma)*q]+[z+eta*q for z,eta in zip(Rs,etaL)])
                    if coarse(qmin)>=reqi:
                        counts['coarse']+=qmax-qmin+1;continue
                    for q in range(qmin,qmax+1):
                        if coarse(q)>=reqi:counts['coarse']+=1;continue
                        ss=p+q
                        R3=-INF
                        for i,B in enumerate(FBS):
                            P=coefficients(B);hmin=FDH[i][n][jf]+addH[i]
                            rr=hmin-hi(P['zeta'])-hi(finite_cut(B,t,J,ss))+lo(gamma)*q-hi(2*incidence_leaf(B,J,ss))*ss-hi(e(4))*p
                            R3=max(R3,rr)
                        if R3>=reqi:counts['finite cuts']+=1;continue
                        if t==17 and not ss and root not in (None,2) and J<16-root:
                            counts['impossible complement']+=1;continue
                        if t==18 and not ss and root not in (None,2) and J==(16-root)//2:
                            counts['minimal cap']+=1;continue
                        if (t,J,q,p)==(17,0,0,1):counts['canonical bead']+=1;continue
                        spec=spectral(t,J,q,p,root)
                        if spec is not None and spec>=req:counts['spectral']+=1;continue
                        counts['residual']+=1
                        residual.append((t,p,root,J,q))
        if verbose and (t%10==0 or t<10): print('t',t,'checked',checked,'counts',dict(counts),'residual tail',residual[-3:],flush=True)
    assert sum(counts.values())==checked
    print('FINAL',checked,dict(counts),'residual',len(residual),flush=True)
    return checked,counts,residual

if __name__=='__main__':
    sweep(True)
