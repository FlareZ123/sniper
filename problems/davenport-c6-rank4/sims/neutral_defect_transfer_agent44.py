"""Transfer of frozen A21/A57 mass-p certificates to the residual separator.
The remaining zero-inactive and six-hole sectors are checked exactly.
"""
from neutral_defect_agent44 import *

def normalize(den,forms):
    g=gcd(den,*(x for f in forms for x in f))
    if den<0:g=-g
    return den//g,tuple(tuple(x//g for x in f) for f in forms)

def integer_forms(initial,p):
    den=lcm(*(x.denominator for f in initial for x in f));forms=tuple(tuple(int(x*den) for x in f) for f in initial)
    if p:
        v=pow(den,-1,p);return 1,tuple(tuple(x*v%p for x in f) for f in forms)
    return normalize(den,forms)

def dotform(co,forms,den,c=0,p=0):
    out=[c*den]+[0]*(len(forms[0])-1)
    for a,f in zip(co,forms):
        if a:
            if a==1:
                for j,x in enumerate(f):out[j]+=x
            else:
                for j,x in enumerate(f):out[j]+=a*x
    return tuple(x%p for x in out) if p else tuple(out)

def fix_int(den,forms,eq,p):
    k=next(i for i in range(1,len(eq)) if eq[i]);v=eq[k]
    if p:
        v=pow(v,-1,p)
        return 1,tuple(tuple((a[j]-a[k]*eq[j]*v)%p for j in range(len(a)) if j!=k) for a in forms)
    return normalize(den*v,tuple(tuple(a[j]*v-a[k]*eq[j] for j in range(len(a)) if j!=k) for a in forms))

@lru_cache(40)
def sparsegrid(E,ns,ts,degree,parity,hit):
    rows,mats=grid(E,ns,ts,degree,parity,hit)
    unique=set();sparse=[]
    for Q,A in mats:
        for row in A:
            if row in unique:continue
            unique.add(row);inds=tuple(i for i,x in enumerate(row) if x)
            assert row[0]==1
            sparse.append((sum(1<<i for i in inds),inds,row))
    sparse.sort(key=lambda x:len(x[1]))
    return rows,mats,tuple(sparse)

