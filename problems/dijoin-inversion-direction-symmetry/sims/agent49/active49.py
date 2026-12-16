"""Direct active-radical fiber bound for h-null isotropic subspaces.
Requires frozen A143 helpers. All counts are integers; no random estimates.
"""
from functools import lru_cache as cache
from tight import G,I,L,SG,iso,icap,high,admissible,avoid
from section143 import border_expect
from radical143 import extcount

@cache(None)
def symtypes(c,p,alt):
    """(residual alternating flag,count) of null p-spaces in symmetric c-form."""
    if c<0 or p<0 or 2*p>c:return ()
    if alt:return ((True,I(c//2,p)),) if c%2==0 else ()
    if c==0:return ()
    if c%2:return ((False,I((c-1)//2,p)),)
    m=(c-2)//2
    return tuple((typ,num) for typ,num in ((True,I(m,p-1)),(False,(1<<p)*I(m,p))) if num)

@cache(None)
def pure_ar(d,r,t,a,s0,cR,alt,ar):
    """A143 section upper bound, exact radical rank/type and ar; pure subspaces."""
    if d<0 or not 0<=r<=d or (d-r)%2:return 0
    m=(d-r)//2;z=a-s0;b0=r-s0-cR;v=t-ar
    if not 0<=s0<=min(a,r) or not 0<=cR<=r-s0 or not 0<=z<=m or not 0<=v<=m or not 0<=ar<=r:return 0
    if b0>2*m or z>2*m-b0:return 0
    if alt and cR%2 or not alt and cR==0:return 0
    ans=0
    for s in range(min(s0,ar)+1):
        for e in range(min(b0,ar-s)+1):
            p=ar-s-e
            if 2*p>cR:continue
            j=s+e
            cnt=G(s0,s)*G(b0,e)*(1<<(e*(s0-s)))*sum(num for _,num in symtypes(cR,p,alt))*(1<<(p*(r-cR-j)))
            if not cnt:continue
            rr=r-ar-p;cap=2*(m-v);mult=1<<(v*rr)
            avg=max(border_expect(m,cap,cR-2*p,b0-e,0,x) for x in range(max(0,z-e),min(m,z+e)+1))
            avg=min(high(m,cap),avg)
            sub=min(mult*I(m,v),mult*icap(2*m-e,e,v),mult*avg*G(m,v)//L(m-v))
            ans+=cnt*sub
    return min(ans,admissible(d,r,t,0),G(r,ar)*I(m,v)*(1<<(v*(r-ar))))

@cache(None)
def avoid_iso(m,d,r,k):
    """Exact number of isotropic k-spaces in symplectic 2m disjoint a fixed (d,r)-space."""
    if not 0<=r<=min(d,2*m-d) or (d-r)%2 or not 0<=k<=min(m,2*m-d):return 0
    ans=sum((-1 if i%2 else 1)*(1<<(i*(i-1)//2))*iso(d,r,i)*I(m-i,k-i) for i in range(min(k,(d+r)//2)+1))
    assert ans>=0,(m,d,r,k,ans)
    return ans

@cache(None)
def core_profile(m,b,z,cp,alt,rho):
    """Possible (d',r',s0,cR,alternating) of h|ann(active) + C'."""
    D=2*m-b;M=(D-rho)//2;d=D+cp;r=rho+cp
    if not 0<=rho<=min(b,D) or (D-rho)%2:return ()
    out=[]
    for ss in range(max(0,z-M),min(z,rho)+1):
        for c0 in range(rho-ss+1):
            if rho-ss-c0>2*M or z-ss>2*M-(rho-ss-c0):continue
            for at0 in (True,False):
                if at0 and c0%2 or not at0 and c0==0:continue
                out.append((d,r,ss,c0+cp,alt and at0))
    return tuple(set(out))

@cache(None)
def active_core(m,b,z,v,e,cp,alt):
    """Graph lifts after fixing S; common radical lifts NOT included.
    b = original active radical rank; e = independent constraints from S.
    """
    if not 0<=e<=b or not 0<=v<=m or cp<0:return 0
    if b==0:
        cap=2*(m-v);mult=1<<(v*cp)
        avg=min(high(m,cap),border_expect(m,cap,cp,0,0,z))
        return min(mult*I(m,v),mult*avg*G(m,v)//L(m-v))
    D=2*m-b;bp=b-e;best=0
    for rho in range(b%2,min(b,D)+1,2):
        M=(D-rho)//2;weights=[]
        for k in range(min(v,bp)+1):
            w=v-k
            fexp=bp*v-k*v+k*(k+1)//2+(cp-(not alt))*k
            assert fexp>=0,(m,b,z,v,e,cp,alt,k)
            for j in range(max(0,w-M),min(w,rho)+1):
                dd=D-2*w+j;rr=rho-j
                cnt=avoid_iso(m-w,dd,rr,k)
                if dd>=0:cnt=min(cnt,G(bp,k)*(1<<(k*dd)))
                if not cnt:continue
                weights.append((w,j,cnt<<fexp))
        if not weights:continue
        for dd,rr,ss,cc,aa in core_profile(m,b,z,cp,alt,rho):
            total=0
            for w,j,weight in weights:
                sub=pure_ar(dd,rr,w,z,ss,cc,aa,j)
                sub=min(sub,G(rho,j)*I(M,w-j)*(1<<((w-j)*(rho-j)+cp*w)))
                total+=sub*weight
            best=max(best,total)
    return best

@cache(None)
def active_pure_ar(d,r,t,a,s0,cR,alt,ar):
    """h-null subspace count for exact radical strata; retains inherited bounds."""
    if d<0 or not 0<=r<=d or (d-r)%2:return 0
    m=(d-r)//2;z=a-s0;b0=r-s0-cR;v=t-ar
    if not 0<=s0<=min(a,r) or not 0<=cR<=r-s0 or not 0<=z<=m or not 0<=v<=m or not 0<=ar<=r:return 0
    if b0>2*m or z>2*m-b0:return 0
    if alt and cR%2 or not alt and cR==0:return 0
    ans=0
    for s in range(min(s0,ar)+1):
        for e in range(min(b0,ar-s)+1):
            p=ar-s-e
            if 2*p>cR:continue
            j=s+e;cntJ=G(s0,s)*G(b0,e)*(1<<(e*(s0-s)+p*(r-cR-j)))
            if not cntJ:continue
            rr=r-ar-p;cap=2*(m-v);mult=1<<(v*rr);cp=cR-2*p
            avg=max(border_expect(m,cap,cp,b0-e,0,x) for x in range(max(0,z-e),min(m,z+e)+1))
            avg=min(high(m,cap),avg)
            old=min(mult*I(m,v),mult*icap(2*m-e,e,v),mult*avg*G(m,v)//L(m-v))
            for altp,num in symtypes(cR,p,alt):
                if not num:continue
                direct=active_core(m,b0,z,v,e,cp,altp) << ((s0-s)*v)
                ans+=cntJ*num*min(old,direct)
    return min(ans,pure_ar(d,r,t,a,s0,cR,alt,ar))

@cache(None)
def active_fixed_ar(n,d,r,t,a,s0,cR,alt,ar):
    ext=extcount(n,d,r,t,ar)
    return active_pure_ar(d,r,t,a,s0,cR,alt,ar)*ext if ext else 0

@cache(None)
def active_fixed(n,d,r,t,a,s,c,alt):
    m=(d-r)//2
    return sum(active_fixed_ar(n,d,r,t,a,s,c,alt,ar) for ar in range(max(0,t-m),min(t,r)+1))

if __name__=='__main__':
    import time
    for n,d,r,t,a,s in [(45,74,16,37,19,3),(45,76,14,38,17,2),(45,78,12,39,15,1),(45,80,10,40,13,0),(45,84,6,42,13,0),(45,75,15,38,16,2),(45,75,15,38,29,6)]:
        for c in (0,1,2,4):
            if c>r-s:continue
            alt=c==0;start=time.monotonic();m=(d-r)//2
            old=sum(pure_ar(d,r,t,a,s,c,alt,ar)*extcount(n,d,r,t,ar) for ar in range(max(0,t-m),min(t,r)+1))
            new=active_fixed(n,d,r,t,a,s,c,alt)
            print((n,d,r,t,a,s,c,alt),'old/new bits',old.bit_length(),new.bit_length(),'ratio',new/old if old else None,'sec',time.monotonic()-start,flush=True)

# Lift from null subspaces to low-rank graph restrictions using exact incidence.
from fractions import Fraction

def pow2(k):return Fraction(1<<k) if k>=0 else Fraction(1,1<<(-k))

@cache(None)
def rankone_ar(n,d,r,t,a,s,c,alt,ar):
    """Rank <= 1, using diagonal-prescribed rank-one correction (A117)."""
    m=(d-r)//2;z=a-s;b=r-s-c;v=t-ar
    if not 0<=z<=m or not 0<=ar<=r or not 0<=v<=m or b<0:return 0
    cp=c-c%2;p0=pow2(-z);extra=pow2(b-2*m) if c%2 else Fraction(0)
    tlo=max(pow2(-2*z),extra,2*p0-1);thi=pow2(-2*z+min(z,b))
    if tlo>thi:return 0
    def F(a1,s1):return active_fixed_ar(n,d,r,t,a1,s1,cp,True,ar)
    x=F(a-1,s);y=F(a,s);zz=max(y,F(a+1,s));ww=F(a+1,s+1) if extra else 0
    slope=x-2*y+zz
    avg=(1-2*p0)*x+2*p0*y+(thi if slope>=0 else tlo)*slope+extra*(ww-zz)
    assert avg>=0,(n,d,r,t,a,s,c,alt,ar,avg)
    return int(avg*(1<<v))

@cache(None)
def symmetric_nullspaces(t,rank,k,alt):
    return sum(G(t-rank,j)*sum(num for _,num in symtypes(rank,k-j,alt))*(1<<((k-j)*(t-rank-j))) for j in range(max(0,k-rank),min(k,t-rank)+1))

@cache(None)
def incidence_min(t,k,cap,only_alt=False):
    return min(symmetric_nullspaces(t,rank,k,alt) for rank in range(min(t,cap)+1) for alt in (True,False) if (alt and rank%2==0) or (not alt and rank and not only_alt))

@cache(None)
def witness_ext(n,d,r,t,ar,k,ars):
    """Extensions of a fixed null k-space S with radical intersection ars."""
    u=t-k;dd=d-2*k+ars;rr=r-ars;j=ar-ars
    if not 0<=j<=min(u,rr) or not 0<=u-j<=(dd-rr)//2 or not 0<=rr<=dd:return 0
    raw=G(rr,j)*I((dd-rr)//2,u-j)*(1<<((u-j)*(rr-j)))*avoid(n-t,dd-2*u+j,rr-j)
    return min(raw,SG(n-k))

@cache(None)
def incidence_ar(n,d,r,t,a,s,c,alt,ar,cap,only_alt=False,extra=0):
    k=t-(cap+1)//2-extra
    if k<=0:return G(r,ar)*I((d-r)//2,t-ar)*(1<<((t-ar)*(r-ar)))*extcount(n,d,r,t,ar)
    den=incidence_min(t,k,cap,only_alt)
    if not den:return G(r,ar)*I((d-r)//2,t-ar)*(1<<((t-ar)*(r-ar)))*extcount(n,d,r,t,ar)
    return sum(active_pure_ar(d,r,k,a,s,c,alt,ars)*witness_ext(n,d,r,t,ar,k,ars) for ars in range(max(0,ar-(t-k),k-(d-r)//2),min(ar,k)+1))//den

@cache(None)
def lowrank_ar(n,d,r,t,a,s,c,alt,ar,cap):
    if cap==0:return active_fixed_ar(n,d,r,t,a,s,c,alt,ar)
    if cap==1:return rankone_ar(n,d,r,t,a,s,c,alt,ar)
    return incidence_ar(n,d,r,t,a,s,c,alt,ar,cap)

@cache(None)
def lowrank_fixed(n,d,r,t,a,s,c,alt,cap):
    return sum(lowrank_ar(n,d,r,t,a,s,c,alt,ar,cap) for ar in range(max(0,t-(d-r)//2),min(t,r)+1))
