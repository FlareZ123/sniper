"""Independent compact mixed-slice relaxation for KG(15,6).
No global graphical-cut histogram or pivot constraint is required in this model.
Local bounds and rational certificate evaluator from kg7_local.
"""
from kg7_local import *
from math import ceil
F=2003;N=5005;alpha=2002;v=14;Q0=Q(9,35)
BETA={m:Q(a,10000)for m,a in BETA4.items()}
INTERVALS=[(22,50),(51,100),(101,124),(125,250),(251,400),(401,600),(601,800),(801,1000),(1001,1201)]
assert [t for a,b in INTERVALS for t in range(a,b+1)]==list(range(22,1202))

@lru_cache(None)
def mixedpoly(a,b):
    w=[C(a,j)*C(14-a,b-j)for j in range(min(a,b)+1)]
    out=[]
    for i in range(len(w)):
        h=[Q(C(j,i))for j in range(len(w))]
        for p in out:
            s=sum(x*y*z for x,y,z in zip(h,p,w))/sum(x*x*y for x,y in zip(p,w))
            h=[x-s*y for x,y in zip(h,p)]
        out.append(h)
    return out

@lru_cache(None)
def cap_cross(r,s):
    if not r or not s:return 0
    tests=[]
    for R,S,a,b in [(r,s,6,5),(s,r,5,6)]:
        ls=[]
        for u in range(a,15):
            l=1 if u==a else C(u-1,a)+1
            if l>R:break
            ls.append((l,C(R,l)*C(14-u,b)))
        tests.append((S,ls))
    lo=0;hi=min(r*s,56*r,84*s,35*r,35*s)
    while lo<hi:
        e=(lo+hi+1)//2;ok=True
        for S,ls in tests:
            q,h=divmod(e,S)
            if any(S*C(q,l)+h*C(q,l-1)>cap for l,cap in ls):ok=False;break
        if ok:lo=e
        else:hi=e-1
    return lo

@lru_cache(None)
def invshadow(v,u,l,t):
    if u<l:return C(v,u)
    a,b=0,C(v,u)
    while a<b:
        c=(a+b+1)//2
        if shadow(c,v,u,l)<=t:a=c
        else:b=c-1
    return a

def lower_hull(pts):
    out=[]
    for p in pts:
        while len(out)>1 and (out[-1][1]-out[-2][1])*(p[0]-out[-1][0])>=(p[1]-out[-1][1])*(out[-1][0]-out[-2][0]):out.pop()
        out.append(p)
    return out

@lru_cache(None)
def omit_cap(r):
    n=15-r;d=C(n-6,6);b=C(n-7,5)
    return int(C(n,6)*(b+sparse(42,n))/(b+d))

@lru_cache(None)
def tailcap(R,S,common,maxdegree,q):
    # Family of h selected vertices with pairwise neighborhood intersection <=common.
    # Exact convex pair-count inequality bounds both their number and excess degree.
    nmax=0;exmax=0;summax=0
    for h in range(1,R+1):
        if q>min(S,maxdegree) or minpairs(h*q,S)>common*C(h,2):continue
        nmax=h
        lo=h*q;hi=h*min(S,maxdegree)
        while lo<hi:
            mid=(lo+hi+1)//2
            if minpairs(mid,S)<=common*C(h,2):lo=mid
            else:hi=mid-1
        exmax=max(exmax,lo-q*h);summax=max(summax,lo)
    return nmax,exmax,summax

