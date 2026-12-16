"""Exact unrestricted d14 finite reduction (A82), not complete.
Parent metric14_six_cut139.py blob 925065ddb326ae96fa763f2a64125e2ef260787e.
Run with standard Python 3, assertions enabled. All arithmetic exact or
outward rounded. See ../im-results/even-cap14-unrestricted-reserve-agent82.md.
"""
import math
from collections import Counter
from itertools import combinations, product
from functools import lru_cache
from fractions import Fraction as F
import metric14_six_cut139 as S
D=S.D;bs=S.bs;w0=S.w0;A0=S.A0;a=S.a;alpha=S.alpha;sigma=S.sigma
gamma=S.gamma;charge=S.charge;Rroot=S.Rroot;h=S.h;C4=S.C4;s_b=S.s_b
e=S.e;W=S.W;f=S.f;knew=S.knew;bcnew=S.bcnew
dp=S.dp;leafdp=S.leafdp
SCALE=10**7;INF=10**30
lo=lambda v:(F(v)*SCALE).__floor__()
hi=lambda v:(F(v)*SCALE).__ceil__()
g4=F(3,80);eps=F(1,100);signew=sigma-charge+eps
reqmax=max(3*x-(3-A0) for x in Rroot.values())
@lru_cache(None)
def coef(B,mode=0):
    beta=F(2,B);zeta=F(1,2)-beta
    rho={};C={};chi={};ds={};aa={}
    for K in range(4,B,2):
        d=e(K)-e(K+2) if K+2<B else e(K);ak=W(K)-d
        ds[K]=d;aa[K]=ak
        if K<=10:
            if K==4:
                ak-=g4; C[K]=ak+2*(d+g4);aa[K]=ak
                assert W(4)<=3*d and g4<=d/2 and g4<=2*(F(3,10)-w0-e(4))
                assert max(2*W(4)-4*(d+g4),2*W(4)-5*d)<0
                def pen(b):
                    if b==4:return F(0)
                    if b==6:return d-2*g4
                    return (d-g4)*b/2-2*d
                rho[K]=ak/15
                ca=max([F(0)]+[(ak-pen(b)-rho[K])/(14-b) for b in bs if b<14])
                assert ak-pen(14)<=rho[K]
                ck=max([F(0)]+[(ak-pen(bb)-rho[K]*t)/(f(t)-bb) for t in range(2,15) for bb in range(4,f(t),2)])
                assert all(ak-pen(f(t))<=rho[K]*t for t in range(2,15)) and ck<=ca
                chi[K]=lambda b,k,ca=ca,ck=ck:ca*(14-b)+ck*k
            else:
                C[K]=ak+2*d;assert 0<=ak<=5*d
                rho[K]=ak/15;ca=(ak-rho[K])/10
                ck=max((ak-rho[K]*t)/(f(t)-4) for t in range(2,15))
                assert ca>=ck>=0
                chi[K]=lambda b,k,ca=ca,ck=ck:ca*(14-b)+ck*k
        elif K==12:
            v=ak-5*d;r=(ak+3*v)/18
            assert v>=r and 14*r>=5*d and max(v-14*r,ak-15*r)+v-r<=0
            al=max(F(15-t,f(t)-K) for t in range(2,15));be=max(F(14-t,f(t)-2*K) for t in range(2,14))
            rho[K]=r;C[K]=ak+2*d+5*(v-r)
            chi[K]=lambda b,k,r=r,v=v,d=d,al=al,be=be:max(r*min(al*(14-b+k),13),r*min(be*(14-b+k),12),(v-r)*min(14-b+k,2),14*r if b<=12 else 0)+d/2*min(14-b+k,10)
        else:
            ss=max(t for t in range(1,8) if f(t)<=2*K);P=15-ss
            if K==14:cs,st={3:F(3,2)},[(2,F(3,2),11)]
            elif K==16 and mode==0:cs,st={3:F(1)},[(2,F(1),10)]
            elif K==16:cs,st=S.autochoices(K,ss)
            else:cs,st={},[]
            mult=2 if K==16 and mode else 1
            v=max(F(ss+1-cs.get(ell,0),ell-2) for ell in range(3,16));r=(ss+1+v)/(14+ss+v)
            assert all((1-r)*cc/m1<=r for gg,cc,m1 in st) and (1-r)*(ss+1)<=r*(P-1)
            al=max(F(14-t,f(t)-K) for t in range(2,14));be=max(F(P-t,f(t)-2*K) for t in range(ss+1,P));ga=max(F(t,f(t)-2*K) for t in range(ss+1,2*ss+1))
            rho[K]=W(K)*r;C[K]=W(K)*(1+(1-r)*(ss+2*v))
            def ch(b,k,K=K,r=r,ss=ss,P=P,al=al,be=be,ga=ga,st=st,mult=mult):
                j=14-b+k
                return W(K)*(max(min(r*al*j,r*12),min(r*be*j,r*(P-ss-1)),min((1-r)*ga*j,(1-r)*2*ss))+(1-r)*max([F(0)]+[mult*cc/gg*min(j,gg) for gg,cc,m1 in st]))
            chi[K]=ch
    assert all(rho[K]>0 and C[K]>0 for K in rho)
    R=sum(rho.values());X=lambda b,k:sum(ch(b,k) for ch in chi.values());Dfun=lambda t:sum(min(rho[K]*t,C[K]) for K in rho)
    L=lambda b:F(b+12,14*b-1);mu=lambda b,k:max(F(1),(b-k)*L(b));leafcoeff=max(F(0),F(2,14)-beta)
    def leaf_f(b,m):return leafcoeff*((b-m)/(b-1))**(b-1)
    leaf=lambda b,k:leaf_f(b,mu(b,k));theta=min(leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
    theta=F((theta*10**6).__floor__(),10**6)
    assert theta>=0 and all(mu(b,0)+1<=b and theta<=leaf_f(b,mu(b,0))-leaf_f(b,mu(b,0)+1) for b in bs)
    rr=lambda b,k:max(F(0),1-(b-k)*L(b));Q=lambda b,k:leaf(b,k)+X(b,k)+theta*rr(b,k)-theta*k*(L(b)-w0)
    G={b:3*h[b]-(C4(b)-zeta)-leaf(b,0)-R-X(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
    slope=max((Q(b,k)-Q(b,0))/k for b in bs for k in range(1,b+1))-theta*w0/2
    zs={K:d+(g4 if K==4 else F(0))-(2*chi[K](14,1) if K<=10 else 0) for K,d in ds.items() if K<14}
    assert all(v>=0 for v in zs.values())
    E=sum(zs.values());V=E+2*slope
    return dict(B=B,zeta=zeta,rho=rho,C=C,chi=chi,ds=ds,aa=aa,D=Dfun,theta=theta,G=G,V=V,eta=gamma-V,E=E,zs=zs,slope2=2*slope)
Ps=[coef(B) for B in range(12,28,2)]
E=Ps[-1]['E'];assert E==F(58947764767,353789681850)
assert all(P['E']>=E and P['eta']>0 and P['V']<signew for P in Ps)
assert min(Ps[-1]['G'].values())>0
assert 3-A0+alpha+signew>3*max(Rroot.values())
def bf(P,t):return min(P['G'].values())*t+P['D'](t)-P['zeta']-P['theta']
def qtail(t):return min(max(0,math.ceil((max(reqmax,alpha+P['V'])-bf(P,t))/P['eta'])) for P in Ps)
def ptail(t):return min(max(1,math.ceil((alpha+signew-bf(P,t))/(signew-P['V']))) for P in Ps)
T=next(t-1 for t in range(2,1000) if bf(Ps[-1],t)>=max(reqmax,alpha+Ps[-1]['V']))
Qtail=[0,0]+[qtail(t) for t in range(2,T+1)]
Ptail=[0,0]+[ptail(t) for t in range(2,T+1)]
assert (T,max(Qtail),max(Ptail))==(339,9,11)
DG=[dp([lo(P['G'][b]) for b in bs],T) for P in Ps]
Ds=[[lo(P['D'](t)-P['zeta']-P['theta']) for t in range(T+1)] for P in Ps]
SS=[lo(s_b[b]) for b in bs];LC=[lo(F(1,2)-F(2,b)) for b in bs]
DS=leafdp(SS,LC,T)
inc={t:dp([max(0,b-t+1) for b in bs],t) for t in range(2,15)}
def fixed_data(t,r,J):
    fixed=[] if r in (None,2) else [(14-r)//2]
    return fixed,t-len(fixed),J-sum(fixed)
def req(p,r):return hi(3*Rroot[r]-(3-A0) if p==0 else alpha-signew*(p-1))
def forest(t,n,j,fixed):
    kL=min(2,t-1)
    return min(DS[n][kL-k][j]+sum(SS[jj] for jj in fixed)+sum(LC[jj] for jj in js)
               for k in range(min(kL,len(fixed))+1) for js in combinations(fixed,k))
def coarse():
    checked=0;counts=Counter();res=[]
    eta=[lo(P['eta']) for P in Ps];vp=[hi(P['V']) for P in Ps]
    for t in range(2,T+1):
        for r in [None,2,4,6,8,10,12]:
            fixed,n,_=fixed_data(t,r,0);jf=sum(fixed)
            for j in range(5*n+1):
                J=j+jf;edges=7*t-J
                incmin=0
                if t<=14:incmin=(inc[t][n][j]+sum(max(0,bs[k]-t+1) for k in fixed)+1)//2
                qfloor=1 if r==2 else 0
                qm0=max(qfloor,edges-t*(t-1)//2,incmin)
                addG=[sum(lo(P['G'][bs[k]]) for k in fixed) for P in Ps]
                Rs=[DP[n][j]+ad+Dtab[t] for DP,ad,Dtab in zip(DG,addG,Ds)]
                Rleaf=forest(t,n,j,fixed)
                for p in (range(1,min(Ptail[t]-1,edges)+1) if r is None else [0]):
                    qm=max(qfloor,qm0-p);qx=min(Qtail[t]-1,edges-p)
                    if qm>qx:continue
                    rq=req(p,r);checked+=qx-qm+1
                    Z=[rr-v*p for rr,v in zip(Rs,vp)];fl=Rleaf-hi(E)*p
                    if fl+lo(gamma)*qm>=rq:counts['forest']+=qx-qm+1;continue
                    if max(z+k*qm for z,k in zip(Z,eta))>=rq:counts['balanced']+=qx-qm+1;continue
                    for q in range(qm,qx+1):
                        if fl+lo(gamma)*q>=rq:counts['forest']+=1
                        elif max(z+k*q for z,k in zip(Z,eta))>=rq:counts['balanced']+=1
                        else:res.append((t,p,r,J,q))
    assert checked==sum(counts.values())+len(res)
    return checked,counts,res
def nonunit(z):
    assert 0<=z<=1
    return F(61,150)-F(14,15)*z
def virt(z):return z+max(F(0),E-z)/16
def cut_alt_floor(K):
    vals=[]
    for de in [0,1]:
        for x in range(K-de+1):
            for y in range(K-de-x+1):
                z=K-de-x-y;a0=13-de-x;b0=13-de-y
                A=a0+y+z;B=x+b0+z;det=A*B-z*z
                assert det>0
                ce=F(de+a0+x)-F(a0*a0*B+2*a0*x*z+x*x*A,det)
                assert ce>0
                vals.append(1/ce)
    return min(vals)
rlevels={K:cut_alt_floor(K-1) for K in range(4,14,2)}
assert list(rlevels.values())==[F(6,17),F(3,13),F(2,11),F(3,19),F(6,41)]
bon=F(43,200);levels=[a]+list(rlevels.values())
def wc(rs,L=None):
    if L is None:L=len(rs)
    r=len(rs);T=F(L)+sum(rs)
    return F(r,2)-A0*L/T+F(L,T*T)-sum((T-R)*R for R in rs)/(2*T)
for r in [2,3,4]:
    for rs in product(levels,repeat=r):
        assert wc(rs)+bon*sum(x-a for x in rs)<=wc([a]*r)
for n in [1,2]:
    for xs in product(levels,repeat=n):
        rs=xs+(a,)*(2-n);T0=2+sum(rs)
        assert wc(rs)+bon*sum(x-a for x in rs)-E*n*a/T0<=alpha-sigma-eps
def virtbonus(zs):
    return max([E/16]+[virt(sum(v for kk,v in zs.items() if kk>=K))-bon*(rr-a) for K,rr in rlevels.items()])
def coarse2(rows,bonus=False):
    rem=[];counts=Counter()
    for t,p,r,J,q in rows:
        fixed,n,j=fixed_data(t,r,J);rq=req(p,r)
        fl=forest(t,n,j,fixed)
        if fl+lo(nonunit(0))*q-hi(E/16)*p>=rq:counts['forest']+=1;continue
        for P,DP,Dtab in zip(Ps,DG,Ds):
            val=DP[n][j]+sum(lo(P['G'][bs[k]]) for k in fixed)+Dtab[t]
            eta=nonunit(P['E'])-P['slope2']
            vp=P['V'] if not bonus else P['slope2']+virtbonus(P['zs'])
            if val+lo(eta)*q-hi(vp)*p>=rq:counts['balanced']+=1;break
        else:rem.append((t,p,r,J,q))
    return counts,rem

# Exact zero-defect chain tables, at-most mass. Reuse pinned prefix DP.
small=lambda z:max([0]+[m for m in range(1,8) if f(m)<=z])
chain_tables={}
def build_chain_tables():
    for ss in [5,6]:
        vals=S.prefix_chain_counts(T,ss)
        # use numpy? avoid external dependency; exact integer max-plus.
        arr=[0]+[-INF]*T;tab=[arr]
        for C in range(1,math.ceil(T/ss)+1):
            a0=[max(arr[x-mm]+vals[mm] for mm in range(x+1)) for x in range(T+1)]
            arr=a0;tab.append(list(__import__('itertools').accumulate(arr,max)))
        chain_tables[ss]=tab
@lru_cache(None)
def chaincount(A,C,ss):
    if A<0:return -INF
    if ss==7 or C*ss>=A:return A
    if C==0:return 0
    P=15-ss
    if 2*ss<P:return max(b+min(A-b*P,(C+b)*ss) for b in range(A//P+1))
    return chain_tables[ss][C][A]
@lru_cache(None)
def qlarge_old(t,K,u):
    s1=small(K+u);P1=15-s1
    if s1==7:return t-1
    s2=small(2*K+u)
    return max([0]+[L+U+chaincount(t-L*P1-U,L+U-1,s2)-1 for L in range(2,t//P1+1) for U in range(min(L-2,t-L*P1)+1)])
@lru_cache(None)
def leafmass(K,low,L,u):
    if not L:return 0
    return min((m+leafmass(K,low,L-1,u-max(0,f(m)-K)) for m in range(low,16) if max(0,f(m)-K)<=u),default=INF)
@lru_cache(None)
def qlarge_mark(t,K,u):
    s1=small(K+u);low=15-s1 if s1<7 else (1 if K<14 else 2)
    ss=small(2*K)
    dmin=min([f(m)-2*K for m in range(ss+1,15-ss)]+[10**9])
    z=0
    for marks in range(min(t,u//dmin)+1):
        uu=u-marks*dmin
        for L in range(2,(t-marks)//low+1):
            lm=leafmass(K,low,L,uu)
            if lm+marks>t:break
            U=min(L-2,t-lm-marks);A=t-lm-U-marks;C=L+U-1+marks
            z=max(z,L+U+marks+chaincount(A,C,ss)-1)
    return z
@lru_cache(None)
def pair_expect(t,J,s,K,best=False):
    if t<4:return F(0)
    minc=max(4,26-2*J-2*s,6-2*s)
    if minc>K:return F(0)
    def prob(unit):
        vals=[]
        for c0 in range(minc,K+1,2):
            mu=max(F(1),max(0,c0-s)*(w0+e(c0))-1+(w0 if unit else 0))
            vals.append(F(0) if mu>=c0 else ((c0-mu)/(c0-1))**(c0-1))
        return max(vals,default=F(0))
    a0=prob(True);a1=prob(False)
    old=(t-1)*a0+min(s,t-1)*max(F(0),a1-a0)
    if not best:return old
    if K<26:return min(old,J+2*s)
    p0=((26-max(F(1),26*w0-1+w0))/25)**25
    return min(old,p0*(t-1)+J+2*s)
@lru_cache(None)
def qbound(t,K,J,s,mark=False,expect=False,best=False):
    u=2*(J+s);s1=small(K+u)
    if s1==7:return min(t-1,qlarge_mark(t,K,u)) if mark else t-1
    sm=F(0)
    for m in range(1 if K<14 else 2,min(s1,t//2)+1):
        zz=max(0,f(m)-K);z2=max(0,f(t-m)-K)
        if zz+z2>u:continue
        if m==1:sm+=min(t,2*J//(14-K))
        else:
            x=min(t//m,u//zz) if zz else t//m
            if m==2 and expect:x=min(x,pair_expect(t,J,s,K,best))
            sm+=x
    lg=qlarge_old(t,K,u)
    if mark:lg=min(lg,qlarge_mark(t,K,u))
    return min(t-1,sm+lg)
@lru_cache(None)
def partmin(t,N,c):
    ex=t-N
    if ex>=14:return max(0,N-ex//14)*(14-c)
    return (N-1)*(14-c)+max(0,f(1+ex)-c)
@lru_cache(None)
def intercept(K,t,u,Q):
    d=e(K)-e(K+2)
    Q=int(Q)
    if K==4:
        a0=W(4)-d-g4;v1=(d-2*g4)/2;v2=g4/2;c0=2*(d+g4)
        vals=[W(4)-3*d]
        if Q>=2:vals.append(max(2*W(4)-4*(d+g4),2*W(4)-5*d))
        if Q>=3:
            L=math.lcm(a0.denominator,v1.denominator,v2.denominator,c0.denominator)
            a1,b1,b2,c1=[int(x*L) for x in [a0,v1,v2,c0]]
            vals.append(F(max(a1*i-c1-b1*max(0,partmin(t,i+1,4)-u)-b2*max(0,partmin(t,i+1,8)-u) for i in range(3,Q+1)),L))
        return max(vals)
    a0=W(K)-d;c0=2*d;v1=d/2
    L=math.lcm(a0.denominator,c0.denominator,v1.denominator)
    a1,c1,b1=[int(x*L) for x in [a0,c0,v1]]
    return F(max(a1*i-c1-b1*max(0,partmin(t,i+1,4)-u) for i in range(1,Q+1)),L)
@lru_cache(None)
def ref_K(t,K,J,s,mark=False,best=False):
    if K>=14:return W(K)*qbound(t,K,J,s,mark,True,best),F(0)
    Q=qbound(t,K,J,s,mark)
    if not Q:return F(0),F(0)
    A=intercept(K,t,2*(J+s),Q)
    d=e(K)-e(K+2)+(g4 if K==4 else F(0))
    z=(max(F(0),A+d*s)-max(F(0),A))/s if s else F(0)
    return max(F(0),A),z
@lru_cache(None)
def leaf_data(B,J,s):
    beta=F(2,B);coef0=max(F(0),F(2,14)-beta)
    L=lambda b:F(b+12,14*b-1)
    mu=lambda b,k:max(F(1),(b-k)*L(b))
    def lf(b,mm):return coef0*((b-mm)/(b-1))**(b-1)
    leaf=lambda b,k:lf(b,mu(b,k))
    theta=F(lo(min(lf(b,mu(b,0))-lf(b,mu(b,0)+1) for b in bs)),SCALE)
    assert theta>=0
    rr=lambda b,k:max(F(0),1-(b-k)*L(b))
    H={b:3*h[b]-(C4(b)-(F(1,2)-beta))-leaf(b,0)+theta*(1-w0*b/2-b*(L(b)-w0)) for b in bs}
    Q=lambda b,k:leaf(b,k)+theta*rr(b,k)-theta*k*(L(b)-w0)
    I=max(((Q(b,k)-Q(b,0))/k for b in bs if b>=max(4,D-2*J) for k in range(1,min(b,s)+1)),default=F(0))-theta*w0/2
    return H,I,theta
FB=list(range(18,62,2));HF={};DPF={}
def build_leaf_tables():
    for B in FB:
        HF[B]=[lo(leaf_data(B,0,0)[0][b]) for b in bs]
        DPF[B]=dp(HF[B],T)
@lru_cache(None)
def chi_table(K,variant,s,Jmax=21):
    P=coef(26,variant);ch=P['chi'][K]
    items=[(j,k,hi(ch(14-2*j,k))) for j in range(6) for k in range(min(s,14-2*j)+1) if j or k]
    tab=[[0 if j==0 and k==0 else -INF for k in range(2*s+1)] for j in range(Jmax+1)]
    for j in range(Jmax+1):
        for k in range(2*s+1):
            if j or k:tab[j][k]=max((tab[j-d][k-i]+x for d,i,x in items if d<=j and i<=k),default=-INF)
    return tab
@lru_cache(None)
def bal_K(K,t,J,s,variant):
    P=coef(26,variant)
    A=max(F(0),P['rho'][K]*t-P['C'][K])+F(chi_table(K,variant,s,max(21,J))[J][2*s],SCALE)
    if K>=14:A=W(K)*(A/W(K)).__floor__()
    return A,P['zs'].get(K,F(0))
@lru_cache(None)
def parts(B,t,J,s,stage):
    A=F(0);zs={}
    for K in range(4,B,2):
        cands=[ref_K(t,K,J,s,stage>=2,stage>=3)]
        if stage>=3 and K<=24:
            cands.append(bal_K(K,t,J,s,0))
            if K==16:cands.append(bal_K(K,t,J,s,1))
        aa,zz=min(cands,key=lambda pair:pair[0]+pair[1]*s)
        A+=aa;zs[K]=zz
    z=sum(zs.values());H,I,theta=leaf_data(B,J,s)
    return hi(F(1,2)-F(2,B)+theta+A+2*s*I),lo(nonunit(z)),hi(virtbonus(zs) if stage>=3 else virt(z))
def refine(rows,stage):
    counts=Counter();rem=[]
    for t,p,r,J,q in rows:
        s=p+q
        if t==15 and s==0 and r not in (None,2) and J<D-r:counts['complement']+=1;continue
        if t==16 and s==0 and r not in (None,2) and J==(D-r)//2:counts['minimal cap']+=1;continue
        if (t,p,J,q)==(15,1,0,0):counts['bead']+=1;continue
        fixed,n,j=fixed_data(t,r,J);rq=req(p,r)
        for B in [26,28,30,34,38,42,46,50,54,58,24,32,36,40,44,48,52,56,60,22,20,18]:
            hmin=DPF[B][n][j]+sum(HF[B][k] for k in fixed)
            A,eta,V=parts(B,t,J,s,stage)
            if hmin-A+eta*q-V*p>=rq:counts[B]+=1;break
        else:rem.append((t,p,r,J,q))
    return counts,rem
def main():
    checked,c,rows=coarse()
    print('coarse',checked,c,len(rows),flush=True)
    assert checked==23479535 and len(rows)==84563
    c,rows=coarse2(rows);print('nonunit',c,len(rows),flush=True)
    build_chain_tables();build_leaf_tables()
    for stage in [1,2]:
        c,rows=refine(rows,stage);print('refine',stage,c,len(rows),flush=True)
    c,rows=coarse2(rows,True);print('class bonus',c,len(rows),flush=True)
    c,rows=refine(rows,3);print('hybrid',c,len(rows),flush=True)
    # Actual target-star loss for the one subdivided entrance path.
    bonus=F(686,14625)
    rem=[];nclosed=0
    for t,p,r,J,q in rows:
        if p==0 and r==2 and q==1:
            fixed,n,j=fixed_data(t,r,J);rq=req(p,r)
            vals=[]
            for B in FB:
                A,eta,V=parts(B,t,J,q,3)
                vals.append(DPF[B][n][j]-A+eta*q-rq)
            for P,DP,Dtab in zip(Ps,DG,Ds):
                vals.append(DP[n][j]+Dtab[t]+lo(nonunit(P['E'])-P['slope2'])*q-rq)
            if max(vals)+lo(bonus)>=0:
                nclosed+=1;continue
        rem.append((t,p,r,J,q))
    print('root2 contraction',nclosed,'residual',len(rem),flush=True)
    print('RESIDUAL',len(rem),rem,flush=True)
    return rem
if __name__=='__main__':main()
