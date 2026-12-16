"""Exact one-boundary d14 profile certificate, with weighted-tree root penalty.

Run in sims/ against metric14_six_cut139.py (blob
925065ddb326ae96fa763f2a64125e2ef260787e), Python 3, assertions enabled.
All graph/electrical reductions are in root4-reserve-review-agent82.md.
"""
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter
import metric14_six_cut139 as S

D=14; bs=S.bs; w0=S.w0; A0=S.A0; h=S.h; C4=S.C4; s_b=S.s_b
gamma=S.gamma; alpha=S.alpha; sigp=S.sigp; req=3*S.Rroot[4]-(3-A0)
e=S.e; W=S.W; f=S.f
SCALE=10**7; INF=10**30
lo=lambda v:(F(v)*SCALE).__floor__()
hi=lambda v:(F(v)*SCALE).__ceil__()
reserve=S.reserve
T,QMAX,PMAX=69,16,21
FBS=list(range(12,28,2)); PP=[reserve(B) for B in FBS]
d4=e(4)-e(6)
def rootpenalty(s):
    return e(6)+max(F(0),W(4)-d4*max(0,3-s))

P=reserve(26)
gmin=min(P['G'][b] for b in bs[:-1])
def L(t):
    return P['G'][4]+(t-1)*gmin+P['D'](t)-P['zeta']-P['theta']-rootpenalty(3)
assert gmin>0 and P['eta']>0 and sigp>P['V']
assert L(70)>req and L(70)-P['V']>alpha
assert L(3)+17*P['eta']>req and L(3)+17*P['eta']-P['V']>alpha
assert L(3)+22*(sigp-P['V'])>alpha+sigp
assert 2*s_b[4]+3*gamma>req and 2*s_b[4]>alpha
assert e(6)==F(208,3165) and e(4)==F(26,183)
assert rootpenalty(0)==e(6) and rootpenalty(3)==F(1471,6330)
for x in range(4):
    for y in range(4-x):
        aa=13-x;bb=y;hh=16-2*x
        den=195*hh-14*(aa*aa+bb*bb)-2*aa*bb
        assert den>0 and F(26*hh-(aa+bb)**2,den)>=S.cut(4)

DG=[S.dp([lo(P['G'][b]) for b in bs[:-1]],T) for P in PP]
etaL=[lo(P['eta']) for P in PP];VU=[hi(P['V']) for P in PP]
assert min(etaL)>=0
Dt=[[lo(P['G'][4]+P['D'](t)-P['zeta']-P['theta']) for t in range(T+1)] for P in PP]
DS=S.leafdp([lo(s_b[b]) for b in bs[:-1]],
            [lo(F(1,3)-F(2,b)) for b in bs[:-1]],T)
