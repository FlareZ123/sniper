"""Exact scalar certificate for all high-cut nonbead final metric D8 cores.
Proof: ../im-results/degree-eight-highcut-series-complete-agent57.md.
Python standard library; use the pinned prior metric/mixed primitives.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, combinations
from nb_cap8_highcut_mixed_agent57 import A,M,R,TAU,C,D1,LAM,D7,P0,P4,G,CONST,ell,Pb,H8,DEGS
from nb_cap8_highcut_metric_agent57 import H4,H6,DLEAF,DLEAF8SMALL,D0,S,L,U,target,qmass,edge_profiles,linear_min,qlam

@lru_cache(None)
def chain_table(n,D,whole=False):
    # table[m][j] = max chain block count with exact mass m and <= j defect units
    states=[{} for _ in range(n+1)];states[0][(0,())]=0
    for m in range(n):
        for (j,suf),v in list(states[m].items()):
            for t in range(1,n-m+1):
                for k in ([0,D] if whole and j==0 else [0] if whole else range(D-j+1)):
                    T=t;K=k;ok=True
                    if T<=6 and T*(9-T)-2*K>16:continue
                    for tt,kk in reversed(suf):
                        T+=tt;K+=kk
                        if T>6:break
                        if T*(9-T)-2*K>16:ok=False;break
                    if not ok:continue
                    ns=suf+((t,k),) if t<=6 else ()
                    while sum(x for x,y in ns)>6:ns=ns[1:]
                    key=(j+k,ns);states[m+t][key]=max(states[m+t].get(key,-1),v+1)
    out=[[-1000]*(D+1) for _ in range(n+1)]
    for m in range(n+1):
        for (j,suf),v in states[m].items():
            for k in range(j,D+1):out[m][k]=max(out[m][k],v)
    return out

@lru_cache(None)
def qchain(n,D,whole=False):
    tab=chain_table(n,D,whole)
    leafmin=[next(t for t in range(2,9) if t*(9-t)-2*j<=8) for j in range(D+1)]
    lm=[[0]*(D+1)]
    for L0 in range(1,n//2+1):
        lm.append([min(lm[-1][j-k]+leafmin[k] for k in ([0,D] if whole and j==D else [0] if whole else range(j+1))) for j in range(D+1)])
    # Pack P chains with mass <=m and <=j units; empty chains allowed.
    cp=[[[0]*(D+1) for _ in range(n+1)]]
    for P in range(1,n):
        old=cp[-1];new=[]
        for m in range(n+1):
            new.append([max(old[m-t][j-k]+tab[t][k] for t in range(m+1) for k in range(j+1)) for j in range(D+1)])
        cp.append(new)
    q=0
    for L0 in range(2,n//2+1):
        for B in range(min(L0-2,n-2*L0)+1):
            P=L0+B-1
            for j in range(D+1):
                m=n-B-lm[L0][j]
                if m>=0:q=max(q,L0+B+cp[P][m][D-j]-1)
    return q

EPS=F(3,100);T=F(3,200)
g={d:G[d]+T*(1-C*F(d,2)-(d*(ell(d,8)-C) if d<8 else 0)) for d in DEGS}
co=CONST-T;ss=S-T*(F(1,2)-C)-EPS
TYPES=((4,4),(4,6),(4,8),(6,6),(6,8),(8,8))
EP={4:F(22,1000),6:F(25,1000),8:EPS}

def profiles():
    assert min(g.values())>0 and ss>0
    for n in range(2,11):
        for a in range(n+1):
            for b in range(n-a+1):
                z=n-a-b;m=2*a+3*b+4*z
                for s in range(max(1,m-n*(n-1)//2),m+1):
                    if target(a,b,z)>(F(3,2)+TAU)*(n-1)-TAU*m-(D0-EPS)*s:continue
                    yield a,b,z,s
    for s in range(1,int(-co//ss)+1):
        for a in range(int((-co-s*ss)//g[4])+1):
            for b in range(int((-co-s*ss-a*g[4])//g[6])+1):
                zmax=int((-co-s*ss-a*g[4]-b*g[6])//g[8])
                for z in range(max(0,11-a-b),zmax+1):yield a,b,z,s

def bound_type(a,b,z,s,es,base=10,lam=False):
    n=a+b+z;N=n-1;m=2*a+3*b+4*z
    ids,cts=es;i4,i6,i8=ids;m44,m46,m48,m66,m68,m88=cts
    ns=dict(zip(DEGS,(a,b,z)));inc=dict(zip(DEGS,ids));dirty=min(z,i8)
    if any(inc[d]>ns[d]*s for d in DEGS):return None
    b0=F(2,base)
    if n>=11:
        tmax=min(m88,3*z//2+b,z*(z-1)//2)
        H=(D1-LAM)*(m88-tmax)+LAM*max(F(0),4*(z-dirty)-F(3*m48+5*m68,2))
        leaf8=min(z*P4,z*P0+F(tmax,2)*(P4-P0))+DLEAF[8]*i8
    else:H=F(0);leaf8=z*F(8,9)**7+DLEAF8SMALL*i8
    leaf4=min(F(a),a*Pb(4)+DLEAF[4]*i4);leaf6=min(F(b),b*Pb(6)+DLEAF[6]*i6);leaf8=min(F(z),leaf8)
    leaf=(F(1,2)-b0)*leaf4+(F(1,3)-b0)*leaf6+(F(1,4)-b0)*leaf8
    # Two independent improvements, do not double count.
    fl={4:ell(4,8),6:ell(6,8),8:C if n>=11 else TAU}
    theta=min((F(2,d)-b0)*(((d-d*fl[d])/(d-1))**(d-1)-((d-d*fl[d]-1)/(d-1))**(d-1)) for d in DEGS if ns[d])
    floor=sum(ct*max(fl[d],fl[e]) for (d,e),ct in zip(TYPES,cts))
    load=max(F(0),N-floor-sum(F(inc[d],d) for d in DEGS))
    gain=theta*load
    if n>=11:
        hmax=(min(a,8)*(ell(4,8)-C)+min(b,8)*(ell(6,8)-C))/7
        hsum=max(F(0),m48*(ell(4,8)-C)+m68*(ell(6,8)-C)-dirty*8*max(ell(4,8)-C,ell(6,8)-C))
        gain=max(gain,(F(1,4)-b0)*max(0,F(31,35)-hmax)**6*hsum)
    leaf-=gain
    maxj={d:min(s,d,inc[d]) for d in DEGS}
    Delta=max(n-1-d+maxj[d] for d in DEGS if ns[d]);gap=n-2*Delta
    def spec(d,e,nonunit=False):
        if gap<=0:return None
        jmax=min(maxj[d]+maxj[e],inc[d] if d==e else inc[d]+inc[e])
        ksum=2*(n-1)-d-e+jmax
        if ksum<0:return None
        return F(2,n)+F(ksum+(2 if nonunit else 0),n*gap)
    vs=[]
    for (d,e),ct in zip(TYPES,cts):
        if not ct:continue
        l=ell(d,e);u=U(n,min(d-maxj[d],e-maxj[e],8-s)-1)
        sp=spec(d,e)
        if sp is not None:u=min(u,sp)
        if d==8 and n>=11:
            c=1-u-D7;vs.append((c,l*ct+H,u*ct,(u-TAU)*H-c*TAU*ct))
        else:vs.append((1+TAU-l-u,l*ct,u*ct,(l*u-TAU)*ct))
    if not m88 and H>0:return None
    dmin=4 if i4 else 6 if i6 else 8
    umax=U(n,dmin-s,2)
    if gap>0:
        rmax=F(2,n)+F(2*Delta+2,n*gap)
        umax=min(umax,rmax/(rmax+2))
    ep=EP[dmin] if s==1 else EPS
    rs=linear_min(N,vs+[(F(0),F(0),s*umax,(D0-ep)*s)])
    if rs is None:return None
    q=min(qmass(a,b,z,s),max(0,n-3),max(0,(6*n-69+21*(a+b+min(s,dirty)))//13))
    if lam:q=min(q,qlam(a,b,z,s,8),qchain(n,2*a+b+s,s==1 and ((a==1 and b==0 and i4==1) or (a==0 and b==1 and i6==1))))
    forest=N*b0+leaf+F(q,20)
    for K in range(10,base,2):forest+=(F(2,K)-F(2,K+2))*qlam(a,b,z,s,K)
    return (1+TAU)*N-TAU*m+forest-rs

def special_profiles(a,b,z,es):
    # One nonunit, at most one deficient vertex; label both nonunit endpoints.
    ids,cts=es; assert a+b<=1 and sum(ids)==2
    d=4 if a else 6 if b else 8
    if a+b:
        hit=ids[0]+ids[1];assert hit<=1
        degs=[d,8] if hit else [d,8,8];dirty=[1,1] if hit else [0,1,1]
    else:degs=[8,8];dirty=[1,1]
    nc=a+b+z-len(degs);k=len(degs);pairs=list(combinations(range(k),2))
    for bits in product((0,1),repeat=len(pairs)):
        unit=[(i,j,1) for (i,j),q in zip(pairs,bits) if q]
        sc=[degs[i]-dirty[i]-sum(i in (u,v) for u,v,c in unit) for i in range(k)]
        if any(t<0 or t>nc for t in sc):continue
        rem=8*nc-sum(sc)
        if rem<0 or rem%2 or rem//2>nc*(nc-1)//2:continue
        unit += [(i,k,c) for i,c in enumerate(sc) if c]+[(k,k,rem//2)]
        typ=[0]*6;dd=degs+[8]
        for i,j,c in unit:typ[TYPES.index(tuple(sorted((dd[i],dd[j]))))]+=c
        if tuple(typ)!=cts:continue
        yield tuple(degs),tuple(dirty),nc,tuple(unit)

def phi(d,x):return ((d-max(F(1),x))/(d-1))**(d-1)
def floor2(d,e,j,k,g,parallel):
    a=d-j+j*g;b=e-k+k*g;c=1+g*parallel;x=a-c;y=b-c
    assert x>=0 and y>=0
    return 1/(c+(x*y/(x+y) if x+y else 0))

def interval_bound(a,b,z,es,sp,lo,hi,base):
    n=a+b+z;N=n-1;m=2*a+3*b+4*z
    ids,cts=es;i4,i6,i8=ids;m44,m46,m48,m66,m68,m88=cts
    degs,dirty,nc,edges=sp;k=len(degs);dd=degs+(8,);jj=dirty+(0,)
    dmin=min(d for d,j in zip(degs,dirty) if j);eps=EP[dmin]
    rmin=F(dmin+4,7*dmin-8);wmin=rmin*lo/(1+rmin*lo)
    Lmax=1/lo if lo else None;basecut=F(2,base)
    d8=sum(d==8 and j for d,j in zip(degs,dirty))
    tmax=min(m88,3*z//2+b,z*(z-1)//2) if n>=11 else m88
    H=(D1-LAM)*(m88-tmax)+LAM*max(F(0),4*(z-d8)-F(3*m48+5*m68,2)) if n>=11 else F(0)
    Delta=max(n-1-d+j for d,j in zip(dd,jj));gap=n-2*Delta
    vals=[];mu=[wmin*j for j in dirty];extra=F(0);shift=F(0);cc=0
    baseline=C if n>=11 else TAU
    for i,j,c in edges:
        if not c:continue
        d,e=dd[i],dd[j];p,q=jj[i],jj[j]
        l=max(floor2(d,e,p,q,hi,int(i!=j and p and q)),ell(d,e))
        if d==e==8 and (i==k)!=(j==k) and n>=11:l=max(l,C)
        alt=min(d-p,e-q,7)-1;u=U(n,alt)
        if Lmax is not None:
            pp=min(d,e)-1;ll=L(n,pp)+Lmax;u=min(u,ll/(ll+pp*pp))
        if gap>0:u=min(u,F(2,n)+F(2*(n-1)-d-e+p+q,n*gap))
        if l>u:return None
        vals.append((i,j,c,l,u))
        if i<k:mu[i]+=c*l
        if j<k:mu[j]+=c*l
        if j==k and i<k:
            delta=max(F(0),l-baseline);extra+=c*delta;shift+=delta
        if i==j==k:cc=c
    leaf=sum((F(2,d)-basecut)*phi(d,x) for d,x in zip(degs,mu))
    if n>=11:
        tcc=min(cc,tmax);lb=min(nc*P4,nc*P0+F(tcc,2)*(P4-P0))
        leaf+=(F(1,4)-basecut)*(lb-max(F(0),F(31,35)-shift/7)**6*extra)
    else:leaf+=(F(1,4)-basecut)*(nc*F(8,9)**7-max(F(0),F(8,9)-shift/7)**6*extra)
    # Oriented gain after strengthened baselines (no double count).
    maxmu=[max(F(1),x) for x in mu]+([8*baseline+shift] if nc else [])
    maxd=list(degs)+([8] if nc else [])
    theta=min((F(2,d)-basecut)*(phi(d,x)-phi(d,x+1)) if x+1<=d else F(0) for d,x in zip(maxd,maxmu))
    floor=wmin+sum(c*(baseline if i==j==k else l) for i,j,c,l,u in vals)
    load=max(F(0),N-floor-sum(max(F(0),1-x) for x in mu));leaf-=theta*load
    rmax=F(L(n,dmin-1),(dmin-1)**2)
    if gap>0:
        p,q=[d for d,j in zip(degs,dirty) if j];rmax=min(rmax,F(2,n)+F(2*(n-1)-p-q+4,n*gap))
    wmax=rmax*hi/(1+rmax*hi)
    if wmin>wmax:return None
    v1=[];v2=[];ordinary=[]
    for i,j,c,l,u in vals:
        d,e=dd[i],dd[j]
        if i==j==k and n>=11:
            hh=max(F(0),H-D7*(m88-c));slope=1-u-D7
            v1.append((slope,max(c*l,c*TAU+hh),c*u,(u-TAU)*hh-slope*TAU*c))
        else:v1.append((1+TAU-l-u,c*l,c*u,(l*u-TAU)*c))
        if d==e==8:ordinary.append((c,l,u))
        else:v2.append((1+TAU-l-u,c*l,c*u,(l*u-TAU)*c))
    if ordinary:
        u=max(u for c,l,u in ordinary);slope=1-u-D7 if n>=11 else 1-u
        v2.append((slope,max(sum(c*l for c,l,u in ordinary),TAU*m88+H),sum(c*u for c,l,u in ordinary),(u-TAU)*H-slope*TAU*m88))
    both=(F(0),wmin,wmax,D0-eps)
    rr1=linear_min(N,v1+[both]);rr2=linear_min(N,v2+[both])
    if rr1 is None or rr2 is None:return None
    rs=max(rr1,rr2)
    q8=min(qmass(a,b,z,1),max(0,n-3),max(0,(6*n-69+21*(a+b+min(1,d8)))//13),qlam(a,b,z,1,8),qchain(n,2*a+b+1,bool((a and i4) or (b and i6))))
    forest=N*basecut+leaf+F(q8,20)
    for K in range(10,base,2):forest+=(F(2,K)-F(2,K+2))*qlam(a,b,z,1,K)
    return (1+TAU)*N-TAU*m+forest-rs

def refine(p,bins=32):
    a,b,z,s=p;assert s==1 and a+b<=1
    worst=None;res=[];checks=0
    for es in edge_profiles(*p):
        v=bound_type(*p,es)
        if v is None or v<target(a,b,z):continue
        vs=[v]+[bound_type(*p,es,base=B,lam=True) for B in (10,12,14,16,18)]
        if any(x is None for x in vs) or min(vs)<target(a,b,z):continue
        for sp in special_profiles(a,b,z,es):
            for i in range(bins):
                lo=F(4*i,9*bins);hi=F(4*(i+1),9*bins)
                u=[interval_bound(a,b,z,es,sp,lo,hi,B) for B in (10,12,14,16,18)]
                checks+=1
                if any(v is None for v in u):continue
                m=target(a,b,z)-min(u)
                if worst is None or m<worst:worst=m
                if m<=0:res.append((es,sp,i,m))
    assert checks==64
    print(p,'checks',checks,'worst',worst,'bad intervals',len(res),flush=True)
    return res

def inverse(n,edges,root):
    vs=[i for i in range(n) if i!=root];ix={v:i for i,v in enumerate(vs)};m=n-1
    mat=[[F(0) for _ in range(m)]+[F(i==j) for j in range(m)] for i in range(m)]
    for u,v in edges:
        if u!=root:mat[ix[u]][ix[u]]+=1
        if v!=root:mat[ix[v]][ix[v]]+=1
        if u!=root and v!=root:mat[ix[u]][ix[v]]-=1;mat[ix[v]][ix[u]]-=1
    for i in range(m):
        p=next(j for j in range(i,m) if mat[j][i]);mat[i],mat[p]=mat[p],mat[i];d=mat[i][i];mat[i]=[x/d for x in mat[i]]
        for j in range(m):
            if j!=i:
                d=mat[j][i];mat[j]=[x-d*y for x,y in zip(mat[j],mat[i])]
    return [[F(0) if u==root or v==root else mat[ix[u]][m+ix[v]] for v in range(n)] for u in range(n)]

def coeff(n,missing,eps=EPS):
    edges=[e for e in combinations(range(n),2) if e not in set(missing)]
    P=inverse(n,edges,1);r=P[0][0];q=[P[v][0] for v in range(n)];m=len(edges)+1;g=m-n+1
    def val(t):
        u=lambda v,w:P[v][w]-t*q[v]*q[w]
        re=lambda v,w:u(v,v)+u(w,w)-2*u(v,w)
        ww=r*t;rv=r*(1-ww)
        grad=sum((u(v,v)-u(w,w))**2 for v,w in edges)+r*r*t*(1-r*t)
        uni=sum(F(1,2)-F(3,2)*(1-re(v,w))**2 for v,w in edges)
        vir=(F(1,4)-ww/2)*rv+(F(3,4)+1-TAU)*ww-(1-TAU)
        return target(0,0,n)-2*m+3*g+uni-F(3,2)*grad+vir+D0-eps
    f0,f1,f2=map(val,(F(0),F(1),F(2)));c2=(f2-2*f1+f0)/2;c1=f1-f0-c2
    tmax=F(4,9)/(1+F(4,9)*r)
    bs=[f0,f0+c1*tmax/2,f0+c1*tmax+c2*tmax*tmax]
    print(n,'r',r,'coeff',(f0,c1,c2),'Bernstein',bs,flush=True)
    return bs

def class_checks():
    B0=1-TAU;c=3-3*R;r=F(2,7);ep=F(1,100)
    H0=3-F(23,18)-3*R+F(11388337,26309700)+F(7,558)-r/4+D0-ep
    H1=-F(145,126)*r+F(135,791)+r*(r+1)/4;H2=-r*r/14
    assert (H0,H1,H2)==(-F(2738417,276251850),-F(6607,99666),-F(2,343))
    assert min(-H1,-H2)>0 and H0+H1/F(5,2)+H2/F(5,2)**2>-F(1,25)
    lower=lambda k:(k-1)*(B0-c+F(3,16))-k*(D0-ep)+F(5,7)*(B0-F(4,5*k))
    assert lower(3)>F(3,25) and B0-c+F(3,16)-D0+ep>F(1,25)
    charge=lambda T,x,d,e:B0*(1-x/T)-(T-x)/T**2+(T-x-1)*(1-F(2,d))*x/T-D0+e
    expected={4:F(21717328327,98510225773500),6:F(755040425299,1681211456573400),8:F(9149219311,22480310010150)}
    for d,e in EP.items():
        x=F(d+4,7*d-8);T=2+r+x
        margin=charge(T,r,8,ep)+charge(T,x,d,e)-(c-1/T)+H0+H1/T+H2/T**2
        assert margin==expected[d] and margin>0
        print('one-bead class',d,'margin',margin)

def main():
    class_checks()
    bad=[];ct=ec=inf=0;min1=None
    for p in profiles():
        ct+=1;vals=[]
        for es in edge_profiles(*p):
            ec+=1;v=bound_type(*p,es)
            if v is not None:vals.append(v)
        if not vals:inf+=1;continue
        m=target(*p[:3])-max(vals)
        if m<=0:bad.append(p)
        elif min1 is None or m<min1:min1=m
    assert (ct,ec,inf,len(bad))==(3643,55959,71,86)
    assert min1==F(310626838551900520741999871,360348376524022643097600000000)
    print('stage 1',ct,ec,inf,len(bad),'min positive',min1,flush=True)
    rem=[];min2=None
    for p in bad:
        worst=None
        for es in edge_profiles(*p):
            v=bound_type(*p,es)
            if v is None or v<target(*p[:3]):continue
            vs=[v]+[bound_type(*p,es,base=B,lam=True) for B in (10,12,14,16,18)]
            if any(x is None for x in vs):continue
            m=target(*p[:3])-min(vs)
            if worst is None or m<worst:worst=m
        if worst is not None:
            if worst<=0:rem.append(p)
            elif min2 is None or worst<min2:min2=worst
    assert rem==[(0,0,9,1),(0,0,10,1),(0,1,9,1),(0,0,11,1)]+[(1,0,z,1) for z in range(23,29)]
    assert min2==F(4161295528892518943,33316218616499804916000)
    print('stage 2 residuals',rem,'min positive',min2,flush=True)
    for p in rem[2:]:assert not refine(p,32)
    # n=9 canonical bead is handled by class compensation, not local positivity.
    for missing in [[(0,1),(0,2),(1,3),(4,5),(6,7),(8,9)],[(0,2),(0,3),(1,4),(1,5),(6,7),(8,9)]]:
        assert min(coeff(10,missing))>0
    print('PASS: all nonbead high-cut final cores, all virtual lengths; canonical bead class compensation')
if __name__=='__main__':main()