def solve_fast(initial,forbid,specs,p=0,stop_first=False,forbid_groups=()):
    memo={};stats=Counter();primes=set();leaves=[]
    def record(x):
        if not p:
            assert x
            primes.update(q for q in pf(x) if q>=11)
    def go(den,forms):
        key=(den,forms)
        if key in memo:return memo[key]
        stats['nodes']+=1;record(den);D=len(forms[0])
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
            f=dotform(co,forms,den,c,p)
            if not any(f):
                stats['forbidden']+=1;memo[key]=True;return True
            ce,req=canon_eq(f)
            if ce is not None:forbidden_keys[ce]=req
        if any(all(not any(dotform(co,forms,den,c,p)) for co,c in group) for group in forbid_groups):
            stats['forbidden_group']+=1;memo[key]=True;return True
        best=None
        for E,ns,ts,degree,parity,hit,targets in specs:
            rows,mats,sparse=sparsegrid(E,ns,ts,degree,parity,hit)
            if not mats:continue
            L=[dotform(x,forms,den,0,p) for x in rows]
            # Canonical branch IDs, and a bit mask of possible branches for each count.
            bindex={};branches=[];masks=[];reqs=[];missing=[]
            for i,a in enumerate(L):
                mask=0;req=[]
                eqs=[(((a[0]-h*den)%p if p else a[0]-h*den),)+a[1:] for h in targets]
                if any(not any(e) for e in eqs):
                    missing.append(i);masks.append(0);reqs.append(());continue
                for eq in eqs:
                    if not any(eq[1:]):
                        assert eq[0];req.append(eq[0]);continue
                    ce,rr=canon_eq(eq);req.extend(rr)
                    if ce in forbidden_keys:
                        req.extend(forbidden_keys[ce]);continue
                    j=bindex.get(ce)
                    if j is None:
                        j=len(branches);bindex[ce]=j;branches.append(eq)
                    mask|=1<<j
                masks.append(mask);reqs.append(req)
            assert 0 not in missing
            missingmask=sum(1<<i for i in missing)
            def candidate(rhs,inds,cs=1):
                nonlocal best
                mask=0
                for i in inds:
                    if i:mask|=masks[i]
                score=(mask.bit_count(),cs,sum(ns))
                if best is None or score<best[0]:
                    req=[rhs];chosen=[]
                    for i in inds:
                        if i:req.extend(reqs[i])
                    while mask:
                        bit=mask&-mask;mask-=bit;eq=branches[bit.bit_length()-1];chosen.append(eq);req.extend(canon_eq(eq)[1])
                    best=(score,chosen,req)
            # Every row in this union is forbidden for at least one valid Q.
            # Its integer identity is itself a one-row dual if all identically
            # missing columns vanish. No need to run Gaussian elimination.
            for mask,inds,row in sparse:
                if mask&missingmask:continue
                candidate(1,inds)
                if best[0][0]==0:break
            if best is not None and best[0][0]<=1:break
            # A combination of multiple rows may yield an even smaller tree.
            for Q,A in mats:
                M=[tuple(row[i] for i in missing) for row in A]
                if not mod_dual(M,p or 65537,False):continue
                ans=mod_dual(M,p) if p else exact_dual(M)
                if ans is None:continue
                rhs,cert=ans
                alpha=[sum(v*A[j][i] for j,v in cert.items()) for i in range(len(rows))]
                if p:alpha=[v%p for v in alpha]
                assert alpha[0]==rhs and all(alpha[i]==0 for i in missing)
                candidate(rhs,tuple(i for i,a in enumerate(alpha) if a),len(cert))
                if best[0][0]==0:break
            if best is not None and best[0][0]<=2:break
        if best is None:
            stats['unresolved']+=1;leaves.append((den,forms));memo[key]=False;return False
        _,branches,req=best
        for x in req:record(x)
        stats['duals']+=1;stats['branches']+=len(branches);ok=True
        for eq in branches:
            if not go(*fix_int(den,forms,eq,p)):
                ok=False
                if stop_first:break
        memo[key]=ok;return ok
    ok=go(*integer_forms(initial,p))
    return ok,stats,primes,leaves

# A57's frozen integration: all 531 directly certified except these indices.
FAILED={0:{38,39,44,45},1:set(),2:{58,60,70,71,91,92,95,96,112,114,120,121},3:set()}
# Eight impossible by residual m_i<=p-2; two successful genuine-defect replays.
VOID={0:{44,45},1:set(),2:{70,71,95,96,120,121},3:set()}
REPLAY={0:set(),1:set(),2:{91,114},3:set()}

def a21key(E,mm,g,e):
    out=[]
    for pp in perms(E):
        n=[0]*4
        for i,j in enumerate(pp):n[j]=mm[i]
        out.append((tuple(n),pp[g],pp[e],2))
    return min(out)

@lru_cache(None)
def a21indices(E):
    out=set()
    for mm in product(range(-1,3),repeat=4):
        if sum(max(0,x) for x in mm)>2 or -1 not in mm:continue
        for g in range(4):
            if mm[g]!=-1:continue
            for e in range(4):
                if mm[e]==0:continue
                out.add(a21key(E,mm,g,e))
    arr=sorted(out,key=lambda P:(sum(max(0,x) for x in P[0]),P));assert len(arr)==(93,65,243,130)[ES.index(E)]
    return {P:i for i,P in enumerate(arr)}

