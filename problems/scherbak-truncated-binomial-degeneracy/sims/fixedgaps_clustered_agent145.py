#!/usr/bin/env python3
"""Multi-root disk Rouché extension of finite-beta ODE bounds."""
from fixedgaps_ode_agent145 import *
def moment_upper(Q,j,eta):
    """Exact upward-rounded upper bound for E[V^j exp(eta V)]."""
    assert Q>=2 and j>=0 and eta>=0
    H=2**80
    t=F(factorial(j)*Q**j,1)
    for k in range(j):t/=Q+k
    t=(t.numerator*H+t.denominator-1)//t.denominator
    s=0;k=0
    while True:
        ratio=eta*Q*F(j+k+1,(k+1)*(Q+j+k))
        if eta*Q<=F(k+1,2) and t*10**15<H:
            return F(s+2*t,H)
        s+=t;t=(t*ratio.numerator+ratio.denominator-1)//ratio.denominator;k+=1
        assert k<20000

RADIUS_LIST=sorted(set(RADII+[F(i,100) for i in range(1,51)]))

def clustered_disks(L,M,A,qlo,qhi=None):
    k,terms=centered_terms(L,M,A,qlo,qhi); n=len(k)-1
    rr=np.roots([float(x/k[-1]) for x in k[::-1]])
    pts=[(F(round(w.real*10**6),10**6),F(round(w.imag*10**6),10**6)) for w in rr]
    cache={}
    for threshold in map(F,('0','0.03','0.06','0.10','0.15','0.22','0.30','0.40','0.55')):
        groups=[]
        for p in pts:
            close=[g for g in groups if any((p[0]-v[0])**2+(p[1]-v[1])**2<=threshold**2 for v in g)]
            groups=[g for g in groups if g not in close]+[[p]+[v for g in close for v in g]]
        centers=[]
        for group in groups:
            m=len(group); z=(sum(p[0] for p in group)/m,sum(p[1] for p in group)/m)
            if abs(z[1])<F(1,100000): z=(z[0],F(0))
            centers.append((z,m))
        if len(set(z for z,m in centers))!=len(centers):continue
        out=[]
        for z,m in centers:
            if z not in cache:
                ts=[norms(val([k[j]*comb(j,i) for j in range(i,n+1)],z)) for i in range(n+1)]
                pt=perturb_taylor(terms,z,n)
                cache[z]=(ts,pt)
            ts,pt=cache[z]
            for r in RADIUS_LIST:
                if any(norms((z[0]-v[0],z[1]-v[1]))[0]<=r for v,s in centers if v!=z):continue
                if any(norms((z[0]-v[0],z[1]-v[1]))[0]<=r+s for v,s,_,_,_ in out):continue
                # Single real-root disks can be excluded by conjugation; all other disks will be checked against J.
                margin=ts[m][0]*r**m-sum(ts[i][1]*r**i for i in range(n+1) if i!=m)-bound(pt,r)
                if margin>0:
                    out.append((z,r,norms(z)[1]+r,margin,m));break
            else:break
        if len(out)==len(centers):
            assert sum(t[4] for t in out)==n
            assert all(norms((z[0]-v[0],z[1]-v[1]))[0]>r+s for i,(z,r,*_) in enumerate(out) for v,s,*_ in out[:i])
            return out,None
    return None,('clustered-disk',qlo,qhi,pts)


def joint_cluster(L,M,A,qlo,qhi=None):
    ds,err=clustered_disks(L,M,A,qlo,qhi)
    if ds is None:return False,err
    g0=[F(1)]*L;d0=[F(L-i) for i in range(L)]
    gp,_=blocks(L,M,A,qlo);dp=[(L-i)*gp[i] for i in range(L)]
    Qmin=qlo+L+1;mins=None
    for z,r,Z,margin,m in ds:
        if z[1]==0 and m==1:continue
        R=max(F(0),z[0]+r)
        D=norms((1-z[0],-z[1]))[0]-r;Dplus=norms((1-z[0],-z[1]))[1]+r
        if R>=1 or Z>=2 or D<=F(1,Qmin) or D<=2*Z/A:return False,('domain',qlo,qhi,z,r,Z,R,D)
        bm=tightened_moments(A,Qmin,Z,R,D)
        if bm is None:return False,('moments',qlo,qhi,z,r,Z,R)
        u=Z/Qmin+Z*Z/A
        E0=(Z/(Qmin*D)+u*bm[1])/(D-F(1,Qmin))
        E1=(E0+2*Z/(A*D**2)+u*bm[2])/(D-2*Z/A)
        EG=bound(sub(gp,g0),Z);ED=bound(sub(dp,d0),Z)
        G=min(bound(gp,Z),norms(val(g0,z))[1]+r*bound(deriv(g0),Z)+EG)
        AD=min(bound(dp,Z),norms(val(d0,z))[1]+r*bound(deriv(d0),Z)+ED)
        eT=sum((L-i)*(gp[i]-gp[i-1])*Z**i for i in range(1,L))
        lower=(L-eT)/Dplus**2 if eT<L else F(0)
        gap=lower-AD*E0-G*Z*E1
        if gap<=0:return False,('J',qlo,qhi,z,m,float(r),float(lower),float(AD*E0+G*Z*E1),float(E0),float(E1))
        if mins is None or gap<mins:mins=gap
    return True,(mins,min(t[3] for t in ds),sum(t[4]>1 for t in ds))


