"""Exact residual one-defect mass-p Fourier obstruction, Agent 44.
All certificates use exact integer or modular linear identities.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, combinations
from math import comb, gcd, lcm
import argparse, time

ES=((4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14))
T=tuple(range(4,16))

def dot(a,b):return (a&b).bit_count()%2

@lru_cache(None)
def profiles(E):
    out=[]
    for Q in combinations(sorted(set(T)-set(E)),2):
        G=tuple(sum(dot(w,t)*(1-2*(t in Q)) for t in T if t not in E) for w in range(16))
        if min(G)>=0:out.append((Q,G))
    return out

@lru_cache(None)
def K(n,a,b):
    return sum((-1)**h*comb(b,h)*comb(n-b,a-h) for h in range(max(0,a+b-n),min(a,b)+1))

@lru_cache(40)
def grid(E,ns,ts,degree,parity,hit=None):
    counts=list(product(*(range(n+1) for n in ns)))
    rows=[x for x in counts if x<=tuple(n-i for n,i in zip(ns,x))]
    assert rows[0]==(0,)*len(ns) and any(n%2 for n in ns)
    ws=[w for w in range(16) if hit is None or dot(w,hit)]
    cols=[j for j in counts if sum(j)%2==parity]
    mat=[]; profile_indices=[]
    for j in cols:
        d=tuple(sum(n-i if dot(w,t) else i for n,t,i in zip(ns,ts,j)) for w in ws)
        ii=tuple(a for a,(_,G) in enumerate(profiles(E)) if all(G[w]+v>degree for w,v in zip(ws,d)))
        if not ii:continue
        rr=[]
        for x in rows:
            val=1
            for n,a,b in zip(ns,x,j):
                val*=K(n,a,b)
                if not val:break
            rr.append(val)
        mat.append(tuple(rr));profile_indices.append(ii)
    mats=[]
    for i,(Q,G) in enumerate(profiles(E)):
        M=tuple(A for A,ii in zip(mat,profile_indices) if i in ii)
        if M:mats.append((Q,tuple(sorted(M,key=lambda row:sum(v!=0 for v in row)))))
    return tuple(rows),tuple(mats)

def mod_dual(M,p,certificate=True):
    piv={}
    for i,row in enumerate(M):
        v=[x%p for x in row];z=1;cert={i:1} if certificate else None
        for j in range(len(v)):
            a=v[j]
            if not a:continue
            if j not in piv:
                inv=pow(a,-1,p)
                piv[j]=([x*inv%p for x in v],z*inv%p,{k:x*inv%p for k,x in cert.items()} if certificate else None)
                break
            w,b,c=piv[j];v=[(x-a*y)%p for x,y in zip(v,w)];z=(z-a*b)%p
            if certificate:
                for k,x in c.items():cert[k]=(cert.get(k,0)-a*x)%p
        else:
            if z:
                if not certificate:return True
                cert={k:x for k,x in cert.items() if x}
                assert all(sum(x*M[k][j] for k,x in cert.items())%p==0 for j in range(len(row)))
                assert sum(cert.values())%p==z
                return z,cert
    return None

def exact_dual(M):
    piv={}
    for i,row in enumerate(M):
        v=list(map(F,row));z=F(1);cert={i:F(1)}
        for j in range(len(v)):
            a=v[j]
            if not a:continue
            if j not in piv:
                piv[j]=([x/a for x in v],z/a,{k:x/a for k,x in cert.items()})
                break
            w,b,c=piv[j];v=[x-a*y for x,y in zip(v,w)];z-=a*b
            for k,x in c.items():cert[k]=cert.get(k,0)-a*x
        else:
            if z:
                den=lcm(*(x.denominator for x in cert.values()))
                c={k:int(x*den) for k,x in cert.items() if x};gg=gcd(*c.values())
                c={k:x//gg for k,x in c.items()}
                assert all(sum(x*M[k][j] for k,x in c.items())==0 for j in range(len(row)))
                rhs=sum(c.values());assert rhs
                return rhs,c
    return None

@lru_cache(None)
def pf(n):
    n=abs(n);assert n
    out=[];d=2
    while d*d<=n:
        if n%d==0:
            out.append(d)
            while n%d==0:n//=d
        d+=1 if d==2 else 2
    if n>1:out.append(n)
    return tuple(out)

# A type description: (common leftover parity, min common pair stock,
# max common pair stock (None unbounded), lost pairs q_i, B_i, noncommon sizes,
# whether the first group must differ from the second).
# Only one type is defective. Ordinary pure minority with m=0 is an inactive
# singleton; m>=1 must have nonzero projection.
PURE_COMMON=(1,0,None,0,0,(),False)

def pure_minor(m):return (0,0,0,m,m,(2*m+1,),False)
DEFECTS=(
 ('large-common',(0,2,None,0,1,(1,),False)),
 ('one-common-pair',(0,1,1,0,1,(1,),False)),
 ('one-common-bit',(1,0,0,1,1,(1,1),False)),
 ('no-common-bit',(0,0,0,1,1,(1,1,1),False)),
 ('large-minority-exception-common',(1,0,0,2,2,(4,),False)),
 ('large-minority-exception-minority',(0,0,0,2,2,(4,1),True)),
)

def compositions(n,k):
    if k==1:
        yield (n,);return
    for x in range(n+1):
        for t in compositions(n-x,k-1):yield (x,)+t

def make_forms(desc):
    non=[(i,n) for i,x in enumerate(desc) for n in x[5]]
    ts=tuple(range(4))+tuple(i for i,n in non)
    nn=tuple(n for i,n in non);D=len(nn)
    assert D>=1
    # sum n*(v-1)=-4, independent of unbounded common masses.
    forms=[(F(1),)+(F(0),)*(D-1) for _ in range(4)]
    for j in range(D-1):forms.append((F(0),)+tuple(F(j==k) for k in range(D-1)))
    forms.append((F(sum(nn)-4,nn[-1]),)+tuple(F(-n,nn[-1]) for n in nn[:-1]))
    forbid=[]
    def no(inds,const=0):
        co=[0]*len(forms)
        for j in inds:co[j]+=1
        forbid.append((tuple(co),const))
    for j,(i,n) in enumerate(non,4):
        no([j],-1)
        # Any >=2 equal actual positions forbid zero; pure active likewise.
        if n>=2:no([j])
        if desc[i][0] or desc[i][1] or desc[i][2] is None:no([j],1)
        for k,(ii,_) in enumerate(non,4):
            if i==ii and j<k:no([j,k])
    for i,x in enumerate(desc):
        if x[-1]:
            js=[j for j,(ii,_) in enumerate(non,4) if ii==i]
            assert len(js)==2
            co=[0]*len(forms);co[js[0]]=1;co[js[1]]=-1;forbid.append((tuple(co),0))
    return tuple(forms),tuple(forbid),ts,nn

def cases(E,cmax=4,kind=None):
    for di in range(4):
      for label,d in DEFECTS:
        if kind and label!=kind:continue
        for oth in product((PURE_COMMON,pure_minor(0),pure_minor(1)),repeat=3):
            desc=list(oth);desc.insert(di,d);desc=tuple(desc)
            if sum(x[4] for x in desc)>2:continue
            q=sum(x[3] for x in desc)
            forms,forbid,tsi,nn=make_forms(desc);ts=tuple(E[i] for i in tsi)
            for g in range(4):
                if desc[g][2] is not None:continue
                base=tuple(max(x[1],3*(i==g)) for i,x in enumerate(desc))
                need=max(0,2-q+desc[g][3]-sum(base[i] for i in range(4) if i!=g))
                for extra in compositions(need,4):
                    if extra[g]:continue
                    cap=tuple(a+b for a,b in zip(base,extra))
                    if any(x[2] is not None and cap[i]>x[2] for i,x in enumerate(desc)):continue
                    subs=[]
                    if sum(cap[i] for i in range(4) if i!=g):subs.append((cap,False))
                    else:
                        # Either g is the sole active common stock, or another
                        # unbounded common stock has at least one pair.
                        if 2-q+desc[g][3]<=0:subs.append((cap,True))
                        for h in range(4):
                            if h!=g and desc[h][2] is None:
                                cc=list(cap);cc[h]=1;subs.append((tuple(cc),False))
                    for cap,sole in subs:
                        specs=[]
                        for C in range(max(1,q),cmax+1):
                            for s in compositions(C-q,4):
                                if any(a>b for a,b in zip(s,cap)):continue
                                ns=tuple(x[0]+2*v for x,v in zip(desc,s))+nn
                                assert sum(ns)==2*C+4
                                specs.append((E,ns,ts,2,0,None,tuple(2*h for h in range(1,C))))
                        if sole:
                            # Full common actual pool is at g; all other stocks zero.
                            n=list(x[0] for x in desc);n[g]=0
                            ns=tuple(n)+nn;c=2*q-desc[g][0]
                            assert 1<=c<=4 and sum(ns)==c+4
                            specs.insert(0,(E,ns,ts,2,desc[g][0],E[g],tuple(range(1,c))))
                        if specs:
                            yield (di,label,tuple((x[0],x[1],x[2],x[3],x[5]) for x in desc),g,cap,sole),forms,forbid,tuple(specs)


def normalize(den,forms):
    g=gcd(den,*(x for f in forms for x in f))
    if den<0:g=-g
    return den//g,tuple(tuple(x//g for x in f) for f in forms)


def integer_forms(initial,p):
    den=lcm(*(x.denominator for f in initial for x in f))
    forms=tuple(tuple(int(x*den) for x in f) for f in initial)
    if p:
        inv=pow(den,-1,p)
        return 1,tuple(tuple(x*inv%p for x in f) for f in forms)
    return normalize(den,forms)


def dotform(co,forms,den,c=0,p=0):
    # Most coordinates of count/constraint rows are zero.
    D=len(forms[0]);out=[c*den]+[0]*(D-1)
    for a,f in zip(co,forms):
        if a:
            if a==1:
                for j,x in enumerate(f):out[j]+=x
            else:
                for j,x in enumerate(f):out[j]+=a*x
    return tuple(x%p for x in out) if p else tuple(out)


def fix_int(den,forms,eq,p):
    k=next(i for i in range(1,len(eq)) if eq[i])
    v=eq[k]
    if p:
        v=pow(v,-1,p)
        return 1,tuple(tuple((a[j]-a[k]*eq[j]*v)%p for j in range(len(a)) if j!=k) for a in forms)
    return normalize(den*v,tuple(tuple(a[j]*v-a[k]*eq[j] for j in range(len(a)) if j!=k) for a in forms))


def solve_fast(initial,forbid,specs,p=0,stop_first=False,forbid_groups=()):
    memo={};stats=Counter();primes=set();leaves=[]
    def record(x):
        if not p:
            assert x
            primes.update(q for q in pf(x) if q>=11)
    def go(den,forms):
        key=(den,forms)
        if key in memo:return memo[key]
        stats['nodes']+=1
        record(den)
        for co,c in forbid:
            if not any(dotform(co,forms,den,c,p)):
                stats['forbidden']+=1;memo[key]=True;return True
        if any(all(not any(dotform(co,forms,den,c,p)) for co,c in group) for group in forbid_groups):
            stats['forbidden_group']+=1;memo[key]=True;return True
        best=None;D=len(forms[0])
        def canon_eq(eq):
            k=next((j for j in range(1,D) if eq[j]),0)
            if not k:return None,()
            if p:
                v=pow(eq[k],-1,p);return tuple(x*v%p for x in eq),()
            v=gcd(*eq)
            if eq[k]<0:v=-v
            return tuple(x//v for x in eq),(v,eq[k])
        forbidden_keys={}
        for co,c in forbid:
            ce,req=canon_eq(dotform(co,forms,den,c,p))
            if ce is not None:forbidden_keys[ce]=req

        for E,ns,ts,degree,parity,hit,targets in specs:
            rows,mats=grid(E,ns,ts,degree,parity,hit)
            if not mats:continue
            L=[dotform(x,forms,den,0,p) for x in rows]
            eqs=[tuple((((a[0]-h*den)%p if p else a[0]-h*den),)+a[1:] for h in targets) for a in L]
            missing=[i for i,es in enumerate(eqs) if any(not any(e) for e in es)]
            assert 0 not in missing
            miss=set(missing)
            for Q,A in mats:
                M=[tuple(row[i] for i in missing) for row in A]
                if not mod_dual(M,p or 65537,False):continue
                ans=mod_dual(M,p) if p else exact_dual(M)
                if ans is None:continue
                rhs,cert=ans
                alpha=[sum(v*A[j][i] for j,v in cert.items()) for i in range(len(rows))]
                if p:alpha=[v%p for v in alpha]
                assert alpha[0]==rhs and all(alpha[i]==0 for i in missing)
                branches={};req=[rhs]
                for i,a in enumerate(alpha):
                    if i==0 or not a:continue
                    assert i not in miss
                    for eq in eqs[i]:
                        if not any(eq[1:]):
                            assert eq[0];req.append(eq[0])
                        else:
                            canon,rr=canon_eq(eq)
                            req.extend(rr)
                            if canon in forbidden_keys:
                                req.extend(forbidden_keys[canon]);continue
                            branches[canon]=eq
                score=(len(branches),len(cert),sum(ns))
                if best is None or score<best[0]:best=(score,branches,req)
                if not branches:break
            if best is not None and best[0][0]<=2:break
        if best is None:
            stats['unresolved']+=1;leaves.append((den,forms));memo[key]=False;return False
        _,branches,req=best
        for x in req:record(x)
        stats['duals']+=1;stats['branches']+=len(branches)
        ok=True
        for eq in branches.values():
            if not go(*fix_int(den,forms,eq,p)):
                ok=False
                if stop_first:break
        memo[key]=ok;return ok
    ok=go(*integer_forms(initial,p))
    return ok,stats,primes,leaves

@lru_cache(None)
def perms(E):
    out=set()
    for cs in product(range(1,16),repeat=4):
        if any(c not in range(1,4) for c in cs[:2]):continue
        vs=[0]*16
        for x in range(1,16):vs[x]=vs[x&(x-1)]^cs[(x&-x).bit_length()-1]
        if len(set(vs))!=16:continue
        assert {vs[x] for x in T}==set(T)
        if {vs[x] for x in E}==set(E):out.add(tuple(E.index(vs[x]) for x in E))
    assert len(out)=={ES[0]:6,ES[1]:8,ES[2]:2,ES[3]:4}[E]
    return tuple(sorted(out))


def canonical_residual(E,key):
    di,label,desc,g,cap,sole=key
    def reprkey(di,desc,g,cap):
        return repr((di,label,desc,g if sole else -1,cap,sole))
    orig=reprkey(di,desc,g,cap)
    for pp in perms(E):
        d=[None]*4;c=[None]*4
        for i,j in enumerate(pp):d[j]=desc[i];c[j]=cap[i]
        if reprkey(pp[di],tuple(d),pp[g],tuple(c))<orig:return False
    return True


def run():
    ap=argparse.ArgumentParser();ap.add_argument('--shape',type=int,required=True);ap.add_argument('--cmax',type=int,default=3);ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int,default=100000);ap.add_argument('--kind');ap.add_argument('--full',action='store_true');ap.add_argument('--shards',type=int,default=1);ap.add_argument('--shard',type=int,default=0);args=ap.parse_args()
    E=ES[args.shape];arr=[];seen=set();ordered=0
    for key,f,b,s in cases(E,args.cmax,args.kind):
        ordered+=1
        if not canonical_residual(E,key):continue
        k=(key[0],key[1],key[2],key[3] if key[-1] else -1,key[4],key[-1])
        if k in seen:continue
        seen.add(k);arr.append((key,f,b,s))
    print('CASES',len(arr),'ORDERED',ordered,flush=True)
    allstats=Counter();exc=set();bad=[];t=time.time();done=0
    for j,(key,f,b,s) in enumerate(arr):
        if j<args.start or j>=args.end or j%args.shards!=args.shard:continue
        ok,stats,primes,leaves=solve_fast(f,b,s,stop_first=not args.full)
        allstats.update(stats);exc.update(primes)
        if ok:
            for p in sorted(primes):
                ans,ss,_,ll=solve_fast(f,b,s,p,stop_first=not args.full);allstats.update(ss)
                if not ans:ok=False;leaves=ll;print('MOD FAIL',j,p,flush=True);break
        if not ok:bad.append(j);print('UNRESOLVED',j,key,'leaf',leaves[:1], 'stats',dict(stats),flush=True)
        done+=1
        if (j+1)%5==0:print('at',j,'bad',len(bad),'stats',dict(allstats),'seconds',round(time.time()-t,1),flush=True)
    print('DONE',args.shape,args.kind,'tested',done,'bad',bad,'stats',dict(allstats),'primes',sorted(exc),'seconds',round(time.time()-t,1),flush=True)
    if not bad: print('PASS: all assigned canonical cases',flush=True)
    if bad: raise SystemExit(1)
if __name__=='__main__':run()