def global_model(lo,hi):
    P=LP();T=P.var(Q(lo,F),Q(hi,F));T2=P.var(Q(lo*lo,F),Q(hi*hi,F))
    P.row([(T2,1),(T,-(lo+hi))],-Q(lo*hi,F))
    for a in range(lo,hi+1,max(1,(hi-lo)//24)):P.row([(T2,-1),(T,2*a)],Q(a*a,F))
    P.row([(T2,-1),(T,2*hi)],Q(hi*hi,F))
    J=[P.var(0,min(F-1,C(6,j)*C(9,6-j)))for j in range(6)]
    K=[P.var(0,min(41,C(6,j)*C(9,6-j)))for j in range(6)]
    E=P.var(0,5);I=P.var(0,1)
    P.row([(E,-2),(J[0],1)],0,True);P.row([(J[0],1),(K[0],-1)],0,True)
    P.row([(E,2),(I,5)],Q(20005,F))
    P.row([(i,1)for i in J],F-1,True)
    for i,j in zip(K,J):P.row([(i,1),(j,-1)])
    H=hk(15,6);W=[P.var(0,1)for _ in range(7)]
    for l in range(7):
        P.row([(W[l],Q(N,C(15,l)-C(15,l-1)))]+[(i,-a)for i,a in zip(J,H[l])],1,True)
        if l:P.row([(i,-a)for i,a in zip(K,H[l])],1)
    P.row([(i,1)for i in W],1,True);P.bounds[W[0]]=(Q(F,N),Q(F,N))
    # Sorted first-harmonic coordinate gaps; upper prefix bounds by exact hypergeometric tails.
    B=(Q(3*F,5)-lo)/(N*Q0);A=(Q(2*F,5)-(F-omit_cap(1)))/(N*Q0)
    U=[]
    for m in range(1,15):
        left=F;total=0
        for j in range(min(6,m),-1,-1):
            h=min(left,C(m,j)*C(15-m,6-j));left-=h;total+=j*h
        u=min((total-Q(6*F*m,15))/(N*Q0),m*B,(15-m)*A)
        if m>=12:
            r=15-m;u=min(u,(omit_cap(r)-Q(F*(15-6*r),15))/(N*Q0))
        U.append(u)
    g=[P.var(0,A+B)for _ in range(14)]
    for m,u in enumerate(U,1):P.row([(i,Q(min(l,m))-Q(l*m,15))for l,i in enumerate(g,1)],u)
    P.row([(W[1],Q(F,N)/Q0)]+[(i,-u)for i,u in zip(g,U)])
    P.row([(i,l*(15-l))for l,i in enumerate(g,1)]+[(W[j],-Q(F,N)*j*(16-j)/Q0)for j in range(1,7)])
    P.row([(T,1)]+[(i,Q(N,F)*Q0*Q(15-l,15))for l,i in enumerate(g,1)],Q(3,5),True)
    # Two-slice pair distributions, including diagonals in TT and SS.
    AA=[];BB=[];CC=[]
    for a,b in [(6,6),(5,5),(6,5)]:
        x=[];y=[]
        for j in range(min(a,b)+1):
            val=C(a,j)*C(14-a,b-j);rev=C(b,j)*C(14-b,a-j)
            i=P.var(0,min(F,val));h=P.var(0,min(42,val));x.append(i);y.append(h)
            P.row([(h,1),(i,-1)])
            if a==6:P.row([(i,1),(T,-val)])
            if b==5:P.row([(i,1),(T,rev)],rev)
        if a==b:
            P.row([(x[-1],1),(T,-1 if a==6 else 1)],0 if a==6 else 1,True)
            P.row([(x[-1],1),(y[-1],-1)],0,True)
        AA.append(x);BB.append(y)
    A0,B0,C0=AA;Ap,Bp,Cp=BB
    P.row([(i,1)for i in A0]+[(T2,-1)],0,True)
    P.row([(i,1)for i in B0]+[(T,2*F),(T2,-1)],F,True)
    P.row([(i,1)for i in C0]+[(T,-F),(T2,1)],0,True)
    P.row([(A0[0],1),(Ap[0],-1)],0,True);P.row([(C0[0],1),(Cp[0],-1)],0,True)
    for j in range(6):
        for X,A,B,Cx in [(J,A0,B0,C0),(K,Ap,Bp,Cp)]:
            P.row([(X[j],1),(A[j],-1),(Cx[j],-2)]+([(B[j-1],-1)]if j else []),0,True)
    for A,B,Cx in [(A0,B0,C0),(Ap,Bp,Cp)]:
        for l in range(1,6):
            ha=mixedpoly(6,6)[l];hb=mixedpoly(5,5)[l];hc=mixedpoly(6,5)[l];scale=ha[-1]
            P.row([(i,-x/scale)for i,x in zip(A,ha)]);P.row([(i,-x/scale)for i,x in zip(B,hb)])
            for k in range(-48,49):
                if k==0:continue
                y=Q(k,8)
                P.row([(i,-x/scale)for i,x in zip(A,ha)]+[(i,-y*y*x/scale)for i,x in zip(B,hb)]+[(i,-2*y*x/scale)for i,x in zip(Cx,hc)])
        h=mixedpoly(6,6)[6];P.row([(i,-x/h[-1])for i,x in zip(A,h)])
    # Star complement and two-slice capacities.
    D=[];SD=[];TD=[]
    for j in range(6):
        w=C(5,j)*C(9,5-j);u=C(6,j)*C(8,5-j);v=C(5,j)*C(9,6-j)
        dd=P.var(0,w);sd=P.var(0,w);td=P.var(0,u);D.append(dd);SD.append(sd);TD.append(td)
        P.row([(dd,1),(B0[j],-1),(T,-2*w)],-Q(F+1,F)*w,True)
        P.row([(sd,1),(B0[j],1),(T,w)],w,True)
        P.row([(td,1),(C0[j],1),(T,-u)],0,True)
        P.row([(dd,1),(T,-w)],-Q(w,F));P.row([(sd,1),(T,-w)],-Q(w,F));P.row([(td,1),(T,-v)],-Q(v,F))
    for j in range(3,6):
        vals=[invshadow(14,j+2,5,t-1)for t in range(lo,hi+1)];a=Q(vals[-1]-vals[0],max(1,hi-lo));b=max(Q(x)-a*t for t,x in zip(range(lo,hi+1),vals));k=C(12-j,6)*C(6,j)
        P.row([(A0[j],1),(Ap[j],-1),(T,-k*a)],Q(k,F)*b)
    # Component composition and exact local packing costs.
    comps={};UE={};VE={};PK={};Bs=defaultdict(list);Es=defaultdict(list)
    for r in range(43):
        for s in range(43-r):
            m=r+s
            if not m or (not r and s>1):continue
            lower=max(m-1,(84*m-3003)//2+1);upper=min(m*m//4,int(Q(m,2)*sparse(m)))
            hh=min(r*r//4,int(Q(r,2)*sparse(r,14)))if r else 0;zz=cap_cross(r,s)
            if hh+zz<lower or (m>1 and zz<s):continue
            if r==1 and s>35:continue
            i=P.var(0,Q(1,m));u=P.var(0,Q(hh,m));z=P.var(0,Q(zz,m));p=P.var(0,Q(N,F));comps[r,s]=i;UE[r,s]=u;VE[r,s]=z;PK[r,s]=p;Bs[m].append(i);Es[m].extend([u,z])
            P.row([(u,1),(i,-hh)]);P.row([(z,1),(i,-zz)]);P.row([(i,lower),(u,-1),(z,-1)]);P.row([(u,1),(z,1),(i,-upper)])
            if m>1:P.row([(i,s),(z,-1)])
            if m==1:P.row([(p,-1),(i,2)])
            else:
                P.row([(p,-1),(i,BETA[m]*m),(u,Q(1,5)),(z,Q(1,5))])
                P.row([(p,-1),(i,2*m),(u,-Q(1,42)),(z,-Q(1,42))])
                P.row([(p,-1),(i,Q(N,462))])
                if r==1 or (r==2 and s==0):
                    d=m-1;cost=2+Q(4,3)*(shadow(d,9,3,1)+d)+Q(7,6)*shadow(d,9,3,2)
                    P.row([(p,-1),(i,cost)])
    P.row([(i,1)for i in PK.values()],Q(N,F))
    P.row([(i,r)for (r,s),i in comps.items()]+[(T,-1)],0,True)
    P.row([(i,s)for (r,s),i in comps.items()]+[(T,1)],1,True)
    P.row([(I,1),(comps[1,0],-1),(comps[0,1],-1)],0,True)
    for vec,fn in [(Ap,lambda r,s:r*r),(Bp,lambda r,s:s*s),(Cp,lambda r,s:r*s)]:P.row([(i,1)for i in vec]+[(i,-fn(r,s))for(r,s),i in comps.items()],0,True)
    P.row([(A0[0],-1)]+[(i,2)for i in UE.values()],0,True)
    P.row([(C0[0],-1)]+[(i,1)for i in VE.values()],0,True)
    # Global retained/outsider degree histograms and exact omission-support constraints.
    DT={};DS={};Dfull=defaultdict(list)
    for x in range(36):
        for y in range(min(28,35-x)+1):
            for z in range(9):
                if C(z,3)<x or C(z,2)<y or z>3*x+2*y:continue
                i=P.var(0,1);DT[x,y,z]=i;Dfull[x+y,z+int(y>0)].append(i)
    for d in range(36):
        for z in range(10):
            if C(z,3)<d or z>3*d or (d and z<3):continue
            i=P.var(0,1);DS[d,z]=i;Dfull[d,z].append(i)
    P.row([(i,1)for i in DT.values()]+[(T,-1)],0,True);P.row([(i,1)for i in DS.values()]+[(T,1)],1,True)
    P.row([(i,x)for (x,y,z),i in DT.items()]+[(C0[0],-1)],0,True)
    P.row([(i,y)for (x,y,z),i in DT.items()]+[(A0[0],-1)],0,True)
    P.row([(i,d)for(d,z),i in DS.items()]+[(C0[0],-1)],0,True)
    P.row([(DT[0,0,0],1),(comps[1,0],-1)],0,True);P.row([(DS[0,0],1),(comps[0,1],-1)],0,True)
    for j in range(1,36):
        P.row([(i,1)for (x,y,z),i in DT.items()if x>=j]+[(i,-r)for(r,s),i in comps.items()if s>=j])
        P.row([(i,1)for (x,y,z),i in DT.items()if y>=j]+[(i,-r)for(r,s),i in comps.items()if r>j])
        P.row([(i,1)for (d,z),i in DS.items()if d>=j]+[(i,-s)for(r,s),i in comps.items()if r>=j])
    # Component-conditioned high-degree tails. The old order-only tail rows
    # count every vertex in a component with enough opposite vertices. Here
    # pairwise common-neighbor budgets and support sizes sharply cap that count.
    for Z in range(3,9):
        c=C(Z-1,2);md=min(35,C(Z,3))
        for q in range(1,md+1):
            expr=[(i,1)for(x,y,z),i in DT.items()if x>=q and z<=Z]
            if not expr:continue
            P.row(expr+[(i,-tailcap(r,s,c,md,q)[0])for(r,s),i in comps.items()])
            P.row([(i,x-q)for(x,y,z),i in DT.items()if x>q and z<=Z]+[(i,-tailcap(r,s,c,md,q)[1])for(r,s),i in comps.items()])
    for Z in range(3,10):
        c=C(Z-1,2);md=min(35,C(Z,3))
        for q in range(1,md+1):
            P.row([(i,1)for(d,z),i in DS.items()if d>=q and z<=Z]+[(i,-tailcap(s,r,c,md,q)[0])for(r,s),i in comps.items()])
            P.row([(i,d-q)for(d,z),i in DS.items()if d>q and z<=Z]+[(i,-tailcap(s,r,c,md,q)[1])for(r,s),i in comps.items()])
    for Z in range(2,9):
        c=Z-1;md=min(28,C(Z,2))
        for q in range(1,md+1):
            # Internal outsider neighborhoods are omission pairs in eight points.
            P.row([(i,1)for(x,y,z),i in DT.items()if y>=q and z<=Z]+[(i,-tailcap(r,r,c,md,q)[0])for(r,s),i in comps.items()])
            P.row([(i,y-q)for(x,y,z),i in DT.items()if y>q and z<=Z]+[(i,-tailcap(r,r,c,md,q)[1])for(r,s),i in comps.items()])
    # Per-order total degree counts, triangle-free degree moments, leaf bounds.
    Hm={}
    for m in range(2,43):
        for d in range(1,min(35,m-1)+1):Hm[m,d]=P.var(0,1)
        P.row([(i,1)for (a,d),i in Hm.items()if a==m]+[(i,-m)for i in Bs[m]],0,True)
        P.row([(i,d)for (a,d),i in Hm.items()if a==m]+[(i,-2)for i in Es[m]],0,True)
        P.row([(i,d*d)for(a,d),i in Hm.items()if a==m]+[(i,-m)for i in Es[m]])
        for j in range(1,min(35,m-1)+1):P.row([(i,d*(int(d>=j)-int(d<=m-j)))for(a,d),i in Hm.items()if a==m])
        if m>2:
            elo=max(m-1,(84*m-3003)//2+1)
            ml=max(l for l in range(m)if l+(m-l)**2//4>=elo)
            P.row([(Hm[m,1],1)]+[(i,-ml)for i in Bs[m]])
            if ml:P.row([(i,1)for i in Es[m]]+[(i,-Q(m*m,4))for i in Bs[m]]+[(Hm[m,1],Q(2*m-ml,4)-1)])
    for d in range(1,36):P.row([(i,1)for (m,j),i in Hm.items()if d==j]+[(i,-1)for (j,z),ii in Dfull.items()if d==j for i in ii],0,True)
    # Common-neighbor moment bounds (ordered wedge counts).
    ldt=lambda f:[(i,f(x,y,z))for (x,y,z),i in DT.items()]
    lds=lambda f:[(i,f(d,z))for(d,z),i in DS.items()]
    P.row(ldt(lambda x,y,z:x*(x-1))+[(Bp[j],-C(4+j,6))for j in range(5)])
    P.row(ldt(lambda x,y,z:y*(y-1))+[(Ap[j],-C(2+j,6))for j in range(6)])
    P.row(lds(lambda d,z:d*(d-1))+[(Ap[j],-C(2+j,5))for j in range(6)])
    P.row(ldt(lambda x,y,z:x*y)+[(Cp[j],-C(3+j,6))for j in range(6)])
    P.row(ldt(lambda x,y,z:(56-x)*(55-x))+[(D[j],-C(4+j,6))for j in range(5)])
    P.row(ldt(lambda x,y,z:x*(56-x))+[(SD[j],-C(4+j,6))for j in range(6)])
    P.row(ldt(lambda x,y,z:(56-x)*y)+[(TD[j],-C(3+j,6))for j in range(6)])
    Wd=P.var(0,84*83)
    P.row([(Wd,1)]+lds(lambda d,z:d*(d-1))+[(A0[j],-C(2+j,5))for j in range(6)],0,True)
    for q in range(1,84):P.row([(Wd,-1),(T,112*q-q*(q+1)),(C0[0],-2*q)],-Q(q*(q+1),F))
    for l in range(1,4):
        P.row([(A0[6-l],1),(Ap[6-l],-1)]+ldt(lambda x,y,z:-C(6,l)*(C(8,l)-(z if l==1 else max(shadow(x,8,3,l),shadow(y,8,2,l)if l<=2 else 0)))))
        P.row([(B0[5-l],1),(Bp[5-l],-1)]+lds(lambda d,z:-C(5,l)*(C(9,l)-(z if l==1 else shadow(d,9,3,l)))))
        P.row([(C0[6-l],1),(Cp[6-l],-1)]+ldt(lambda x,y,z:-C(6,l)*(C(8,l-1)-shadow(y,8,2,l-1))))
        P.row([(J[6-l],1),(K[6-l],-1)]+[(i,-C(6,l)*(C(9,l)-(z if l==1 else shadow(d,z,3,l))))for(d,z),ii in Dfull.items()for i in ii])
    for l in range(3):P.row([(C0[5-l],1),(Cp[5-l],-1)]+lds(lambda d,z:-C(5,l)*(C(9,l+1)-(z if not l else shadow(d,9,3,l+1)))))
    # Isolated retained vertices avoid outsider shadow; low-degree outsiders budget deleted neighbors.
    pts=lower_hull([(t,Q(shadow(t,14,8,5)))for t in range(lo,hi+1)])
    for (a,b),(c,d) in zip(pts,pts[1:]):
        s=(d-b)/(c-a);P.row([(DS[0,0],1),(T,s)],Q(2002,F)-(b-s*a)/F)
    if lo==hi:P.row([(DS[0,0],1)],Q(2002-shadow(lo,14,8,5),F))
    P.row([(DS[0,0],1)],Q(invshadow(14,9,6,3003-lo),F))
    for q in range(36):
        mx=max(t for t in range(hi+1)if shadow(t,14,8,5)<=hi-1+q*t)
        P.row([(i,1)for(x,y,z),i in DT.items()if x<=q],Q(mx,F))
    # Nonnegative coordinate-slack products. All expressions divided by F.
    ell=F-omit_cap(1)
    sl=[(1,0,0,0),(0,1,0,0),(-1,0,0,1),(-1,0,1287,0),(0,-1,715,0),(0,-1,F,-1),(0,1,1287-F,1),(-1,-1,F,-1),(1,1,-ell,0),(1,0,C(13,6),-1)]
    for a,b,c,d in sl:
        for e,h,j,k in sl:
            xx=a*e;yy=b*h;xy=a*h+b*e;x0=a*j+c*e;xt=a*k+d*e;y0=b*j+c*h;yt=b*k+d*h;c0=c*j;ct=c*k+d*j;ct2=d*k
            P.row([(i,-xx*j)for j,i in enumerate(A0)]+[(i,-yy*j)for j,i in enumerate(B0)]+[(i,-xy*j)for j,i in enumerate(C0)]+[(T,-(6*x0-5*y0+5*F*yt+14*ct)),(T2,-(6*xt-5*yt+14*ct2))],5*y0+Q(14*c0,F))
    return P,locals()

def check(lo,hi):
    P,S=global_model(lo,hi)
    res,val=P.solve(phase=True)
    assert res.success and val is not None and val>0,(lo,hi,res.message,val)
    print(lo,hi,len(P.c),len(P.eq),len(P.le),Q(int(val*10**12),10**12),flush=True)

if __name__=='__main__':
    for lo,hi in ([tuple(map(int,sys.argv[1:3]))] if len(sys.argv)>1 else INTERVALS):
        check(lo,hi)
