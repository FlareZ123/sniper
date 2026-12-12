"""Exact scalar certificate for the unrestricted fixed-d=28 rooted-cap dual.

Requires only the Python standard library and metric28_balanced70.py in the
same directory.  The latter supplies the already certified nested-threshold
coefficients.  No graph sampling, numerical eigenvalues, floating-point
arithmetic, external optimization, or graph enumeration is used here.
The finite DP is over degree-deficit sums, marked leaves, and scalar profiles.
"""
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter
from itertools import combinations
import metric28_balanced70 as B

# New potentials and class charge allowance.
d=28; bs=tuple(range(28,3,-2)); w0=B.w0; A0=B.A0
c=B.c; a=B.a; alpha=B.alpha; sigma=B.sigma; gamma=B.gamma
charge=F(1,20); sigp=sigma-charge
M=[max(B.M0[r],F(r,13)*B.M0[13]-F(9,200)) for r in range(14)]
h={b:F(1,28)+c-M[(28-b)//2] for b in range(2,29,2)}
assert M[0]==0 and M[13]==B.M0[13] and h[2]==F(2,3)
assert all(M[r]>=B.M0[r] for r in range(14))
assert all(M[i]+M[j]<=M[i+j] for i in range(14) for j in range(14-i))
assert -F(2)*(1+F(1,26))/(3*(3+F(2,26)))<=M[1]<=c
Rroot={b:3*(h[b]-M[b//2])-(3-A0) for b in range(2,28,2)}
Rmax=max(h[2*r]-M[r] for r in range(1,14))
assert Rmax==F(6510226382983,8102365678260)
base=3-A0+alpha+sigma
assert base-charge>3*Rmax and base-2*charge>3*(h[2]-M[1])
assert sigma<=alpha+a
assert 2*(alpha+a)>=sigma+F(1,2)/(1+a)**2
# Extra credit g_r=(1/2-1/r)/(1+a)^2 for class size r>=3.
kappa=F(53,500)
assert kappa/(1+a)<F(1,6)/(1+a)**2
assert kappa/(2*(1+a))<charge

# Exact canonical bead reserve as a quadratic in virtual-edge inclusion w.
# Formula follows from rank-one inversion of K29's Laplacian; see proof.
def bead_R(w):
    n=29
    k=(2-n*w)/(2*n*(n-2))
    sw2=F((n-2)*(n-3),2)*w0*w0+2*(n-2)*(w0+k)**2+w*w
    grad=2*(n-2)*k*k+F(4,n)*(F(n-1,n)+2*k)
    Ruv=F(2,n-2)*(1-w)
    virt=(1-w)*(w0+Ruv/2-F(3,2)*w)
    return 3*n*h[28]-(3-A0)-F(3,2)*(sw2+grad)+virt
R0=F(2,27); bead0=bead_R(F(0))
assert bead0-alpha==F(12060309777619,3524529070043100)>0
for w in (F(0),F(1,2),F(1)):
    assert bead_R(w)==bead0-F(2225,1566)*w-w*w/54
assert R0*(F(2225,1566)+R0/(2*(1+a)*54))<kappa

# Uniform all-order and high-defect tails from the preceding B54 theorem.
zeta=B.zeta; eta=F(13,100); V=F(3,10); g=F(23,5000)
G={b:3*h[b]-(B.C4(b)-zeta)-B.leaf(b,0)-B.R-B.X(28-b) for b in bs}
H={b:3*h[b]-(B.C4(b)-zeta)-B.leaf(b,0) for b in bs}
sb={b:3*h[b]-B.C4(b) for b in bs}
D=B.D
assert all(G[b]>g+F(129,10000)*((28-b)//2) for b in bs)
assert min(G[b] for b in bs if b<28)>F(128,1000)
assert sigp>V
req0=3*Rmax-(3-A0)
assert 85*g+D(85)-zeta>req0
assert 76*g+D(76)-zeta-V>alpha
assert 2*g+D(2)-zeta+10*eta>req0
assert 2*g+D(2)-zeta-V+10*eta>alpha
assert 2*g+D(2)-zeta-16*V>alpha-sigp*15
assert 10*F(128,1000)+D(10)-zeta>req0
assert 9*F(128,1000)+D(9)-zeta-V>alpha
for t in range(2,10):
    m=min(sb[b]+gamma*F(max(0,b-t+1),2) for b in bs if b<28)
    assert t*m>req0
    for p in range(1,16):
        assert t*m-gamma*p>alpha-sigp*(p-1)

# B26 bound, with singleton correction clipped at zero for b=28, and
# retained negative constants (same low-threshold quotient-node proof).
B2=26; beta2=F(2,B2); zeta2=F(1,2)-beta2
ks2=tuple(range(4,26,2)); e2={K:B.cut(K)-w0 for K in ks2}; e2[26]=F(0)
d2={K:e2[K]-e2[K+2] for K in ks2}; aa2={K:B.W[K]-d2[K] for K in ks2}
assert all(d2[K]>0 and 0<=aa2[K]<=12*d2[K] for K in ks2)
R2=sum(aa2.values())/29; X2=sum(aa2.values())/24
D2=lambda t:sum(min(aa2[K]*t/29,aa2[K]+2*d2[K]) for K in ks2)
def leaf2(b,k):
    mu=max(F(1),F((b-k)*(b+26),28*b-1))
    return max(F(0),F(2,b)-beta2)*((b-mu)/(b-1))**(b-1)
G2={b:3*h[b]-(B.C4(b)-zeta2)-leaf2(b,0)-R2-X2*(28-b) for b in bs}
assert all(leaf2(b,k)-leaf2(b,0)+X2*k<=F(23,500)*k for b in bs for k in range(b+1))
V2=F(57,200); eta2=F(7,50)
assert e2[4]+2*F(23,500)<=V2
assert min(gamma-e2[4],F(1,2))-2*F(23,500)>=eta2

# Exact directed integer rounding.  A sum of floored terms is a lower
# bound; a sum of ceiled costs is an upper bound.  No tolerances.
SCALE=10**6; INF=10**30; MAXT=84
lo=lambda v:(F(v)*SCALE).__floor__()
hi=lambda v:(F(v)*SCALE).__ceil__()

def dp(costs,maxn):
    out=[[0]]
    for n in range(1,maxn+1):
        prev=out[-1]; nxt=[INF]*(12*n+1)
        for j,cj in enumerate(costs):
            for i,z in enumerate(prev):
                v=z+cj
                if v<nxt[i+j]:nxt[i+j]=v
        out.append(nxt)
    return out

def leafdp(costs,leaves,maxn):
    out=[[[0],[INF],[INF]]]
    for n in range(1,maxn+1):
        prev=out[-1]; nxt=[[INF]*(12*n+1) for _ in range(3)]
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

costG=[lo(G[b]) for b in bs]; costG2=[lo(G2[b]) for b in bs]
costH=[lo(H[b]) for b in bs]; costs=[lo(sb[b]) for b in bs]
leafcost=[lo(F(1,2)-F(2,b)) for b in bs]
DG=dp(costG,MAXT); DG2=dp(costG2,MAXT); DH=dp(costH,MAXT)
DS=leafdp(costs,leafcost,MAXT)
incDP={}
for t in range(2,29):
    c0=[max(0,b-t+1) for b in bs]
    incDP[t]=[(v+c0[0]+1)//2 for v in dp(c0,t-1)[-1]]

# Finite quotient-tree bound on selected fundamental cuts, in terms of
# total mass t and total unit-deficit u=2(J+q+p).  See theorem proof.
def f(m):return m*(29-m)
def small(T):return max([0]+[j for j in range(1,15) if f(j)<=T])
@lru_cache(None)
def large_q(t,K,u):
    S1=small(K+u); P1=29-S1
    if S1==14:return t-1
    S2=small(2*K+u); P2=29-S2; ans=0
    for L in range(2,t//P1+1):
        for U in range(min(L-2,t-L*P1)+1):
            mass=t-L*P1-U
            if S2<14 and mass<P2:mass=min(mass,(L+U-1)*S2)
            ans=max(ans,L+U+mass-1)
    return ans
@lru_cache(None)
def upper_q(t,K,u):
    S1=small(K+u)
    if S1==14:return t-1
    sm=0
    for m in range(2,min(S1,t//2)+1):
        z=f(m)-K
        sm+=min(t//m,u//z) if z>0 else t//m
    return min(t-1,sm+large_q(t,K,u))
@lru_cache(None)
def finite_cut(t,J,s):
    u=2*(J+s); cost=F(0)
    for K in B.ks:
        Q=upper_q(t,K,u)
        if Q:cost+=max(F(0),B.ak[K]*Q-2*B.dk[K]+B.dk[K]*s)
    return cost
@lru_cache(None)
def incidence_leaf(J,s):
    if not s:return F(0)
    return max((B.leaf(b,k)-B.leaf(b,0))/k for b in bs
               if b>=max(4,28-2*J) for k in range(1,min(b,s)+1))

# Spectral bound: sum w_e^2+grad <= 2H + 2 tr((L^+)^2),
# H=sum_i 1/(unit_degree_i+1).  Exact variance bound for the trace.
@lru_cache(None)
def min_h(n,J):
    assert 0<=J<=12*n
    if not n:return F(0)
    return min(h[28-2*j]+min_h(n-1,J-j)
               for j in range(max(0,J-12*(n-1)),min(12,J)+1))
def fill_sq(m,cap):
    q,r=divmod(m,cap);return q*cap*cap+r*r
@lru_cache(None)
def spectral(t,J,q,p,root):
    s=q+p; v=2*(J+s); lam=58-t-v
    if t<29 or lam<=0:return None
    mu=F(28*t,t-1)
    fixed=[0] if root in (None,2) else [0,(28-root)//2]
    n=t-len(fixed); j0=J-sum(fixed)
    assert 0<=j0<=12*n
    hs=sum(h[28-2*j] for j in fixed)+min_h(n,j0)
    d2=sum((2*j)**2 for j in fixed)+fill_sq(2*j0,24)
    var=F(28*t)*(1-F(28,t-1))-2*J+2*(mu-28)*v+d2+4*J*s+F(5,2)*s*s
    U=F(t-1)/mu**2+2*v/mu**3+var*(2*lam+mu)/(mu**3*lam**2)
    cap=min(28,min(24,2*J)+s)
    if cap:
        a1,r=divmod(v,cap)
        if a1+bool(r)>t:return None
        HH=F(a1,29-cap)+F(t-a1-bool(r),29)+(F(1,29-r) if r else 0)
    else:HH=F(t,29)
    vmin=2+a; Wv=min(F(1),F(2,lam)/vmin)
    z=w0-F(2,lam)*(F(3,2)/vmin-F(1,2))
    virt=min(z,(1-Wv)*z)
    return 3*hs-(3-A0)-3*(HH+U)+F(q,2)+p*virt

# The one low-degree-four entrance: isolate the low Laplacian eigenvalue.
def root4(t,J,q,p,root):
    if p or q or root!=4 or J!=12:return False
    n=t-1; lamH=57-t; lam=F(15,4)
    if lamH<=lam:return False
    if (4-lam*F(t-1,t))*(lamH-lam)<4*(1-F(4,n)):return False
    U=1/lam**2+F(t-2,lamH**2)
    HH=F(t-1,29)+F(1,5)
    return HH+U <= (t-1)*h[28]+M[2]

# For the final one-degree-24 entrance cases, extend B54 to B74 using
# the conditional transfer-current bound for size-two pendant components.
for cut in (50,54):
    mu=w0*(cut+1)-1
    assert ((cut-mu)/(cut-1))**(cut-1)<F(1,4)
def root24(t,J,q,p,root):
    if p or q or root!=24 or J!=2:return False
    B3=74; beta=F(2,B3); zz=F(1,2)-beta
    cost=finite_cut(t,J,0)
    for K in range(54,B3,2):
        assert small(K+4)==2  # only size-two small shores
        cost+=(F(2,K)-F(2,K+2))*(large_q(t,K,4)+F(t-1,4))
    def H3(b):
        mu=F(b*(b+26),28*b-1)
        leaf=(F(2,b)-beta)*((b-mu)/(b-1))**(b-1)
        return sb[b]+zz-leaf
    return (t-1)*H3(28)+H3(24)-zz-cost>=Rroot[24]

# Exhaust the finite abstract profile domain.  An entrance at a branch
# vertex fixes its degree; an entrance at a suppressed degree-two vertex
# in the one-core case requires q>=1.  A full-degree vertex is fixed in
# every checked profile, because the all-low-degree domain was closed above.
counts=Counter(); special=[]; checked=0
zetaU=hi(zeta); zeta2U=hi(zeta2); etaL=lo(eta); eta2L=lo(eta2)
VL=hi(V); V2L=hi(V2); gammaL=lo(gamma)
for t in range(2,MAXT+1):
    Dt=lo(D(t)); D2t=lo(D2(t)); kL=min(2,t-1)
    for p in range(16 if t<76 else 1):
        for root in (tuple(range(2,28,2)) if p==0 else (None,)):
            fixed=[0] if root in (None,2) else [0,(28-root)//2]
            n=t-len(fixed); jfix=sum(fixed)
            if n<0:continue
            req=Rroot[root] if p==0 else alpha-sigp*(p-1); reqi=hi(req)
            addG=sum(costG[j] for j in fixed); addG2=sum(costG2[j] for j in fixed)
            addH=sum(costH[j] for j in fixed); adds=sum(costs[j] for j in fixed)
            fixedleaves=[]
            for k in range(min(kL,len(fixed))+1):
                for js in combinations(fixed,k):
                    fixedleaves.append((kL-k,adds+sum(leafcost[j] for j in js)))
            for jf in range(12*n+1):
                J=jfix+jf; E=14*t-J
                if p>E:continue
                qmin=max(0,E-p-t*(t-1)//2,29-t-p)
                if t<=28:qmin=max(qmin,incDP[t][J]-p)
                if p==0 and root==2:qmin=max(qmin,1)
                qmax=min(9,E-p)
                if qmin>qmax:continue
                checked+=qmax-qmin+1
                R1=DG[n][jf]+addG+Dt-zetaU-VL*p
                R2b=DG2[n][jf]+addG2+D2t-zeta2U-V2L*p
                P=min(DS[n][k][jf]+z for k,z in fixedleaves)
                if max(R1+etaL*qmin,R2b+eta2L*qmin,P+gammaL*qmin)>=reqi:
                    counts['coarse']+=qmax-qmin+1;continue
                hsum=DH[n][jf]+addH
                for q in range(qmin,qmax+1):
                    if max(R1+etaL*q,R2b+eta2L*q,P+gammaL*q)>=reqi:
                        counts['coarse']+=1;continue
                    ss=p+q
                    R3=hsum-zetaU-hi(finite_cut(t,J,ss))+gammaL*q-hi(2*incidence_leaf(J,ss))*ss
                    if R3>=reqi:counts['finite cuts']+=1;continue
                    # The simple complement at order 29 cannot have a vertex
                    # of degree exceeding the sum of all other degrees.
                    if t==29 and not ss and root not in (None,2) and J<28-root:
                        counts['impossible complement']+=1;continue
                    # Unique minimal cap: exact cross-score, not J0 bound.
                    if t==30 and not ss and root not in (None,2) and J==(28-root)//2:
                        counts['minimal cap']+=1;continue
                    spec=spectral(t,J,q,p,root)
                    if spec is not None and spec>=req:
                        counts['spectral']+=1;continue
                    if root4(t,J,q,p,root):
                        counts['degree-four entrance']+=1;special.append((t,p,root,J,q,'root4'));continue
                    if root24(t,J,q,p,root):
                        counts['degree-24 entrance']+=1;special.append((t,p,root,J,q,'root24'));continue
                    if (t,J,q,p)==(29,0,0,1):
                        counts['canonical bead']+=1;special.append((t,p,root,J,q,'bead'));continue
                    raise AssertionError(('unclosed profile',t,p,root,J,q,F(max(R1+etaL*q,R2b+eta2L*q,P+gammaL*q,R3),SCALE),req,spec))
assert sum(counts.values())==checked
print('new Rmax',Rmax,'base gap',base-3*Rmax,'bead credit',bead0-alpha)
print('all-order tails, low-degree mixed cores, series-class and bead credits PASS')
print('abstract profiles',checked,'classification',dict(counts))
print('special profiles',special)
print('UNRESTRICTED d=28 LOCAL DUAL: every scalar certificate PASS')
