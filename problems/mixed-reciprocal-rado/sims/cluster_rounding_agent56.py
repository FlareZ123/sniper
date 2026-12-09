"""Exact necessary-condition exclusion for near-harmonic Egyptian rounding.
Run: python3 cluster_rounding_agent56.py CASE DEPTH [JOBS] [PARTS] [PART]
CASE is 0,1,2. A complete run excludes all minima >= published cap - DEPTH
only if every candidate outlier is rejected. PARTS/PART split the exact
convexity interval into disjoint contiguous chunks (PART is zero-based).
Local recursion caps merely skip that prime's constraint; never reject.
"""
from bisect import bisect_left, bisect_right
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import ceil, floor, gcd, isqrt
from multiprocessing import get_context
import sys

CASES = [(14,131,58075341924600,6206525001346),
         (15,131,58075341924600,6649848184715),
         (14,227,381637961218800,23537142807259)]

def primes(n):
    a=bytearray(b'\x01')*(n+1); a[:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if a[p]: a[p*p::p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if a[p]]

def factor_interval(lo,hi,ps):
    a=list(range(lo,hi+1)); f=[[] for _ in a]
    for p in ps:
        if p*p>hi: break
        for i in range((-lo)%p,len(a),p):
            v=a[i]; e=0
            while v%p==0: v//=p; e+=1
            if e: f[i].append((p,e)); a[i]=v
    for i,v in enumerate(a):
        if v>1: f[i].append((v,1))
    return f

def factor(n):
    d=2; f={}
    while d*d<=n:
        while n%d==0: f[d]=f.get(d,0)+1; n//=d
        d+=1 if d==2 else 2
    if n>1: f[n]=1
    return f

def flog(n,p):
    e=0
    while n>=p: n//=p; e+=1
    return e

def minsq(c,s):
    if c==0: return 0 if s==0 else None
    u,v=divmod(s,c); return (c-v)*u*u+v*(u+1)*(u+1)

def moment_ok(c,s,v,lo,hi):
    if c<0 or s<0: return False
    if c==0: return s==0 and lo<=v<=hi
    return v+minsq(c,s)<=hi and v+s*s>=lo

def params(case,depth):
    t,r,D,U=CASES[case]; X=U-depth; H=F(t*D,r); B=ceil(t*H); S=B-t*X
    assert gcd(t,r)==1 and H.denominator>1 and X>(t-1)*H/t
    assert B<=(t-1)*X+H*X/(t*X-(t-1)*H)<B+1
    def ok(R): return F(t-2,X)+F(1,X+R)+F(1,X+S-R)>=F(r,D)
    assert ok(0) and not ok(S//2)
    a,b=0,S//2
    while a<b:
        m=(a+b+1)//2
        if ok(m): a=m
        else: b=m-1
    Rmax=a; cutmin=ceil(F(X)/((t-1)*r*(H-X)))
    return t,r,D,U,X,B,S,Rmax,cutmin

def min_cluster_ok(R):
    t,r,D,U,X,B,S,Rmax,cutmin=P; n=t-1; q,v=divmod(R,n)
    return F(n-v,X+q)+F(v,X+q+1)+F(1,X+S-R)<=F(r,D)

def min_R():
    Rmax=P[-2]
    if not min_cluster_ok(Rmax): return Rmax+1
    a,b=0,Rmax
    while a<b:
        m=(a+b)//2
        if min_cluster_ok(m): b=m
        else: a=m+1
    return a

def offset_window(n,R,M):
    def ok(u): return u*u+minsq(n-1,R-u)<=M
    a,b=0,R//n
    while a<b:
        m=(a+b)//2
        if ok(m): b=m
        else: a=m+1
    lo=a; a,b=R//n,R
    while a<b:
        m=(a+b+1)//2
        if ok(m): a=m
        else: b=m-1
    return lo,a

def target_factors(Dfac,zfac,dd):
    f=Dfac.copy()
    for p,e in zfac: f[p]=f.get(p,0)+e
    for p,e in list(f.items()):
        while e and dd%(p**e): e-=1
        if e: f[p]=e
        else: del f[p]
    return f

def local_choices(group,options,mandatory,coeff,target,mod,n,R,loSq,hiSq):
    opts=[sorted(options[o])+([] if o in mandatory else [0]) for o in group]
    allowed=[set() for _ in group]; current=[0]*len(group); calls=0
    inv=pow(coeff[-1],-1,mod)
    def dfs(i,num,cost,sq,res):
        nonlocal calls
        calls+=1
        if calls>50000: raise OverflowError
        off=group[i]
        if i==len(group)-1:
            a=((target-res)*inv)%mod
            for m in opts[i]:
                if m%mod!=a or not moment_ok(n-num-m,R-cost-m*off,sq+m*off*off,loSq,hiSq): continue
                current[i]=m
                for j,v in enumerate(current): allowed[j].add(v)
            return
        for m in opts[i]:
            if moment_ok(n-num-m,R-cost-m*off,sq+m*off*off,loSq,hiSq):
                current[i]=m; dfs(i+1,num+m,cost+m*off,sq+m*off*off,(res+m*coeff[i])%mod)
    try: dfs(0,0,0,0,0)
    except OverflowError: return None  # inconclusive, do not prune
    return allowed

def mandatory_budget(mandatory,n,R):
    return sum(min(ms) for ms in mandatory.values())<=n and sum(o*min(ms) for o,ms in mandatory.items())<=R

def arc(z,R,options,mandatory,rr,dd,df,zfac,loSq,hiSq):
    t,r,D,U,X,B,S,Rmax,cutmin=P; n=t-1; zfd=dict(zfac)
    while True:
        changed=False; rows=defaultdict(list)
        for off in options:
            for p,e in SMALL[off]: rows[p].append((e,off))
        max1={}; max2={}
        for p,v in rows.items():
            a=sorted((e for e,o in v),reverse=True)[:2]; max1[p]=a[0]; max2[p]=a[1] if len(a)>1 else 0
        Rz=1
        for p,e in zfac: Rz*=p**max(0,min(e,max1.get(p,0))-DF.get(p,0))
        if Rz<cutmin: return 'outlier cut bound'
        for off in list(options):
            Rw=1
            for p,e in SMALL[off]:
                oth=max2[p] if e==max1[p] else max1[p]; oth=max(oth,zfd.get(p,0))
                Rw*=p**max(0,min(e,oth)-DF.get(p,0))
            if Rw<cutmin:
                if off in mandatory: return 'mandatory cut bound'
                del options[off]; changed=True
        for p in sorted(set(df)|set(rows),key=lambda p:(len(rows.get(p,[])),-p)):
            v=[(e,o) for e,o in rows.get(p,[]) if o in options]; d=df.get(p,0)
            if not v:
                if d: return 'missing after arc'
                continue
            e=max(f for f,o in v)
            if e<d: return 'missing exponent after arc'
            top=sorted(o for f,o in v if f==e)
            if len(top)>8: continue  # inconclusive, do not prune
            h=max((f for f,o in v if f<e),default=0); mod=p**(e-h)
            target=0 if d<=h else rr*pow(p,e-d,mod)*pow(dd//p**d,-1,mod)%mod
            coeff=[pow((X+o)//p**e,-1,mod) for o in top]
            allowed=local_choices(top,options,mandatory,coeff,target,mod,n,R,loSq,hiSq)
            if allowed is None: continue
            if any(not ms for ms in allowed): return 'local congruence contradiction'
            for off,ms in zip(top,allowed):
                if 0 not in ms:
                    if off not in mandatory: changed=True
                    mandatory[off]=ms.copy()
                ms.discard(0)
                if off in mandatory:
                    ms &= mandatory[off]; mandatory[off]=ms.copy()
                    if not ms: return 'mandatory arc conflict'
                if ms!=options[off]:
                    changed=True
                    if ms: options[off]=ms
                    else: del options[off]
        if not mandatory_budget(mandatory,n,R): return 'mandatory arc budget'
        if not changed: break
    if not options: return 'empty arc'
    masks=[0]*(n+1); masks[0]=1; limit=(1<<(R+1))-1
    for off,ms in options.items():
        nxt=[0]*(n+1) if off in mandatory else masks.copy()
        for m in ms:
            if m*off>R: continue
            for c in range(n-m+1):
                if masks[c]: nxt[c+m]|=(masks[c]<<(m*off))&limit
        masks=nxt
    if not (masks[n]>>R&1): return 'arc sum-count DP'
    return 'SURVIVOR'

def check(R):
    t,r,D,U,X,B,S,Rmax,cutmin=P; n=t-1; z=X+S-R; zfac=LARGE[Rmax-R]
    q,v=divmod(R,n); target=F(r,D)-F(1,z)
    if not F(n-v,X+q)+F(v,X+q+1)<=target<=F(n-1,X)+F(1,X+R): return 'cluster convexity'
    if z//gcd(z,D)<cutmin: return 'outlier extra factor'
    V=X*X*target-n*X+R; loSq=max(minsq(n,R),ceil(X*V)); hiSq=min(R*R,floor((X+R)*V))
    loSq+=(loSq-R)%2; hiSq-=(hiSq-R)%2
    if loSq>hiSq: return 'second moment integrality'
    lo,hi=0,R
    while True:
        a,b=offset_window(n,R,hiSq)
        if (a,b)==(lo,hi): break
        lo,hi=a,b
        loSq=max(loSq,ceil((X+lo)*V)); hiSq=min(hiSq,floor((X+hi)*V))
        loSq+=(loSq-R)%2; hiSq-=(hiSq-R)%2
        if loSq>hiSq: return 'second moment integrality'
    width=hi-lo
    rr,dd=target.numerator,target.denominator; df=target_factors(DF,zfac,dd); mandatory={}
    for p,e in df.items():
        h=flog(width,p)
        if e<=h: continue
        q=p**e; off=lo+(-X-lo)%q
        if off>hi: return 'missing prime power'
        w=X+off; f=next(v for a,v in SMALL[off] if a==p); mod=p**(f-h)
        tar=rr*pow(p,f-e,mod)*pow(dd//p**e,-1,mod)%mod; coef=pow(w//p**f,-1,mod)
        ms={m for m in range(1,n+1) if m*coef%mod==tar and moment_ok(n-m,R-m*off,m*off*off,loSq,hiSq)}
        if off in mandatory: ms &= mandatory[off]
        if not ms: return 'multiplicity residue'
        mandatory[off]=ms
    if not mandatory_budget(mandatory,n,R): return 'mandatory budget'
    if any(z%REQ[o] for o in mandatory): return 'mandatory incompatible'
    divs=[1]
    for p,e in zfac: divs=[v*p**j for v in divs for j in range(e+1)]
    allowed=BASE[bisect_left(BASE,lo):bisect_right(BASE,hi)]
    for q in divs:
        if q>1: allowed.extend(o for o in BYREQ.get(q,[]) if lo<=o<=hi)
    options={}
    for off in allowed:
        if off in mandatory: ms=mandatory[off].copy()
        else: ms={m for m in range(1,n+1) if moment_ok(n-m,R-m*off,m*off*off,loSq,hiSq)}
        if not ms: continue
        for p,f in SMALL[off]:
            h=flog(width,p)
            if f<=h: continue
            if df.get(p,0)>h:
                assert off in mandatory
                continue
            mod=p**(f-h); ms={m for m in ms if m%mod==0}
            if not ms: break
        if ms: options[off]=ms
    if any(o not in options for o in mandatory): return 'mandatory incompatible2'
    if not options: return 'no small admissible'
    return arc(z,R,options,mandatory,rr,dd,df,zfac,loSq,hiSq)

def check_range(ab):
    a,b=ab; stats=Counter(); survivors=[]
    for R in range(a,b):
        reason=check(R); stats[reason]+=1
        if reason=='SURVIVOR': survivors.append(R)
    return a,b,stats,survivors

def setup(case,depth):
    global P,DF,SMALL,LARGE,REQ,BASE,BYREQ
    P=params(case,depth); t,r,D,U,X,B,S,Rmax,cutmin=P; n=t-1
    ps=primes(isqrt(X+S)); SMALL=factor_interval(X,X+Rmax,ps); LARGE=factor_interval(X+S-Rmax,X+S,ps)
    DF=factor(D); REQ=[]; BASE=[]; BYREQ=defaultdict(list)
    for off,fac in enumerate(SMALL):
        q=1; extras=1
        for p,e in fac:
            h=e-flog(n,p)
            if h>max(DF.get(p,0),flog(Rmax,p)): q*=p**h
            extras*=p**max(0,e-DF.get(p,0))
        REQ.append(q)
        if extras<cutmin: continue
        if q==1: BASE.append(off)
        else: BYREQ[q].append(off)
    return Rmax

def main(case,depth,jobs=1,parts=1,part=0):
    assert 0<=part<parts and jobs>=1
    Rmax=setup(case,depth); print('params',P,'part',part,'of',parts,flush=True)
    Rmin=min_R(); length=Rmax+1-Rmin
    a=Rmin+length*part//parts; b=Rmin+length*(part+1)//parts
    print('analytic cluster range',Rmin,Rmax+1,'excluded below',Rmin,flush=True)
    # each chunk is exact, with no omission; use modest chunks for load balance
    chunk=max(1,(b-a+jobs*16-1)//(jobs*16)); ranges=[(i,min(i+chunk,b)) for i in range(a,b,chunk)]
    stats=Counter(); survivors=[]
    if jobs==1:
        rows=map(check_range,ranges)
        for x,y,s,v in rows: stats.update(s); survivors.extend(v)
    else:
        with get_context('fork').Pool(jobs) as pool:
            for x,y,s,v in pool.imap_unordered(check_range,ranges): stats.update(s); survivors.extend(v)
    assert sum(stats.values())==b-a
    print('range',a,b,'stats',dict(sorted(stats.items())),'survivors',sorted(survivors),flush=True)
    if survivors: return False
    print('PASS: all candidates in part excluded',flush=True)
    return True

if __name__=='__main__':
    sys.exit(0 if main(*map(int,sys.argv[1:])) else 1)
