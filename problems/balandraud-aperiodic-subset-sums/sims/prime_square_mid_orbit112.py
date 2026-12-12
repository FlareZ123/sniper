"""Exact scalar certificate for mid-prime-square BGGH. Standard library only."""
from prime_square_mid112 import PS,F,w,hneed,Q,dense_min,clog2pow,energy_bound,weightedp
from math import gcd,isqrt
from functools import lru_cache

S=10**8 # scale for lower bounds on -log squared Fourier coefficients
U=10**40 # scale for upper bounds on exp

def maxa(N):return isqrt(4*(N-1)-1)-1 if N>=2 else -1

def interval_budget(p,D,lo,hi,min_k=1):
    """All affine subgroup cosets extracted using <= result points impossible."""
    B=lo-1; target=F(hi)
    for k in range(min_k,D):
        N=p**k
        A=min(maxa(N),maxa((target-1)//p+1))
        if A<0:continue
        options=[(a,hneed(p-F(a))-1) for a in range(A+1)] if k==1 else [(A,N//3)]
        for a,L in options:
            # smallest sufficient residual count
            l=0;r=lo-a
            if r<0:return -1
            def good(c):return N*Q(c,L)>=target or (k==D-1 and c>=p-1)
            if not good(r):return -1
            while l<r:
                c=(l+r)//2
                if good(c):r=c
                else:l=c+1
            B=min(B,lo-a-l)
    return B

def partial_goal(p,D,r,lo,hi,B):
    """Growth needed in the extracted kernel sumset, using residual quotient."""
    M=p**D;H=M//r;k=0;z=H
    while z>1:z//=p;k+=1
    target=F(hi);best=r
    for j in range(k,D):
        N=p**j;A=min(maxa(N),maxa((target-1)//p+1));c=max(0,lo-B-A)
        L=N//3 if j>=2 else hneed(p-1)-1
        v=Q(c,L)
        if v>=M//N:continue # aperiodic quotient support is proper
        best=min(best,(N//H)*v)
    return max(1,min(H-1,(target+best-1)//best-1))

def occ(p,t):
    """Upper occupancy after failure to get t-th oriented difference."""
    return max((t+1)//2,((t//p+1)//2)*(hneed(p-1)-1)) if t>=p else (t+1)//2

@lru_cache(None)
def costs(r):
    # pi^2>493/50, -log(cos(z)^2)>=z^2+z^4/6
    den=15000*r**4
    return tuple(S*(6*493*50*r*r*j*j+493**2*j**4)//den for j in range(-(r-1)//2,(r+1)//2))

@lru_cache(None)
def prefix(r,t):
    c=costs(r);a=(r-1)//2
    z=sorted(c[j+a]+(c[(t*j+a)%r] if t else 0) for j in range(-a,a+1))
    out=[0]
    for v in z:out.append(out[-1]+v)
    return tuple(out)

def packed(pre,n,C):
    q,s=divmod(n,C)
    if q>=len(pre) or q==len(pre)-1 and s:return None # impossible packing
    return C*pre[q]+(s*(pre[q+1]-pre[q]) if s else 0)

def adaptive(p,m,B,pre,E,goal,minpairs=0):
    """Witness deterministic guaranteed-batch strategy under energy <= E."""
    growth=0;b=0
    while growth<goal or b<2*minpairs:
        left=B-b
        if left<2:return False
        lo=0;hi=min(left//2,goal)+1
        while hi-lo>1:
            t=(hi+lo)//2
            lower=packed(pre,m-b-2*(t-1),occ(p,t))
            if lower is None or E<lower:lo=t
            else:hi=t
        if not lo:return False
        growth+=F(lo)-1;b+=2*lo
    return True

def adaptive_floor(p,m,B,pre,goal,minpairs=0):
    """If successful at E, actual cost > E. Use coarse integer search."""
    if B<2:return 0
    # grid 1/1000 cost units; binary search is only a way of finding a witness
    step=S//1000
    lo=-1;hi=(m*pre[-1]+step-1)//step+1
    while hi-lo>1:
        mid=(hi+lo)//2
        if adaptive(p,m,B,pre,mid*step,goal,minpairs):lo=mid
        else:hi=mid
    if lo<0:return 0
    assert adaptive(p,m,B,pre,lo*step,goal,minpairs)
    return lo*step+1

def maxcost(M,d):
    # missing point gives |mu_hat|max >= 1/(M-1); Parseval strengthens.
    k=min(2*clog2pow(M-1),clog2pow((M-1)*d,M-d))
    # ln2<1733/2500
    return (S*1733*k+2500*64-1)//(2500*64)

@lru_cache(None)
def expgrid(q):
    """U times an upper bound on exp(-q/1000), ceil at each step."""
    q=min(q,100000)
    den=1000*(1<<16)
    b=(U*(2*den*den-2*q*den+q*q)+2*den*den-1)//(2*den*den)
    for _ in range(16):b=(b*b+U-1)//U
    return b

def exp2(x):
    """upper exp(-x/(2*S))."""
    return expgrid(x*1000//(2*S))

def collision_floor(p,M,r,h,m):
    # weighted proof certifies impossibility for integer E <= lo
    lo=-1;hi=r*r*m+1
    while hi-lo>1:
        E=(hi+lo)//2
        if weightedp(p,M,r,h,m,910*E):lo=E
        else:hi=E
    if lo<0:return 0
    assert weightedp(p,M,r,h,m,910*lo)
    return (lo+1)*(493*S//(50*r*r))

def orbit_upper(p,D,r,h,m,B,goal,adaptive_enabled=True,minpairs=0):
    M=p**D; C=M//(r*p); n=m-p+2; H=M//r
    # initial energy lower bound from pair collision and packing
    v=packed(prefix(r,0),n,C)
    if v is None:return 0
    floor=max(v,collision_floor(p,M,r,h,m))
    if adaptive_enabled:
        floor=max(floor,adaptive_floor(p,m,B,prefix(r,0),goal,minpairs))
    # For every unit t up to sign, lower bound cost chi+cost t chi
    P=[]
    for t in range(1,(r+1)//2):
        if gcd(t,r)!=1:continue
        pre=prefix(r,t);v=packed(pre,n,C)
        if v is None:return 0
        if adaptive_enabled:
            v=max(v,adaptive_floor(p,m,B,pre,goal,minpairs))
        P.append(max(v,2*floor))
    # t=1 is self-pair. Round up its half in integer cost units.
    floor=max(floor,(P[0]+1)//2)
    # if x is minimal orbit energy, all other energies >= max(x,P_t-x).
    # evaluate convex exponential sums on each interval between breakpoints.
    x0=2*floor
    return 2*max(sum(exp2(max(x,2*y-x)) for y in P) for x in set([x0]+[v for v in P if v>x0]))

def types(p,D,u):
    v=D-2*u;K=p**(u+v);M=p**D
    out=[]
    for r,h,num in [(p,K,(p**u-1)//(p-1)),(p,K//p,(K-p**u)//(p-1)),(p*p,K//p,(M-K)//(p*p-p))]:
        if num:out.append((r,h,num))
    return out

def check_interval(p,D,u,lo,hi,allow_orbit=True):
    M=p**D;d=min(M-1,F(hi)-1);B=None
    # All types as possible maximum. Test collision and then adaptive batches.
    tps=types(p,D,u)
    pending=[]
    for r,h,num in tps:
        if weightedp(p,M,r,h,lo,energy_bound(M,r,d)):continue
        if B is None:B=interval_budget(p,D,lo,hi)
        if B>=2 and adaptive(p,lo,B,prefix(r,0),maxcost(M,d),partial_goal(p,D,r,lo,hi,B)):continue
        pending.append((r,h,num))
    if not pending:return 'max'
    if not allow_orbit:return None
    if B is None:B=interval_budget(p,D,lo,hi)
    total=0
    # first try cheap orbit packing without adaptive for all types
    for r,h,num in tps:
        total+=num*orbit_upper(p,D,r,h,lo,B,partial_goal(p,D,r,lo,hi,B),False)
    if total*d<U*(M-d):return 'orbit'
    # stronger adaptive lower bound for each unit multiplier pair
    total=0
    for r,h,num in tps:
        total+=num*orbit_upper(p,D,r,h,lo,B,partial_goal(p,D,r,lo,hi,B),True)
    if total*d<U*(M-d):return 'adaptive orbit'
    # For |H|=p^2, >=2p-3 disjoint pairs guarantee full projection mod
    # any order-p subgroup of H, by the line-pair cap. A periodic sumset
    # is then H, so the extraction budget needs only consider lifts >=H.
    if D==4 and u==2:
        B2=interval_budget(p,D,lo,hi,2);r=p*p
        g=partial_goal(p,D,r,lo,hi,B2)
        if weightedp(p,M,p,p*p,lo,energy_bound(M,p,d)) and adaptive(p,lo,B2,prefix(r,0),maxcost(M,d),g,2*p-3):return 'full projection max'
        total=0
        for r,h,num in tps:
            if r==p*p:total+=num*orbit_upper(p,D,r,h,lo,B2,g,True,2*p-3)
            else:total+=num*orbit_upper(p,D,r,h,lo,B,partial_goal(p,D,r,lo,hi,B),True)
        if total*d<U*(M-d):return 'full projection orbit'
    return None


def certify(p):
    from collections import Counter
    stat=Counter();res=[];cases=0
    for D in range(3,11):
        M=p**D;start=dense_min(M);end=min(isqrt(4*M-1),28*p**4-1)
        if start>end:continue
        for u in range(1,D//2+1):
            cases+=1
            if all(weightedp(p,M,r,h,start,energy_bound(M,r)) for r,h,num in types(p,D,u)):
                stat['uniform collision']+=1;continue
            lo=start
            while lo<=end:
                # Try whole range first using only maximum bound; then 2% intervals.
                z=check_interval(p,D,u,lo,end,False)
                if z:
                    stat[z]+=1;lo=end+1;continue
                hi=min(end,lo+max(1,lo//50))
                while True:
                    z=check_interval(p,D,u,lo,hi)
                    if z or hi==lo:break
                    hi=(lo+hi)//2
                if z:stat[z]+=1
                else:res.append((D,u,lo,hi))
                lo=hi+1
            print('row',p,D,u,dict(stat),'res',len(res),flush=True)
    print('CERTIFICATE',p,'rank rows',cases,dict(stat),'unresolved',res,flush=True)
    return res

if __name__=='__main__':
    import sys
    allres=[]
    for p in (int(z) for z in sys.argv[1:]) if len(sys.argv)>1 else PS:
        allres.extend((p,*v) for v in certify(p))
    print('RESIDUALS',allres,flush=True)
    assert not allres