def fixed_cluster(L,M,A,q):
    ds,err=clustered_disks(L,M,A,q,q)
    if ds is None:return False,err
    g,h=blocks(L,M,None,q);gp,hp=blocks(L,M,A,q)
    d=[(L-i)*g[i] for i in range(L)];dp=[(L-i)*gp[i] for i in range(L)]
    Q=q+L+1;mins=None
    for z,r,Z,margin,m in ds:
        if z[1]==0 and m==1:continue
        R=max(F(0),z[0]+r)
        if Z>=2:return False,('domain',q,z,r,Z,R)
        eta=R+Z*Z*Q/(2*A)
        g_eta=global_eta(Z,R)
        if g_eta is not None:eta=min(eta,g_eta)
        E0=Z*Z*moment_upper(Q,2,eta)/(2*A)
        E1=Z*Z*moment_upper(Q,3,eta)/(2*A)+Z*moment_upper(Q,2,eta)/A
        M0,M1,M2=[moment_upper(Q,j,R) for j in range(3)]
        EG=bound(sub(gp,g),Z)+r*bound(deriv(g),Z)
        ED=bound(sub(dp,d),Z)+r*bound(deriv(d),Z)
        ga=norms(val(g,z))[1];da=norms(val(d,z))[1]
        f,df,serr,N=f_series(Q,z,Z)
        J=add(mul(val(d,z),f),mul(val(g,z),df))
        lower=norms(J)[0]-(da+ga)*serr
        err=(da+ED)*(E0+r*M1)+(ga+EG)*(Z*E1+r*(M1+Z*M2))+ED*M0+EG*Z*M1
        gap=lower-err
        if gap<=0:return False,('Jfixed',q,z,m,float(r),float(lower),float(err),float(E0),float(E1))
        if mins is None or gap<mins:mins=gap
    return True,(mins,min(t[3] for t in ds),sum(t[4]>1 for t in ds))


def certify(L,M,A,q0):
    out=[];attempts=0
    ok,x=joint_cluster(L,M,A,q0)
    if not ok:return None,('joint',q0,x)
    out.append((q0,None,'ode',x))
    def go(lo,hi):
        nonlocal attempts
        attempts+=1
        ok,y=joint_cluster(L,M,A,lo,hi)
        if ok:out.append((lo,hi,'ode',y));return None
        if lo==hi:
            ok,y=fixed_cluster(L,M,A,lo)
            if not ok:return ('fixed',lo,y)
            out.append((lo,hi,'beta',y));return None
        m=(lo+hi)//2
        e=go(lo,m)
        if e:return e
        return go(m+1,hi)
    e=go(M+1,q0-1)
    if e:return None,e
    out.sort(key=lambda t:t[0]);last=M
    for lo,hi,kind,x in out:
        assert lo==last+1
        if hi is not None:last=hi
    assert out[-1][1] is None
    ms=min(x[0] for _,_,_,x in out if x[0] is not None)
    md=min(x[1] for _,_,_,x in out)
    return out,{'intervals':len(out),'ode_intervals':sum(t[2]=='ode' for t in out),'beta_boxes':sum(t[2]=='beta' for t in out),'attempts':attempts,'min_J':float(ms),'min_disk':float(md),'multi_root_disks':sum(t[3][2] for t in out)}

if __name__=='__main__':
 L,M,A,q0=map(int,sys.argv[1:]);assert L>=1 and M>=2 and A>=10 and q0>M+1
 result,info=certify(L,M,A,q0)
 if result is None:print('FAIL',L,M,A,q0,info,flush=True);sys.exit(1)
 print('PASS',L,M,A,q0,info,flush=True)
 print('intervals',[(lo,hi,kind) for lo,hi,kind,_ in result],flush=True)