def transfer_index(E,key):
    di,label,desc,g,cap,sole=key
    mm=[];inactive=[];j=4
    for i,x in enumerate(desc):
        eps,lo,hi,q,ns=x
        if i==di:
            if label in ('large-common','one-common-pair'):mm.append(-1)
            elif label in ('one-common-bit','no-common-bit'):mm.append(1)
            else:mm.append(2)
        elif x==(1,0,None,0,()):mm.append(-1)
        else:
            assert len(ns)==1 and ns[0]==2*q+1
            mm.append(q)
            if q==0:inactive.append(j)
        j+=len(ns)
    assert sum(max(0,x) for x in mm)<=2 and mm[g]==-1
    # The canonical residual g may be discarded in nonsole dedup, so use any
    # g with >=3 guaranteed ordinary common pairs. If there is only one
    # majority, its full mass >=p-2>=9 guarantees even four splits.
    candidates=[a21indices(E)[a21key(E,tuple(mm),gg,di)] for gg in range(4) if mm[gg]==-1 and cap[gg]>=3]
    assert candidates
    return tuple(candidates),tuple(inactive)

def restrict_initial(f,zero):
    if zero is None:return f
    den,forms=integer_forms(f,0);eq=forms[zero]
    if not any(eq[1:]):
        if eq[0]:
            assert not any(q>=11 for q in pf(eq[0]));return None
        return f
    k=next(i for i in range(1,len(eq)) if eq[i]);assert not any(q>=11 for q in pf(eq[k]))
    den,forms=fix_int(den,forms,eq,0)
    return tuple(tuple(F(x,den) for x in row) for row in forms)

def run_transfer():
    ap=argparse.ArgumentParser();ap.add_argument('--shape',type=int,required=True);ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int,default=100000);ap.add_argument('--shards',type=int,default=1);ap.add_argument('--shard',type=int,default=0);args=ap.parse_args()
    E=ES[args.shape];arr=[];seen=set();ordered=0
    for key,f,b,s in cases(E,3):
        ordered+=1
        if not canonical_residual(E,key):continue
        k=(key[0],key[1],key[2],key[3] if key[-1] else -1,key[4],key[-1])
        if k in seen:continue
        seen.add(k);arr.append((key,f,b,s))
    direct=[];transferred=0;void=0;holes=Counter()
    for j,(key,f,b,s) in enumerate(arr):
        indices,inactive=transfer_index(E,key)
        if any(i in VOID[args.shape] for i in indices):
            # With one minority pair and one majority type, total mass p
            # forces that majority type to have p-1 pairs.
            assert all(i in VOID[args.shape] for i in indices);void+=1;continue
        if any(i not in FAILED[args.shape] or i in REPLAY[args.shape] for i in indices):
            # Genuine-defect replay requires the exception to be majority
            # and rho!=1; those precise indices have e=g and large-common.
            if all(i in FAILED[args.shape] for i in indices):assert key[1]=='large-common'
            transferred+=1
            for z in inactive:
                ff=restrict_initial(f,z)
                if ff is not None:direct.append((j,z,key,ff,b,s))
        else:
            holes[indices]+=1;direct.append((j,None,key,f,b,s))
    print('CASES',len(arr),'ORDERED',ordered,'transferred',transferred,'void',void,'holes',dict(holes),'direct branches',len(direct),flush=True)
    allstats=Counter();exc=set();bad=[];t=time.time();done=0
    for jj,(j,z,key,f,b,s) in enumerate(direct):
        if jj<args.start or jj>=args.end or jj%args.shards!=args.shard:continue
        ok,stats,primes,leaves=solve_fast(f,b,s,stop_first=True)
        allstats.update(stats);exc.update(primes)
        if ok:
            for p in sorted(primes):
                ans,ss,_,ll=solve_fast(f,b,s,p,stop_first=True);allstats.update(ss)
                if not ans:ok=False;leaves=ll;print('MOD FAIL',jj,j,z,p,flush=True);break
        if not ok:bad.append((jj,j,z));print('UNRESOLVED',jj,j,z,key,'leaf',leaves[:1], 'stats',dict(stats),flush=True)
        done+=1
        if done%5==0:print('at',jj,'original',j,'bad',len(bad),'stats',dict(allstats),'seconds',round(time.time()-t,1),flush=True)
    print('DONE',args.shape,'tested',done,'bad',bad,'stats',dict(allstats),'primes',sorted(exc),'seconds',round(time.time()-t,1),flush=True)
    if bad:raise SystemExit(1)
    print('PASS: all assigned transfer branches',flush=True)
if __name__=='__main__':run_transfer()
