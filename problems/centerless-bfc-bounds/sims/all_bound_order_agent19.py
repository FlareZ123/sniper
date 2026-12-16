"""All-bound finite order certificate for centerless metabelian BFC groups.
Pure integer arithmetic. See im-results/all-bound-order-agent19.md.
Run: python3 sims/all_bound_order_agent19.py
Option --table prints the complete lower/upper envelope with witnesses.
"""
from math import isqrt, prod
from functools import lru_cache
from collections import defaultdict
import sys

N = 3**9-1
SCALE = 100
FINE = 1000

def fields(n):
    sieve = bytearray(b'\1')*(n+1)
    sieve[:2] = b'\0\0'
    for p in range(2,isqrt(n)+1):
        if sieve[p]:
            sieve[p*p:n+1:p] = b'\0'*((n-p*p)//p+1)
    out={}
    for p in range(2,n+1):
        if sieve[p]:
            f,q=1,p
            while q<=n:
                if q>=3:out[q]=(p,f)
                f+=1;q*=p
    return dict(sorted(out.items()))

QPF=fields(N)
def single_types():
    a={}
    for q in QPF:
        j,c=1,q
        while c<=N:
            g=(q-1)*q**(j+j*j//4)
            if c not in a or g>a[c][0]:a[c]=(g,(q,j))
            j+=1;c*=q
    return a
BYB=single_types()

def independent_envelope():
    single=[(1,())]*(N+1)
    for x in range(3,N+1):
        single[x]=single[x-1]
        if x in BYB and BYB[x][0]>single[x][0]:
            single[x]=(BYB[x][0],(BYB[x][1],))
    opts=[(x,*single[x]) for x in range(3,N+1)
          if single[x]!=single[x-1]]
    best=[(1,())]*(N+1)
    for x in range(3,N+1):
        best[x]=best[x-1]
        for c,g,t in opts:
            if c>x:break
            v,ts=best[x//c]
            if g*v>best[x][0]:best[x]=(g*v,t+ts)
    return best,single,opts

BEST,SINGLE,OPTIONS=independent_envelope()
STEPS=[x for x in range(3,N+1) if BEST[x][0]>BEST[x-1][0]]
ENDS=[x-1 for x in STEPS[1:]]+[N]

@lru_cache(None)
def log_lower(k,scale=SCALE):
    # exact floor(scale*log_2 k)
    return (k**scale).bit_length()-1

@lru_cache(None)
def divisors(n):
    small=[];large=[]
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            small.append(d)
            if d*d!=n:large.append(n//d)
    return tuple(small+large[::-1])

def local_options(maxc):
    ans=[]
    for q,(p,f) in QPF.items():
        if q>maxc:break
        ms=[m for m in divisors(q-1)
            if m>1 and all(pow(p,k,m)!=1 for k in range(1,f))]
        j,c=1,q
        while c<=maxc:
            for m in ms:
                for d in divisors(m):
                    for k in range(f*(j*j//4)+1):
                        # Relax r to largest feasible value; this only
                        # decreases the necessary fixed-radical budget.
                        r=max(r for r in range(1,j+1) if k<=f*r*(j-r))
                        e=p**k
                        ans.append((c,m,d,e,r,q,j))
            j+=1;c*=q
    return tuple(ans)

REST=local_options(isqrt(N//2))
FIRST=tuple(o for o in local_options(N//6) if o[1]==o[2])
CAPS=sorted(set(o[0] for o in REST))

def cost(o,scale=SCALE):
    c,m,d,e,r,q,j=o
    return ((m-1)*r*log_lower(c,scale)+r*log_lower(d,scale)
            +log_lower(e,scale))//(m*r)

def value(o):
    c,m,d,e,r,q,j=o
    return c*d*e

def rest_cap(c,x):
    return max(v for v in CAPS if v<=min(c,x//(2*c)))

@lru_cache(None)
def reduced_options(cap):
    vals={}
    for o in REST:
        c,m,d,e,r,q,j=o
        if c<=cap:
            key=(cost(o),int(d<m))
            vals[key]=max(vals.get(key,0),value(o))
    out=[]
    for dep in (0,1):
        best=0
        for (c,d),g in sorted(vals.items()):
            if d==dep and g>best:
                out.append((c,g,dep));best=g
    return tuple(out)

@lru_cache(None)
def dp_cap(cap):
    lim=log_lower(N)+1
    # state 0: empty; 1: one no-dep; 2: >=2 no-dep;
    # 3: one dep; 4: >=2 including dep.
    dp=[[1,0,0,0,0] for _ in range(lim+1)]
    for c,g,dep in reduced_options(cap):
        for b in range(c,lim+1):
            prev=dp[b-c];cur=dp[b]
            if dep:
                cur[3]=max(cur[3],g)
                cur[4]=max(cur[4],g*max(prev[1:]))
            else:
                cur[1]=max(cur[1],g)
                cur[2]=max(cur[2],g*max(prev[1],prev[2]))
                cur[4]=max(cur[4],g*max(prev[3],prev[4]))
    return tuple(tuple(x) for x in dp)

def over_upper(x):
    best=0
    for c,(g,_) in BYB.items():
        if 6*c>x:continue
        cap=rest_cap(c,x)
        budget=log_lower(x)+1-log_lower(c)
        best=max(best,g*dp_cap(cap)[budget][4])
    return best

def necessary(os,x):
    # Return failure code; None means survives every implemented constraint.
    if len(os)<3 or prod(o[0] for o in os)<=x:return "fit"
    if all(o[1]==o[2] for o in os):return "independent"
    s=prod(o[2] for o in os)
    if any(s%o[1] for o in os):return "scalar-divisibility"
    # Distinct q=3 residue maps: at most s-1 nontrivial homs to C2.
    if sum(o[5]==3 for o in os)>s-1:return "q3-distinct"
    X=log_lower(x,FINE)+1
    av=[cost(o,FINE) for o in os]
    w=[log_lower(o[0],FINE) for o in os]
    if any(wi+sum(av)-ai>X for wi,ai in zip(w,av)):return "conditional"
    return None

@lru_cache(None)
def enum_setup(cap):
    opts=sorted((o for o in REST if o[0]<=cap),key=lambda o:(-value(o),o))
    costs=[cost(o) for o in opts];vs=[value(o) for o in opts]
    @lru_cache(None)
    def ub(i,b):
        if i>=len(opts) or b<=0:return 1
        a=ub(i+1,b)
        if costs[i]<=b:a=max(a,vs[i]*ub(i,b-costs[i]))
        return a
    return opts,costs,vs,ub

def examine(x,target):
    failures=defaultdict(int);survivors=[]
    for o in FIRST:
        c=o[0];g=value(o)
        if 6*c>x:continue
        cap=rest_cap(c,x)
        budget=log_lower(x)+1-log_lower(c)
        if g*dp_cap(cap)[budget][4]<=target:continue
        opts,costs,vs,ub=enum_setup(cap)
        def rec(i,b,v,prev,dep):
            if v*ub(i,b)<=target:return
            if v>target and len(prev)>=2 and dep:
                os=(o,)+tuple(prev)
                why=necessary(os,x)
                if why is None:survivors.append(os)
                else:failures[why]+=1
            for k in range(i,len(opts)):
                if costs[k]>b:continue
                if v*vs[k]*ub(k,b-costs[k])<=target:continue
                rec(k,b-costs[k],v*vs[k],prev+[opts[k]],
                    dep or opts[k][1]!=opts[k][2])
        rec(0,budget,g,[],False)
    return dict(failures),survivors

if __name__=="__main__":
    total=0;direct=0
    assert len(STEPS)==66
    assert len(OPTIONS)==71
    for a,x in zip(STEPS,ENDS):
        target=BEST[a][0]
        upper=over_upper(x)
        if upper<=target:
            direct+=1
            continue
        fail,surv=examine(x,target)
        assert not surv,(a,x,target,surv)
        total+=sum(fail.values())
        print(a,x,target,upper,fail)
    assert direct==55 and total==56,(direct,total)
    print("plateaus",len(STEPS),"DP direct",direct,"enumerated",total)
    print("PASS: independent-product envelope exact through",N)
    if "--table" in sys.argv:
        print("first_x,last_x,maximum_order,affine_block_sizes")
        for a,x in zip(STEPS,ENDS):
            print(f"{a},{x},{BEST[a][0]},"+
                  ";".join(f"{q}^{j}" for q,j in BEST[a][1]))
