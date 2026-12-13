"""Experimental exact d=14 profile extension to arbitrary four-edge-cut metric cores.
Adapted from Agent 139's six-cut checker. The K=4 layer is enabled, degree-four
entrances are included, and all residual profiles are reported rather than silently
reusing the six-cut expected census. This is a research diagnostic, not yet a theorem.
Run using Python 3 standard library with assertions enabled.
"""
from fractions import Fraction as F
from functools import lru_cache
D=14; m=D//2; bs=tuple(range(D,3,-2)); w0=F(2,D+1);A0=F(3,2)-w0
lam=F(D-1,D-2)
def A(k):
 a=D+1-k
 return F(a*(a-1),D*k*(D+1))/(1+D*lam)+F(a,a+1)/(1+(k-1)*lam)+F(k*(k-2),D*(a+1)*(D+2))/(1+(D+1)*lam)
c=(F(2,3)-F(1,D)+A(D-2))/(D+2)
M0=[F(0)]+[max(A(2*r)-(D+1)*c,r*(A(2)-(D+1)*c)) for r in range(1,m)]
M=[F(0),F(-130,1000),F(-210,1000),F(-277,1000),F(-347,1000),F(-424,1000),M0[6]]
h={b:F(1,D)+c-M[m-b//2] for b in range(2,D+1,2)}
assert all(x>=y for x,y in zip(M,M0)) and h[2]==F(2,3) and M[1]<=c
assert all(M[i]+M[j]<=M[i+j] for i in range(m) for j in range(m-i))
assert M[1]>=-2*(1+F(1,D-2))/(3+F(2,D-2))/3
Rroot={b:h[b]-M[b//2] for b in range(2,D,2)};Rmax=max(Rroot.values())
a=F(2,D);alpha=(1-a)/2;sigma=A0/(1+a)-alpha-F(1,2)/(1+a)**2-a*a/(2*(1+a));gamma=F(1,2)-w0
base=3-A0+alpha+sigma

def C4(b):return (A0-F(3,2))*F(b,2)+3-A0
s_b={b:3*h[b]-C4(b) for b in bs}
def cut(K):return F(D*(D-2),2*(D-1)*(K//2)*(D-K//2)-D)
def e(K):return cut(K)-w0 if K<D else F(0)
def W(K):return F(2,K)-F(2,K+2)
def f(m):return m*(D+1-m)

def bead_R(w):
 n=D+1;k=(2-n*w)/(2*n*(n-2))
 sw2=F((n-2)*(n-3),2)*w0*w0+2*(n-2)*(w0+k)**2+w*w
 grad=2*(n-2)*k*k+F(4,n)*(F(n-1,n)+2*k)
 Ruv=F(2,n-2)*(1-w)
 return 3*n*h[D]-(3-A0)-F(3,2)*(sw2+grad)+(1-w)*(w0+Ruv/2-F(3,2)*w)
R0=F(2,D-1);bead0=bead_R(F(0));beadcredit=bead0-alpha
b2=2*(bead_R(F(1))+bead0-2*bead_R(F(1,2)));b1=bead_R(F(1))-bead0-b2
kappa=R0*(-b1-b2*R0/(2*(1+a)))
delta=F(1,D-2);Dterm=delta*F(D,D-1);Tmin=2*(1+a)
Kterm=3*F(D,D-1)*Dterm/2*(1-F(2,D))**2
termcredit=Kterm*Tmin/(Tmin+Dterm)
bulkcredit=3*(D-1)*F(D-2,2*D)*(1/F((D+1)**2)-1/((D+1)*(1+D*lam)))
knew=kappa-termcredit;bcnew=beadcredit+bulkcredit
charge=max(F(0),knew/Tmin-bcnew)
sigp=sigma-charge

def autochoices(K,S):
 # choose maximal feasible charge among candidate m0 (optimize zero-deficit density).
 cs={};st=[]
 for ell in range(3,D+1):
  cand=[]
  for m0 in range(2,D+1):
   gg=f(m0)-ell*K;m1=D+1-m0;cc=F(ell*S-m0+2,2)
   if gg>0 and m0+S-1<=m1 and cc>0:
    cand.append((cc,gg,m1,m0))
  if cand:
   cc,gg,m1,m0=max(cand);cs[ell]=cc;st.append((gg,cc,m1))
 return cs,st
@lru_cache(None)
def coefficients(B,g=F(0),special=True,Kmin=4):
 assert B in range(12,2*D,2) and g==0 and Kmin==4
 beta=F(2,B);zeta=F(1,2)-beta
 rho={};C={};chi={};ds={};aa={};stars={}
 for K in range(Kmin,B,2):
  d=e(K)-e(K+2) if K+2<B else e(K);ak=W(K)-(Kmin//2-1)*d
  ds[K]=d;aa[K]=ak
  if K<=D-4:
   if K==4:
    assert W(4)<=3*d
    ak-=g;de=d-3*g;C[K]=ak+2*(d+g)
   else:de=d;C[K]=ak+Kmin//2*d
   assert 0<=ak<=F(D-Kmin,2)*de,(K,ak,de)
   rho[K]=ak/(D+1)
   ca=(ak-rho[K])/(D-Kmin)
   ck=max((ak-rho[K]*t)/(f(t)-Kmin) for t in range(2,D+1))
   assert ca>=ck>=0
   chi[K]=lambda b,k,ca=ca,ck=ck:ca*(D-b)+ck*k
  elif K==D-2:
   v=ak-F(D-Kmin,2)*d;r=(ak+3*v)/(D+4)
   assert v>=r and D*r>=F(D-Kmin,2)*d and max(v-D*r,ak-(D+1)*r)+v-r<=0,(K,v,r)
   al=max(F(D+1-t,f(t)-K) for t in range(2,D+1));be=max(F(D-t,f(t)-2*K) for t in range(2,D))
   rho[K]=r;C[K]=ak+Kmin//2*d+5*(v-r)
   chi[K]=lambda b,k,r=r,v=v,d=d,al=al,be=be:max(r*min(al*(D-b+k),D-1),r*min(be*(D-b+k),D-2),(v-r)*min(D-b+k,2),D*r if b<=D-2 else 0)+d/2*min(D-b+k,D-Kmin)
  else:
   S=max(t for t in range(1,m+1) if f(t)<=2*K);P=D+1-S
   cs,st=autochoices(K,S) if special else ({},[])
   v=max(F(S+1-cs.get(ell,0),ell-2) for ell in range(3,D+2));r=(S+1+v)/(D+S+v)
   assert all((1-r)*cc/m1<=r for gg,cc,m1 in st) and (1-r)*(S+1)<=r*(P-1),(K,r,S,P,st)
   al=max(F(D-t,f(t)-K) for t in range(2,D));be=max(F(P-t,f(t)-2*K) for t in range(S+1,P));ga=max(F(t,f(t)-2*K) for t in range(S+1,2*S+1))
   rho[K]=W(K)*r;C[K]=W(K)*(1+(1-r)*(S+2*v));stars[K]=(S,cs,r)
   def ch(b,k,K=K,r=r,S=S,P=P,al=al,be=be,ga=ga,st=st):
    j=D-b+k
    return W(K)*(max(min(r*al*j,r*(D-2)),min(r*be*j,r*(P-S-1)),min((1-r)*ga*j,(1-r)*2*S))+(1-r)*max([F(0)]+[2*cc/gg*min(j,gg) for gg,cc,m1 in st]))
   chi[K]=ch
 assert all(rho[K]>0 and C[K]>0 for K in rho)
 R=sum(rho.values());X=lambda b,k:sum(ch(b,k) for ch in chi.values());Dfun=lambda t:sum(min(rho[K]*t,C[K]) for K in rho)
 L=lambda b:F(b+D-2,D*b-1);mu=lambda b,k:max(F(1),(b-k)*L(b));leafcoeff=max(F(0),F(2,D)-beta)
 def leaf_f(b,m):return leafcoeff*((b-m)/(b-1))**(b-1)
 leaf=lambda b,k:leaf_f(b,mu(b,k));theta=min(leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
 theta=F((theta*10**6).__floor__(),10**6)
 assert theta>=0 and all(mu(b,0)+1<=b and theta<=leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
 rr=lambda b,k:max(F(0),1-(b-k)*L(b));Q=lambda b,k:leaf(b,k)+X(b,k)+theta*rr(b,k)-theta*k*(L(b)-w0)
 G={b:3*h[b]-(C4(b)-zeta)-leaf(b,0)-R-X(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
 slope=max((Q(b,k)-Q(b,0))/k for b in bs for k in range(1,b+1))-theta*w0/2
 V=e(Kmin)+g+2*slope;eta=gamma-e(Kmin)-g-2*slope
 H={b:3*h[b]-(C4(b)-zeta)-leaf(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
 return dict(B=B,g=g,beta=beta,zeta=zeta,rho=rho,C=C,chi=chi,ds=ds,aa=aa,D=Dfun,R=R,X=X,theta=theta,leaf=leaf,Q=Q,G=G,V=V,eta=eta,H=H,slope=slope,stars=stars)

"""Finite abstract core profiles for d14, cuts >=4.
Exact rational / downward-rounded integer DP. Adapted from A117 metric16_profiles117.py.
"""

from collections import Counter
from itertools import combinations
SCALE=10**7;INF=10**30
lo=lambda v:(F(v)*SCALE).__floor__()
hi=lambda v:(F(v)*SCALE).__ceil__()
KMIN=4
req0=3*Rmax-(3-A0)
def reserve(B):
 return coefficients(B,Kmin=KMIN)
P26=reserve(26);P22=reserve(26)
print('G26,eta26,V26',float(min(P26['G'].values())),float(P26['eta']),float(P26['V']))
 # Same B=26 certificate for all tails.
assert min(P22['G'].values())>0 and P22['eta']>0 and sigp>P22['V']
T=next(t-1 for t in range(2,1000) if min(P26['G'].values())*t+P26['D'](t)-P26['zeta']-P26['theta']>req0 and min(P22['G'].values())*t+P22['D'](t)-P22['zeta']-P22['theta']-P22['V']>alpha)
QMAX=next(q-1 for q in range(1,100) if 2*min(P22['G'].values())+P22['D'](2)-P22['zeta']-P22['theta']+P22['eta']*q>req0 and 2*min(P22['G'].values())+P22['D'](2)-P22['zeta']-P22['theta']+P22['eta']*q-P22['V']>alpha)
PMAX=next(p-1 for p in range(1,100) if 2*min(P22['G'].values())+P22['D'](2)-P22['zeta']-P22['theta']+(sigp-P22['V'])*p>alpha+sigp)
print('all-order tails PASS',T,QMAX,PMAX,flush=True)
def dp(costs,maxn):
    out=[[0]]
    for n in range(1,maxn+1):
        prev=out[-1]; nxt=[INF]*((len(bs)-1)*n+1)
        for j,cj in enumerate(costs):
            for i,z in enumerate(prev):
                v=z+cj
                if v<nxt[i+j]:nxt[i+j]=v
        out.append(nxt)
    return out

def leafdp(costs,leaves,maxn):
    out=[[[0],[INF],[INF]]]
    for n in range(1,maxn+1):
        prev=out[-1]; nxt=[[INF]*((len(bs)-1)*n+1) for _ in range(3)]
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
PP=[reserve(B) for B in range(12,2*D,2)]
GG=[[lo(P['G'][b]) for b in bs] for P in PP]
DG=[dp(G,T) for G in GG]
etaL=[lo(P['eta']) for P in PP];VU=[hi(P['V']) for P in PP]
assert min(etaL)>=0
Dt=[[lo(P['D'](t)-P['zeta']-P['theta']) for t in range(T+1)] for P in PP]
SS=[lo(s_b[b]) for b in bs];LC=[lo(F(1,2)-F(2,b)) for b in bs]
DS=leafdp(SS,LC,T)
incDP={t:dp([max(0,b-t+1) for b in bs],t) for t in range(2,D+1)}
@lru_cache(None)
def small(Z):return max([0]+[j for j in range(1,m+1) if f(j)<=Z])
@lru_cache(None)
def upper_q(t,K,J,s):
    u=2*(J+s); S1=small(K+u);P1=D+1-S1
    if S1==m:return t-1
    start=1 if K<D else 2
    sm=0
    for a0 in range(start,min(S1,t//2)+1):
        zz=max(0,f(a0)-K);z2=max(0,f(t-a0)-K)
        if zz+z2>u:continue
        if a0==1:sm+=min(t,2*J//(D-K))
        else:sm+=min(t//a0,u//zz) if zz else t//a0
    S2=small(2*K+u);P2=D+1-S2;lg=0
    for L in range(2,t//P1+1):
        for U in range(min(L-2,t-L*P1)+1):
            mass=t-L*P1-U
            if S2<m and mass<P2:mass=min(mass,(L+U-1)*S2)
            lg=max(lg,L+U+mass-1)
    return min(t-1,sm+lg)
@lru_cache(None)
def finite_cut(B,t,J,s):
    P=reserve(B);cost=F(0)
    for K,d in P['ds'].items():
        Q=upper_q(t,K,J,s)
        if Q:cost+=max(F(0),P['aa'][K]*Q-3*d+d*s)
    return cost
@lru_cache(None)
def incidence_leaf(B,J,s):
    if not s:return F(0)
    P=reserve(B);l=P['leaf']
    return max((l(b,k)-l(b,0))/k for b in bs if b>=max(4,D-2*J) for k in range(1,min(b,s)+1))
FBS=list(range(12,2*D,2));FHC=[];FDH=[]
for B in FBS:
    P=reserve(B);H=[lo(3*h[b]-(C4(b)-P['zeta'])-P['leaf'](b,0)) for b in bs]
    FHC.append(H);FDH.append(dp(H,T))
HC=[lo(h[b]) for b in bs]; DH=dp(HC,T)
def fill_sq(n,cap):
    q,r=divmod(n,cap);return q*cap*cap+r*r
@lru_cache(None)
def spectral(t,J,q,p,root):
    s=q+p;u=2*(J+s);ell=2*(D+1)-t-u
    if ell<=0:return None
    mu=F(D*t,t-1);fixed=[] if root in (None,2) else [(D-root)//2]
    n=t-len(fixed);j0=J-sum(fixed)
    hs=F(DH[n][j0]+sum(HC[j] for j in fixed),SCALE)
    d2=sum((2*j)**2 for j in fixed)+fill_sq(2*j0,D-4)
    var=F(D*t)*(1-F(D,t-1))-2*J+2*(mu-D)*u+d2+4*J*s+F(5,2)*s*s
    if var<0:return None
    U=F(t-1)/mu**2+2*u/mu**3+var*(2*ell+mu)/(mu**3*ell**2)
    cap=min(D,min(D-4,2*J)+s); lower=max(0,D+1-t)
    if cap<lower or u<t*lower:return None
    uu=u-t*lower;cc=cap-lower
    if cc:
        a1,r=divmod(uu,cc)
        if a1+bool(r)>t:return None
        HH=F(a1,D+1-cap)+F(t-a1-bool(r),D+1-lower)+(F(1,D+1-lower-r) if r else 0)
    else:
        if uu:return None
        HH=F(t,D+1-lower)
    vmin=2+a;Wv=min(F(1),F(2,ell)/vmin)
    z=w0-F(2,ell)*(F(3,2)/vmin-F(1,2))
    virt=min(z,(1-Wv)*z)
    return 3*hs-(3-A0)-3*(HH+U)+F(q,2)+p*virt

def sweep(verbose=False):
    counts=Counter();residual=[];checked=0
    for t in range(2,T+1):
        for p in range(PMAX+1):
            for root in (tuple(range(2,D,2)) if p==0 else (None,)):
                
                fixed=[] if root in (None,2) else [(D-root)//2];n=t-len(fixed);jfix=sum(fixed)
                req=3*Rroot[root]-(3-A0) if p==0 else alpha-sigp*(p-1); reqi=hi(req)
                addG=[sum(G[j] for j in fixed) for G in GG]
                addH=[sum(H[j] for j in fixed) for H in FHC]
                kL=min(2,t-1);fixedleaves=[]
                for k in range(min(kL,len(fixed))+1):
                    for js in combinations(fixed,k):fixedleaves.append((kL-k,sum(SS[j] for j in fixed)+sum(LC[j] for j in js)))
                # Conservative: DPs include degree 4 except total degree floor;
                # will refine below if required.
                for jf in range((D-KMIN)//2*n+1):
                    J=jfix+jf;E=m*t-J
                    if p>E:continue
                    qmin=max(0,E-p-t*(t-1)//2)
                    if t<=D:qmin=max(qmin,(incDP[t][n][jf]+sum(max(0,bs[j]-t+1) for j in fixed)+1)//2-p)
                    if p==0 and root==2:qmin=max(qmin,1)
                    qmax=min(QMAX,E-p)
                    if qmin>qmax:continue
                    checked+=qmax-qmin+1
                    Rs=[DP[n][jf]+ad+Dtab[t]-V*p for DP,ad,Dtab,V in zip(DG,addG,Dt,VU)]
                    Rleaf=min(DS[n][k][jf]+z for k,z in fixedleaves)-0
                    # Since all cuts >=4, the elementary forest bound is nonnegative (zero at K=4).
                    Rforest=lo(F(1,2)-F(2,KMIN))*(t-1)+sum(SS[j] for j in fixed)+dpS[n][jf]-0
                    def coarse(q):return max([max(Rleaf,Rforest)+lo(gamma)*q]+[z+eta*q for z,eta in zip(Rs,etaL)])
                    if coarse(qmin)>=reqi:
                        counts['coarse']+=qmax-qmin+1;continue
                    for q in range(qmin,qmax+1):
                        if coarse(q)>=reqi:counts['coarse']+=1;continue
                        ss=p+q
                        R3=-INF
                        for i,B in enumerate(FBS):
                            P=reserve(B);hmin=FDH[i][n][jf]+addH[i]
                            rr=hmin-hi(P['zeta'])-hi(finite_cut(B,t,J,ss))+lo(gamma)*q-hi(2*incidence_leaf(B,J,ss))*ss-0
                            R3=max(R3,rr)
                        if R3>=reqi:counts['finite cuts']+=1;continue
                        if t==D+1 and not ss and root not in (None,2) and J<D-root:
                            counts['impossible complement']+=1;continue
                        if t==D+2 and not ss and root not in (None,2) and J==(D-root)//2:
                            counts['minimal cap']+=1;continue
                        if (t,J,q,p)==(D+1,0,0,1):counts['canonical bead']+=1;continue
                        spec=spectral(t,J,q,p,root)
                        if spec is not None and spec>=req:counts['spectral']+=1;continue
                        counts['residual']+=1
                        residual.append((t,p,root,J,q))
        if verbose and (t%10==0 or t<10): print('t',t,'checked',checked,'counts',dict(counts),'residual tail',residual[-3:],flush=True)
    assert sum(counts.values())==checked
    print('FINAL',checked,dict(counts),'residual',len(residual),flush=True)
    return checked,counts,residual

dpS=dp(SS,T)

"""Finite-profile refinement of the weighted-forest reserve, exact arithmetic.
Adapted from A117 metric16_refine117.py, with mincut6 and no withheld virtual charge.
"""

@lru_cache(None)
def pair_expect(t,J,s,K):
    if t<4:return F(0)
    minc=max(KMIN,2*D-2-2*J-2*s,2*D-2-2*(D-4)-2*s)
    if minc>K:return F(0)
    def prob(unit):
        vals=[]
        for c0 in range(minc,K+1,2):
            ccut=max(0,c0-s)
            mu=max(F(1),ccut*max(w0,cut(c0) if c0<D else w0)-1+(w0 if unit else 0))
            if mu>=c0: vals.append(F(0))
            else: vals.append(((c0-mu)/(c0-1))**(c0-1))
        return max(vals,default=F(0))
    a0=prob(True); a1=prob(False)
    return (t-1)*a0+min(s,t-1)*max(F(0),a1-a0)
@lru_cache(None)
def chaincount(A,C,S):
    if S==m:return A
    P=D+1-S
    if 2*S<P:
        return max(b+min(A-b*P,(C+b)*S) for b in range(A//P+1))
    vals=prefix_chain_counts(A,S)
    arr=[0]+[-INF]*A
    for _ in range(C):
        arr=[max(arr[x-mm]+vals[mm] for mm in range(x+1)) for x in range(A+1)]
    return max(arr)
@lru_cache(None)
def prefix_chain_counts(A,S):
    P=D+1-S; K=P-1; bad=sum(1<<(j-1) for j in range(S+1,P));mask=(1<<K)-1
    states={1:1}; vals=[0]
    for i in range(1,A+1):
        nxt={}; vv=-INF
        for bits,v in states.items():
            x=(bits<<1)&mask
            nxt[x]=max(nxt.get(x,-INF),v)
            if not (bits&bad):
                nxt[x|1]=max(nxt.get(x|1,-INF),v+1)
                vv=max(vv,v)
        vals.append(vv);states=nxt
    return tuple(vals)
@lru_cache(None)
def qlarge(t,K,J,s):
    u=2*(J+s); S1=small(K+u);P1=D+1-S1
    if S1==m:return t-1
    S2=small(2*K+u);lg=0
    for L0 in range(2,t//P1+1):
        for U0 in range(min(L0-2,t-L0*P1)+1):
            mass=t-L0*P1-U0
            lg=max(lg,L0+U0+chaincount(mass,L0+U0-1,S2)-1)
    return lg
@lru_cache(None)
def better_Q(t,K,J,s):
    u=2*(J+s); S1=small(K+u)
    if S1==m:return t-1
    start=1 if K<D else 2
    sm=0
    for mm in range(start,min(S1,t//2)+1):
        zz=max(0,f(mm)-K);z2=max(0,f(t-mm)-K)
        if zz+z2>u:continue
        if mm==1:sm+=min(t,2*J//(D-K))
        else:sm+=min(t//mm,u//zz) if zz else t//mm
    return min(t-1,sm+qlarge(t,K,J,s))
@lru_cache(None)
def refined_Q(t,K,J,s):
    u=2*(J+s); S1=small(K+u)
    if S1==m:return F(t-1)
    start=1 if K<D else 2
    sm=F(0)
    for mm in range(start,min(S1,t//2)+1):
        zz=max(0,f(mm)-K);z2=max(0,f(t-mm)-K)
        if zz+z2>u:continue
        if mm==1:sm+=min(t,2*J//(D-K))
        else:
            x=min(t//mm,u//zz) if zz else t//mm
            if mm==2:x=min(x,pair_expect(t,J,s,K))
            sm+=x
    return min(t-1,sm+qlarge(t,K,J,s))
@lru_cache(None)
def partition_min(t,N):
    if N==1:return max(0,f(t)-KMIN)
    return min(max(0,f(mm)-KMIN)+partition_min(t-mm,N-1) for mm in range(1,t-N+2))
@lru_cache(None)
def ref_cut(B,t,J,s):
    intercept=F(0); slope=F(0);u=2*(J+s)
    for K in range(KMIN,B,2):
        d=e(K)-e(K+2) if K+2<B else e(K);ak=W(K)-(KMIN//2-1)*d
        if not d:
            intercept+=W(K)*refined_Q(t,K,J,s)
            continue
        Q=better_Q(t,K,J,s)
        if not Q:continue
        A=max(ak*q0-KMIN*d/2-d/2*max(0,partition_min(t,q0+1)-u) for q0 in range(1,Q+1))
        intercept+=max(F(0),A)
        if s:slope+=(max(F(0),A+d*s)-max(F(0),A))/s
    return intercept,slope
@lru_cache(None)
def leaf_data(B,J,s):
    beta=F(2,B);coef=max(F(0),F(2,D)-beta)
    L=lambda b:F(b+D-2,D*b-1)
    mu=lambda b,k:max(F(1),(b-k)*L(b))
    def leaf_f(b,mm):return coef*((b-mm)/(b-1))**(b-1)
    leaf=lambda b,k:leaf_f(b,mu(b,k))
    theta=min(leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
    theta=F(lo(theta),SCALE)
    assert theta>=0 and all(mu(b,0)+1<=b and theta<=leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
    rr=lambda b,k:max(F(0),1-(b-k)*L(b))
    H={b:3*h[b]-(C4(b)-(F(1,2)-beta))-leaf(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
    Q=lambda b,k:leaf(b,k)+theta*rr(b,k)-theta*k*(L(b)-w0)
    I=max(((Q(b,k)-Q(b,0))/k for b in bs if b>=max(KMIN,D-2*J) for k in range(1,min(b,s)+1)),default=F(0))-theta*w0/2
    return H,I,theta
FB2=list(range(18,62,2))
HF={B:[lo(leaf_data(B,0,0)[0][b]) for b in bs] for B in FB2}
DPF={B:dp(HF[B],T) for B in FB2}
def refined(t,p,root,J,q):
    ss=p+q;fixed=[] if root in (None,2) else [(D-root)//2];n=t-len(fixed);jf=J-sum(fixed)
    best=-INF; bestB=None
    for B in FB2:
        hmin=DPF[B][n][jf]+sum(HF[B][j] for j in fixed)
        A,z=ref_cut(B,t,J,ss); H,I,theta=leaf_data(B,J,ss)
        assert 0<=z<=e(KMIN)
        rr=hmin-hi(F(1,2)-F(2,B)+theta+A+2*ss*I)+lo(gamma-z)*q-hi(z)*p
        if rr>best:best=rr;bestB=B
    return F(best,SCALE),bestB
def refine_profiles(rows,verbose=False):
    residual=[];counts=Counter()
    for i,(t,p,r,J,q) in enumerate(rows):
        req=3*Rroot[r]-(3-A0) if p==0 else alpha-sigp*(p-1)
        rr,B=refined(t,p,r,J,q)
        if rr>=req:counts[B]+=1
        else:residual.append((t,p,r,J,q))
        if verbose and (i+1)%100==0:print('refined',i+1,'closed',sum(counts.values()),'residual',len(residual),flush=True)
    assert sum(counts.values())+len(residual)==len(rows)
    print('REFINEMENT',len(rows),sum(counts.values()),len(residual),dict(counts),flush=True)
    return counts,residual


@lru_cache(None)
def histcut(t,K,largeonly=False):
    # Histogram: t-1 full-degree vertices, one root of degree12.
    # Optimize rooted quotient tree with all cut constraints, using exact resource DP.
    # Node cost ak-d/2*(bound-6), objective sum-cost minus ak+3d.
    d=e(K)-e(K+2) if K<D else F(0)
    ak=W(K)-(KMIN//2-1)*d
    def L(z):
        n,r=z
        if n+r==0 or n+r==t: return 0
        return max(KMIN,f(n+r)-2*r,f(t-n-r)-2*(1-r))
    def admiss(z):
        size=sum(z);a=min(size,t-size)
        return size<t and a >= (3 if largeonly else (1 if K<D else 2)) and L(z)<=K
    def g(z):return ak-d/2*(L(z)-KMIN)
    Tval={};Fval={(0,0):F(0)}
    states=[(n,r) for n in range(t) for r in range(2)]
    for z in sorted(states,key=sum):
        if z==(0,0):continue
        n,r=z
        if admiss(z):
            Tval[z]=max(Fval[y]+g((n-y[0],r-y[1])) for y in Fval if y!=z and y[0]<=n and y[1]<=r)
        Fval[z]=max((Tval[y]+Fval[(n-y[0],r-y[1])] for y in Tval if y[0]<=n and y[1]<=r and (n-y[0],r-y[1]) in Fval),default=-INF)
    return max([F(0)]+[v+g((t-1-y[0],1-y[1]))-ak-KMIN*d/2 for y,v in Fval.items() if y!=(0,0) and y!=(t-1,1)])
def pp(cc):
 mu=max(F(1),cc*w0-1+w0)
 return ((cc-mu)/(cc-1))**(cc-1)
def exact_root_cut(t,B):
 A=F(0)
 for K in range(KMIN,B,2):
  d=e(K)-e(K+2) if K+2<B else e(K)
  if d:
   val=histcut(t,K);Q=better_Q(t,K,1,0)
   a0=W(K)-(KMIN//2-1)*d
   v2=max([F(0)]+[a0*i-KMIN*d/2-d/2*max(0,partition_min(t,i+1)-2) for i in range(1,Q+1)])
   A+=min(val,v2);continue
  val=min(histcut(t,K),W(K)*refined_Q(t,K,1,0))
  if K>=24:
   # large-only quotient excludes two-shores, plus conditional expectation.
   sm=F(1) if K<26 else (t-1)*pp(26)+min(F(1),F(D-2)*max(F(0),pp(24)-pp(26)))
   val=min(val,min(histcut(t,K,True),W(K)*qlarge(t,K,1,0))+W(K)*sm)
  A+=val
 H,I,theta=leaf_data(B,1,0)
 return (t-1)*H[D]+H[D-2]-(F(1,2)-F(2,B)+theta+A)


# Scalar dependencies, including all cut-resistance floors and class/bead constants.
assert sigma<=alpha+a and 2*(alpha+a)>=sigma+1/(2*(1+a)**2)
assert beadcredit>0 and bcnew>0 and knew>0
assert base-charge>3*Rmax and base-2*charge>3*Rmax
assert max(F(0),knew/(1+a)-3*bcnew)<F(1,6)/(1+a)**2
for K in range(KMIN,D,2):
 for x in range(K):
  for y in range(K-x):
   aa=D-1-x; bb=y; hh=D-2+K-2*x
   den=(D*D-1)*hh-D*(aa*aa+bb*bb)-2*aa*bb
   assert den>0 and F(2*(D-1)*hh-(aa+bb)**2,den)>=cut(K)
cc=1-w0+R0/2
lin=b1-cc-1/R0-F(1,2);quad=b2+1/R0
assert quad>=0 and lin+2*quad/D<0
one_path_margin=bead0+cc+lin/D+quad/D**2-(3*Rroot[2]-(3-A0))
assert one_path_margin>F(1,400)

if __name__=='__main__':
 checked,first,rows=sweep(True)
 print('FIRST_STAGE',checked,dict(first),'residual_count',len(rows),'residuals',rows,flush=True)
 second,remaining=refine_profiles(rows,True)
 print('SECOND_STAGE',dict(second),'remaining_count',len(remaining),'remaining',remaining,flush=True)
 final=[]
 for row in remaining:
  t,p,root,J,q=row
  if p==0 and root==12 and J==1 and q==0:
   val,B=max((exact_root_cut(t,B)-(3*Rroot[D-2]-(3-A0)),B) for B in range(20,62,2))
   final.append((row,val,B))
   print('ROOT12_EXCEPTION',row,'B',B,'margin',float(val),flush=True)
  else:
   final.append((row,None,None))
 unresolved=[row for row,val,B in final if val is None or val<=0]
 print('FINAL_RESIDUALS',unresolved,flush=True)
 print('single subdivided K15 margin',one_path_margin,flush=True)
 if unresolved:
  raise SystemExit(2)
 assert checked==sum(first.values())-first['residual']+sum(second.values())+len(remaining)
 print('PASS: all candidate Kmin=4 metric-core profiles covered',checked,flush=True)
