"""Exact residual-witness extension to Agent 23's intersection-spectrum method.

Run from sims/ with Python 3.10+: python residual_witness_agent23.py
All certificate computations are integer/Fraction, no numerical solver.
"""
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_pair_lower,global_degree_lower,global_reference,dense_anchor,greedy_anchor
from functools import lru_cache as cache
from fractions import Fraction as Q
from itertools import combinations_with_replacement,permutations
C,H,expect_ok=U.C,U.H,U.expect_ok

@cache(None)
def spectrum(M,b,g,A,L):
    k=len(L);s=L[-1]
    if U.interleave(M,b,L,A,g) is not None:return True
    if any(U.monochrome(M,b,g,v,L,A) for i,v in enumerate(L,1) if i<=g-2):return True
    if U.sample(M,b,g,A,L):return True
    if k>=g-1:return False
    return all(spectrum(M,b,g,A,L+(h,)) for h in range(max(1,g-(k+1)),s))

@cache(None)
def lower(M,x,b,o,h,L,g,anc,t,Lglob):
    assert 1<=x<=M
    d=1
    def strengthen(test):
        nonlocal d
        if test(d):return True
        if not test(x):d=x+1;return False
        lo,hi=d+1,x
        while lo<hi:
            m=(lo+hi)//2
            if test(m):hi=m
            else:lo=m+1
        d=lo;return True
    def moments(L,g,discount,h):
        for k in range(1,max(len(L),g-1)+1):
            l=max(L[k-1] if k<=len(L) else 0,g-k)
            z=l-o-(min(t-1,discount) if k==1 and t else discount)
            if z<=0:continue
            if k<=x and not strengthen(lambda d:(M-x)*C(d,k)+x*C(d-1,k)>=z*C(x,k)):return False
            for a in range(1,min(h,k-1)+1):
                p=k-a
                if p<=x and not strengthen(lambda d:(M-x)*C(d,p)>=z*C(x,p)):return False
        return True
    if not moments(L,g,0,h):return d
    if not moments(Lglob,t,t-anc,h+anc):return d
    bb=b-(t-anc)
    for a in range(min(h+anc,2)+1):
        for k in range(2,min(x,bb-o-a-1)+1):
            z=bb-o-a-k
            for p in range(1,k//2+1):
                q=k-p
                if not strengthen(lambda d:expect_ok(M,x,p,q,d,z,a)):return d
    return d

@cache(None)
def advance(M,c,b,o,h,L,g,anc,t,Lglob):
    c=min(M,c);z=0
    for x in range(c,0,-1):
        if x-1<=z:break
        w=lower(M,x,b,o,h,L,g,anc,t,Lglob)
        if w<=x:z=max(z,x-w)
    return z

@cache(None)
def cost(M,b,g,L,t,Lglob,p,q,r,s,x,y):
    V=M-r-s;x=min(x,V);y=min(y,V)
    if (p,r,x)>(q,s,y):return cost(M,b,g,L,t,Lglob,q,p,s,r,y,x)
    if not x and not y:return 0
    if V<=1:return V
    z=min(V,x+y)
    if x:z=min(z,1+cost(M,b,g,L,t,Lglob,p,q,r+1,s,advance(V,x,b,s,r,L,g,p,t,Lglob),min(y,V-1)))
    if y:z=min(z,1+cost(M,b,g,L,t,Lglob,p,q,r,s+1,min(x,V-1),advance(V,y,b,r,s,L,g,q,t,Lglob)))
    return z

@cache(None)
def failfront(M,b,g,L,t,Lglob,p,q,r,s,K,cap_sum,capx,capy):
    out=[];besty=capy+1
    for x in range(capx+1):
        hi=min(capy,cap_sum-x,besty-1)
        if hi<0:break
        for y in range(hi+1):
            if cost(M,b,g,L,t,Lglob,p,q,r,s,x,y)>K:
                out.append((x,y));besty=y;break
        if besty==0:break
    return tuple(out)

def mincover(M,b,t,Lglob):
    c=max(0,Lglob[0]-t+1)
    return max(b-t,(t*c+t-2)//(t-1))

@cache(None)
def union_mono(M,b,t,A,L,Lglob,u):
    g=b-t
    if u>M:return True
    for k,s in enumerate(L,1):
        if k>g-2 or s>=A-t:continue
        y=min(M-s,M-u)
        for h in range(A-t-s):
            if not y:return True
            y=advance(M-s-h,y,b,s,h,L,g,t,t,Lglob)
        if y==0:return True
    return False

@cache(None)
def mono_anchor(M,b,t,L,Lglob,A):
    g=b-t;u=mincover(M,b,t,Lglob)
    if u>M:return True
    return (t+cost(M,b,g,L,t,Lglob,0,t,0,0,M,M-u)<=A or
            union_mono(M,b,t,A,L,Lglob,u))

@cache(None)
def sample(M,b,t,A,L,Lglob):
    g=b-t;cover=mincover(M,b,t,Lglob)
    if cover>M:return True
    for k in range(1,len(L)):
        T=L[k-1];h=L[k];ref=k;N=M-T-ref
        for r in range(min(T,A-t)+1):
            for s in range(min(T-r,A-t-r)+1):
                z=r+s
                if not z:continue
                V=M-z
                X=N*H(T,r,h)+ref*(r==0)
                if T>z:X+=(T-z)*H(T-1,r,h)
                groups=[(N,H(T,s,h)),(ref,Q(s==0))]
                if T:groups.append((T,Q(T-z,T)*H(T-1,s,h) if T>z else Q(0)))
                Y=Q(0);rem=M-cover
                for N0,f in sorted(groups,key=lambda a:a[1],reverse=True):
                    n0=min(rem,N0);Y+=n0*f;rem-=n0
                assert rem==0
                cap_sum=V-(ref if r and s else 0) if z==T else 2*V-(ref*2 if r and s else ref)
                capx=V-ref if r else V;capy=min(M-cover,V-ref if s else V)
                f=failfront(M,b,g,L,t,Lglob,0,t,r,s,A-t-z,cap_sum,capx,capy)
                if any(a*X+bb*Y<1 for a,bb in U.lin2(f)):return True
    return False

@cache(None)
def ext_spectrum(M,b,t,A,L,Lglob):
    g=b-t;k=len(L);s=L[-1]
    if mono_anchor(M,b,t,L,Lglob,A):return True
    if spectrum(M,g,g,A-t,L):return True
    if sample(M,b,t,A,L,Lglob):return True
    if k>=g-1:return False
    return all(ext_spectrum(M,b,t,A,L+(h,),Lglob) for h in range(max(1,g-(k+1)),s))

@cache(None)
def union_sample(M,b,t,A,L,Lglob,u):
    g=b-t
    if u>=A-t:return False
    h=(t*Lglob[1]+t-2)//(t-1)
    if h>u:return M>u
    V=M-u;K=A-t-u
    for r in range(1,u):
        s=u-r
        X=V*H(u,r,h);Y=V*H(u,s,h)
        f=failfront(M,b,g,L,t,Lglob,t,t,r,s,K,V,V,V)
        if any(a*X+bb*Y<1 for a,bb in U.lin2(f)):return True
    return False

def canon(A,t):
    return min(tuple(sorted(sum(((a>>j)&1)<<P[j] for j in range(t)) for a in A)) for P in permutations(range(t)))

@cache(None)
def profiles(t,g,u,c):
    mask=(1<<t)-1
    seeds=[(p,q) for p in range(1,mask) for q in range(p+1,mask+1) if p&q==0]
    out=set()
    for A in combinations_with_replacement(range(1,mask),u):
        if any(sum(bool(a>>i&1) for a in A)<c for i in range(t)):continue
        if any(sum((a&p)==p or (a&q)==q for a in A)<g for p,q in seeds):continue
        out.add(canon(A,t))
    return tuple(sorted(out))

@cache(None)
def traces(A,t,s):
    out=[]
    for m in range(1,1<<len(A)):
        if any(sum(bool(m>>i&1 and a>>j&1) for i,a in enumerate(A))<s for j in range(t)):continue
        if any((m&x)==x for x in out):continue
        out.append(m)
    return tuple(out)

# Exact rational mixtures for the only nontrivial small-union profiles in
# (M,b,t,A,Lglob)=(35,7,3,15,(3,1)), L=(d,2).
MIX={
(5,(1,3,3,5,6)):((7,'1/27','0','1799523/3462691'),(9,'1/10','0','83512/3462691'),(11,'1/19','2/19','474760/3462691'),(13,'1/19','2/19','474760/3462691'),(19,'1/19','2/19','315068/3462691'),(21,'1/19','2/19','315068/3462691')),
(5,(1,3,5,6,6)):((3,'1/10','0','15/52'),(5,'1/10','0','15/52'),(7,'0','1/10','5/26'),(25,'1/24','1/8','3/13')),
(5,(3,3,3,5,6)):((7,'1/27','0','690/1271'),(9,'2/19','1/19','581/7626'),(11,'1/19','2/19','581/7626'),(13,'1/19','2/19','581/7626'),(17,'2/19','1/19','581/7626'),(19,'1/19','2/19','581/7626'),(21,'1/19','2/19','581/7626')),
(5,(3,3,5,5,6)):((3,'1/10','0','5/17'),(13,'1/19','2/19','19/68'),(17,'2/19','1/19','19/68'),(19,'0','1/10','5/34')),
(6,(1,3,3,5,6)):((7,'1/27','0','4631155/9372779'),(9,'1/14','0','1600655/9372779'),(11,'1/19','2/19','1085557/9372779'),(13,'1/19','2/19','1085557/9372779'),(17,'1/17','3/17','969855/9372779')),
(6,(1,3,5,6,6)):((3,'1/14','0','21/68'),(5,'1/14','0','21/68'),(7,'0','1/14','7/34'),(25,'1/24','1/8','3/17')),
(6,(3,3,3,5,6)):((7,'1/27','0','9/17'),(13,'1/12','1/12','4/17'),(21,'1/12','1/12','4/17')),
(6,(3,3,5,5,6)):((3,'1/14','0','7/40'),(7,'1/19','2/19','19/80'),(11,'1/19','2/19','19/80'),(19,'0','1/14','7/20')),
(7,(1,3,5,6,6)):((3,'1/17','0','85358/269239'),(5,'1/17','0','85358/269239'),(7,'0','1/17','68306/269239'),(25,'1/30','1/6','30217/269239')),
(7,(3,3,5,5,6)):((3,'1/17','0','17/48'),(15,'0','1/14','7/24'),(19,'0','1/17','17/48')),
}

@cache(None)
def profile_bound(M,b,t,A,L,Lglob,labels):
    u=len(labels);V=M-u;g=b-t;ts=traces(labels,t,Lglob[1]);allmask=(1<<u)-1
    if not ts:return V>0
    rows={}
    for red in range(1,allmask):
        if not red&1:continue
        blue=allmask^red;r=red.bit_count();s=u-r
        bad=sum(not any(red>>i&1 and a>>j&1 for i,a in enumerate(labels)) or not any(blue>>i&1 and a>>j&1 for i,a in enumerate(labels)) for j in range(t))
        K=A-u-bad
        if K<0:continue
        xr=tuple(int(not (m&red)) for m in ts);yr=tuple(int(not (m&blue)) for m in ts)
        f=failfront(M,b,g,L,t,Lglob,t,t,r,s,K,V,V if any(xr) else 0,V if any(yr) else 0)
        if not f:return True
        for a,bb in U.lin2(f):
            row=tuple(a*x+bb*y for x,y in zip(xr,yr))
            if V*max(row)<1:return True
            rows[red,a,bb]=row
    if (M,b,t,A,Lglob)!=(35,7,3,15,(3,1)) or len(L)!=2 or L[1]!=2:return False
    mix=MIX.get((L[0],labels))
    if not mix:return False
    w=[(rows[(red,Q(a),Q(bb))],Q(z)) for red,a,bb,z in mix]
    assert all(z>=0 for _,z in w) and sum(z for _,z in w)==1
    return V*max(sum(z*row[i] for row,z in w) for i in range(len(ts)))<1

@cache(None)
def small_union(M,b,t,A,L,Lglob):
    if t<2:return False
    c=max(0,Lglob[0]-t+1);cover=mincover(M,b,t,Lglob)
    for u in range(cover,M+1):
        if union_mono(M,b,t,A,L,Lglob,u):return True
        if u<=6 and (union_sample(M,b,t,A,L,Lglob,u) or
                     all(profile_bound(M,b,t,A,L,Lglob,p) for p in profiles(t,b-t,u,c))):continue
        return False
    return True

def clear():
    U.clear()
    for f in (spectrum,lower,advance,cost,failfront,mono_anchor,union_mono,sample,ext_spectrum,union_sample,profile_bound,small_union):f.cache_clear()

@cache(None)
def global_spec(n,b,A,s,t):
    if t<3:return False
    for l in range(max(s,t-2),n-1):
        if B.paircase(n,0,0,l,A):return True
        d0=global_degree_lower(n,b,A,l,t)
        if d0==n:continue
        if U.interleave(n,b,(d0,l),A,t) is not None or t>=4 and U.monochrome(n,b,t,l,(d0,l),A):continue
        for d in range(d0,n):
            if B.dense(n,0,0,d,A) or B.low(n,0,0,d,l,A) or B.hybrid(n,0,d,l,A) or global_reference(n,b,l,d,A,t):continue
            if spectrum(n,b,t,A,(d,l)):continue
            return False
    return True

@cache(None)
def improved_degree(n,b,A,s,t):
    d0=global_degree_lower(n,b,A,s,t)
    if t<3:return d0
    while d0<n:
        if B.dense(n,0,0,d0,A) or B.low(n,0,0,d0,s,A) or B.hybrid(n,0,d0,s,A) or global_reference(n,b,s,d0,A,t):d0+=1;continue
        if U.interleave(n,b,(d0,s),A,t) is not None or U.monochrome(n,b,t,d0,(d0,s),A) or t>=4 and U.monochrome(n,b,t,s,(d0,s),A):d0+=1;continue
        if s>0 and U.sample(n,b,t,A,(d0,s)):d0+=1;continue
        break
    return d0

@cache(None)
def residual_spec(n,b,A,s,t):
    M=n-t;g=b-t;q=max(1,g-2)
    if g<3:return False
    ss=max(s,t-2);d0=improved_degree(n,b,A,ss,t)
    if d0==n:return True
    c=max(0,d0-t+1)
    for l in range(q,M-1):
        if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):return True
        if g>=4 and (B.disjoint(M,t,l,A) or q>=3 and B.pair_repair2(M,t,0,q,l,A)):continue
        dd=max(l+1,d0-(t-1))
        if U.interleave(M,g,(dd,l),A-t,g) is not None or g>=4 and U.monochrome(M,g,g,l,(dd,l),A-t):continue
        for d in range(dd,M):
            if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
            if 2<=t<=4 and (dense_anchor(M,t,g,c,ss,d,A) or greedy_anchor(M,t,g,c,ss,d,l,A)):continue
            if spectrum(M,g,g,A-t,(d,l)) or t>=2 and (ext_spectrum(M,b,t,A,(d,l),(d0,ss)) or small_union(M,b,t,A,(d,l),(d0,ss))):continue
            return False
        clear()
    return True

def test(n,b,A):
    if B.sequential(n,b,0)<=A or B.interleave(n,b,0,A) is not None:return True
    s=global_pair_lower(n,b,A)
    if s==n:return True
    if U.interleave(n,b,(s+1 if s else 0,s),A,0) is not None:return True
    for t in range(1,b+1):
        if B.gb3(n,0,t,b,A) or B.gb3(n-t,t,b-t,b-t,A):continue
        if U.interleave(n,b,(max(s+1 if s else 0,t-1),max(s,t-2)),A,t) is not None:continue
        if global_spec(n,b,A,s,t) or residual_spec(n,b,A,s,t):continue
        return False
    return True

def scan(lo,hi):
    ans={}
    for n in range(hi,lo-1,-1):
        bad=[]
        for b in range(7,(n+2)//2+1):
            A=max(b-1,3*(n-1)//b)
            if test(n,b,A):
                if A==b-1:break
            else:bad.append(b)
            clear()
        print("n",n,"bad",bad,flush=True);ans[n]=bad
    return ans

if __name__=="__main__":
    # Independently check all canonical profiles for the six small-union rows.
    for d in (5,6,7):
        for u in (4,5):
            assert all(profile_bound(35,7,3,15,(d,2),(3,1),p) for p in profiles(3,4,u,1))
    ans=scan(35,40)
    assert all(not ans[n] for n in range(36,41))
    print("PASS b>=7 n=36..40; conditional uniform cutoff 39 (b<=6 inherited)")