incDP={t:S.dp([max(0,b-t+1) for b in bs[:-1]],t) for t in range(2,15)}
def budget(p):return req if p==0 else alpha-sigp*(p-1)
def sweep():
    checked=0;counts=Counter();rows=[]
    penalty=[hi(rootpenalty(s)) for s in range(PMAX+QMAX+1)]
    lg=lo(gamma); pr=F(52,55)**3; pn,pd=pr.numerator,pr.denominator
    for t in range(3,T+1):
        n=t-1; L1=lo(s_b[4]+F(t-2,6)); L2=lo(s_b[4]+F(t-1,6))
        reqs=[hi(budget(p)) for p in range(PMAX+1)]
        for j in range(4*n+1):
            J=j+5;E=7*t-J
            z1,z2=DS[n][1][j]+L1,DS[n][2][j]+L2
            f0=min(z2,(z2*(pd-pn)+z1*pn)//pd); f1=min(z1,z2)
            vbase=[DP[n][j]+Dtab[t] for DP,Dtab in zip(DG,Dt)]
            for p in range(min(PMAX,E)+1):
                reqi=reqs[p]
                qmin=max(0,E-p-t*(t-1)//2)
                if t<=14:qmin=max(qmin,(incDP[t][n][j]+max(0,5-t)+1)//2-p)
                qmax=min(QMAX,E-p)
                if qmin>qmax:continue
                checked+=qmax-qmin+1
                fmin=(f0 if p+qmin==0 else f1)+lg*qmin
                if fmin>=reqi and (p+qmin>0 or f1+lg*max(qmin,1)>=reqi):
                    counts['forest']+=qmax-qmin+1;continue
                Rs=[a-V*p for a,V in zip(vbase,VU)]
                if max(z+eta*qmin for z,eta in zip(Rs,etaL))-penalty[p+qmax]>=reqi:
                    counts['balanced']+=qmax-qmin+1;continue
                for q in range(qmin,qmax+1):
                    s=p+q
                    z=(f0 if s==0 else f1)+lg*q
                    if z>=reqi:counts['forest']+=1;continue
                    r=max(z+eta*q for z,eta in zip(Rs,etaL))-penalty[s]
                    if r>=reqi:counts['balanced']+=1
                    else:rows.append((t,p,J,q))
    assert checked==sum(counts.values())+len(rows)
    return checked,counts,rows

@lru_cache(None)
def incidence_leaf(B,J,s):
    if not s:return F(0)
    l=reserve(B)['leaf']
    return max((l(b,k)-l(b,0))/k for b in bs if b==4 or b>=max(6,D-2*(J-5)) for k in range(1,min(b,s)+1))
FHC=[];FDH=[]
for B in FBS:
    P1=reserve(B);H=[lo(3*h[b]-(C4(b)-P1['zeta'])-P1['leaf'](b,0)) for b in bs]
    FHC.append(H);FDH.append(S.dp(H[:-1],T))
def finite82(t,p,J,q):
    s=p+q
    return max(F(FDH[i][t-1][J-5]+FHC[i][-1],SCALE)-reserve(B)['zeta']-S.finite_cut(B,t,J,s)+gamma*q-2*incidence_leaf(B,J,s)*s-rootpenalty(s) for i,B in enumerate(FBS))

@lru_cache(None)
def leaf_data82(B,J,s):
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
    I=max(((Q(b,k)-Q(b,0))/k for b in bs if b==4 or b>=max(6,D-2*(J-5)) for k in range(1,min(b,s)+1)),default=F(0))-theta*w0/2
    return H,I,theta
FB2=list(range(18,62,2))
HF={B:[lo(leaf_data82(B,5,0)[0][b]) for b in bs] for B in FB2}
DPF={B:S.dp(HF[B][:-1],T) for B in FB2}
def refined82(t,p,J,q):
    ss=p+q
    best=-INF; bestB=None
    for B in FB2:
        hmin=F(DPF[B][t-1][J-5]+HF[B][-1],SCALE)
        A,z=S.ref_cut(B,t,J,ss); H,I,theta=leaf_data82(B,J,ss)
        assert 0<=z<=e(6)
        rr=hmin-(F(1,2)-F(2,B)+theta+A+2*ss*I)+(gamma-z)*q-z*p-rootpenalty(ss)
        if rr>best:best=rr;bestB=B
    return best,bestB

@lru_cache(None)
def histcut82(t,K,largeonly=False):
    d=e(K)-e(K+2) if K<D else F(0)
    ak=W(K)-2*d
    def L(z):
        n,r=z; size=n+r
        if not size or size==t:return 0
        floor=4 if (z==(0,1) or z==(t-1,0)) else 6
        return max(floor,f(size)-10*r,f(t-size)-10*(1-r))
    def admiss(z):
        size=sum(z);a=min(size,t-size)
        return size<t and a >= (3 if largeonly else (1 if K<D else 2)) and L(z)<=K
    def g(z):return ak-d/2*(L(z)-6)
    Tval={};Fval={(0,0):F(0)}
    states=[(n,r) for n in range(t) for r in range(2)]
    for z in sorted(states,key=sum):
        if z==(0,0):continue
        n,r=z
        if admiss(z):
            Tval[z]=max(Fval[y]+g((n-y[0],r-y[1])) for y in Fval if y!=z and y[0]<=n and y[1]<=r)
        Fval[z]=max((Tval[y]+Fval[(n-y[0],r-y[1])] for y in Tval if y[0]<=n and y[1]<=r and (n-y[0],r-y[1]) in Fval),default=-INF)
    return max([F(0)]+[v+g((t-1-y[0],1-y[1]))-ak-3*d for y,v in Fval.items() if y!=(0,0) and y!=(t-1,1)])

def pp(cc,wint=w0):
    mu=max(F(1),cc*w0-1+wint)
    return ((cc-mu)/(cc-1))**(cc-1)
def exact_cut82(t,B):
    A=F(0)
    for K in range(6,B,2):
        d=e(K)-e(K+2) if K+2<B else e(K)
        if d:
            A+=histcut82(t,K);continue
        val=min(histcut82(t,K),W(K)*S.refined_Q(t,K,5,0))
        if K>=16:
            if K<26:sm=F(1)
            else:sm=(t-1)*pp(26)+min(F(1),4*max(F(0),pp(16,F(16,55))-pp(26)))
            val=min(val,histcut82(t,K,True)+W(K)*sm)
        A+=val
    H,I,theta=leaf_data82(B,5,0)
    # Actual root boundary in histogram, and W4 <= 3 d4 at s=0.
    return (t-1)*H[14]+H[4]-(F(1,2)-F(2,B)+theta+A)

def main():
    checked,first,rows=sweep()
    assert checked==3504061 and first==Counter(forest=2670781,balanced=832316) and len(rows)==964
    second=[]; nfinite=0
    for t,p,J,q in rows:
        if finite82(t,p,J,q)>=budget(p):nfinite+=1
        else:second.append((t,p,J,q))
    assert nfinite==599 and len(second)==365
    third=[];counts=Counter()
    for t,p,J,q in second:
        if t==15 and q+p==0 and J<10:counts['complement']+=1;continue
        if t==16 and q+p==0 and J==5:counts['minimal_cap']+=1;continue
        val,B=refined82(t,p,J,q)
        if val>=budget(p):counts['refined']+=1
        else:third.append((t,p,J,q))
    assert counts==Counter(complement=1,minimal_cap=1,refined=361)
    assert third==[(17,0,5,0),(18,0,5,0)]
    for t,p,J,q in third:
        val,B=max((exact_cut82(t,B),B) for B in FB2)
        assert val-req>F(13,100)
        print('exception',t,'B',B,'margin',float(val-req))
    print('PASS',checked,dict(first),nfinite,dict(counts),len(third),'zero residual')
if __name__=='__main__':main()
