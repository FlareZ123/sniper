#!/usr/bin/env python3
"""Computer-assisted q<=5 theorem. SciPy proposes LP branches and duals;
all infeasibility leaves are checked in exact integer arithmetic.
Run from any directory; C++20 compiler and scipy required.
"""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
os.environ['OMP_NUM_THREADS']='1'
import argparse, hashlib, json, math, subprocess, tempfile, warnings
from fractions import Fraction
from itertools import combinations, permutations
from multiprocessing import Pool
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
warnings.filterwarnings('ignore',message='Unrecognized options detected')
Q=5; N=1<<Q; TOP=N-1
FULL=(1<<N)-1
OPTS={'threads':1}

def require(p,msg='certificate failure'):
    if not p: raise ValueError(msg)

def dual_certificate(A,b):
    """Only exact integer combinations count as contradictions."""
    m,k=A.shape
    D=np.vstack([A.T,b]); target=np.r_[np.zeros(k),-1]
    for method in ('highs-ds','highs-ipm'):
        d=linprog(np.ones(m),A_eq=D,b_eq=target,bounds=(0,None),method=method,options=OPTS)
        if not d.success: continue
        for lim in (10000,1000000,100000000):
            v=[(i,Fraction(float(y)).limit_denominator(lim)) for i,y in enumerate(d.x) if abs(y)>1e-10]
            if not v: continue
            den=math.lcm(*(y.denominator for _,y in v))
            c=[(i,int(y*den)) for i,y in v if y]
            if not c or any(y<=0 for i,y in c): continue
            g=math.gcd(*(y for _,y in c)); c=[(i,y//g) for i,y in c]
            if any(sum(y*int(A[i,j]) for i,y in c) for j in range(k)): continue
            if sum(y*int(b[i]) for i,y in c)>=0: continue
            return c
    raise ValueError('LP infeasibility not certified exactly')

def base_system(F):
    S=np.array(F,dtype=np.int64); I=np.eye(len(F),dtype=np.int64); ix={a:i for i,a in enumerate(F)}
    base=[(-I[i],-1) for i in range(len(F))]
    if 0 in ix: base.append((I[ix[0]],1))
    for i in range(Q): base.append((2*((S&(1<<i))>0).astype(np.int64)-1,-1))
    return S,I,ix,base

def system(F,strong=False):
    S,I,ix,base=base_system(F); disj=[]
    heavy={t:1-2*((S&t)==S).astype(np.int64) for t in F}
    for a,b in combinations(F,2):
        if a&b in (a,b): continue
        light=2*(((S&a)==a)|((S&b)==b)).astype(np.int64)-1
        join=I[ix[a]]+I[ix[b]]-I[ix[a|b]]
        disj.append(((light,1),(join,1)))
        if strong:
            cand=[t for t in F if t&a!=a and t&b!=b]
            maximal=[t for t in cand if not any(t!=u and t&u==t for u in cand)]
            disj.append(tuple((heavy[t],1) for t in maximal)+((join,1),))
    if strong:
        # Every nonempty support has >=3 active essential labels, hence
        # >=3 heavy principal ideals not containing it.
        for a in F:
            if not a: continue
            cand=[t for t in F if t&a!=a]
            if len(cand)<3:
                base.append((np.zeros(len(F),dtype=np.int64),-1)); continue
            for p,q in combinations(cand,2):
                # Only up-closed omitted pairs can contain all heavy labels.
                if any(t not in (p,q) and (t&p==p or t&q==q) for t in cand): continue
                disj.append(tuple((heavy[t],1) for t in cand if t not in (p,q)))
    return base,disj

def prove(base,disj):
    A0=np.array([a for a,b in base],dtype=np.int64); b0=np.array([b for a,b in base],dtype=np.int64)
    L=np.array([a for d in disj for a,b in d],dtype=np.int64)
    R=np.array([b for d in disj for a,b in d],dtype=np.int64)
    offs=np.cumsum([0]+[len(d) for d in disj[:-1]])
    stack=[(A0,b0,0)]; nodes=leaves=depth_max=maxcoef=0; digest=hashlib.sha256()
    while stack:
        A,b,depth=stack.pop();nodes+=1;depth_max=max(depth_max,depth)
        res=linprog(np.zeros(A.shape[1]),A_ub=A,b_ub=b,bounds=(None,None),method='highs',options=OPTS)
        if res.status==2:
            c=dual_certificate(A,b);leaves+=1;maxcoef=max(maxcoef,max(y for i,y in c))
            digest.update(json.dumps(['c',c],separators=(',',':')).encode()); continue
        require(res.success,'LP search error: '+res.message)
        if not disj: return None
        v=np.minimum.reduceat(L@res.x-R,offs)
        candidates=np.flatnonzero(v>1e-7)
        if not len(candidates): return None
        k=max(candidates,key=lambda i:(-len(disj[i]),v[i]))
        digest.update(json.dumps(['b',int(k),len(disj[k])],separators=(',',':')).encode())
        # Every alternative of the mathematically necessary disjunction
        # is searched, irrespective of how the floating LP picked it.
        for a,r in disj[k]: stack.append((np.vstack([A,a]),np.r_[b,r],depth+1))
    return [nodes,leaves,depth_max,maxcoef,digest.hexdigest()]

def check_family(mask):
    F=[i for i in range(N) if mask>>i&1]
    p=prove(*system(F))
    if p is not None: return mask,1,p
    p=prove(*system(F,True))
    require(p is not None,'unresolved support family '+str(mask))
    return mask,2,p

# Full Boolean families have an independent, very small pattern check.
# Light K iff 2*U(K)-n<=1; only K of size <=3 can be light.
PAIR=[x for x in range(N) if x.bit_count()==2]; TRI=[x for x in range(N) if x.bit_count()==3]; V=[1<<i for i in range(Q)]
PERMS=[tuple(sum(1<<p[i] for i in range(Q) if s&(1<<i)) for s in range(N)) for p in permutations(range(Q))]
def canonical(L): return min(sum(1<<p[s] for s in L) for p in PERMS)

def patterns():
    seen=set(); labeled=0
    for pm in range(1<<len(PAIR)):
        pairs=[p for j,p in enumerate(PAIR) if pm>>j&1]
        if any(sum(bool(p&v) for p in pairs)<2 for v in V): continue
        triples=[t for t in TRI if all(p in pairs for p in PAIR if p&t==p)]
        for tm in range(1<<len(triples)):
            ts=[t for j,t in enumerate(triples) if tm>>j&1]
            if any((TOP^t)&(TOP^u)==0 for t,u in combinations(ts,2)): continue
            L=[0]+V+pairs+ts; labeled+=1; seen.add(canonical(L))
    require(labeled==1918 and len(seen)==48,'pattern count mismatch')
    return sorted(seen)

def pattern_system(F,pat):
    S,I,ix,base=base_system(F); L=[s for s in range(N) if pat>>s&1]
    for K in range(1,N):
        row=2*((S&K)>0).astype(np.int64)-1
        base.append((row,1) if K in L else (-row,-2))
    for a,b in combinations(F,2):
        if a&b in (a,b): continue
        if not any(K&a and K&b for K in L): base.append((I[ix[a]]+I[ix[b]]-I[ix[a|b]],1))
    return base

def check_boolean():
    special=sum(1<<s for s in range(N) if s.bit_count()<=2)
    out=[]
    for pat in patterns():
        if pat==special: continue # eliminated by analytic top-three argument
        for F in (list(range(1,N)),list(range(N))):
            p=prove(pattern_system(F,pat),[])
            require(p is not None,'unresolved Boolean pattern '+str(pat));out.append([len(F),pat,p])
    require(len(out)==94)
    return out

def family_masks():
    source=Path(__file__).with_name('right_regular_band_q5_families_agent1.cpp')
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'families')
        subprocess.run(['g++','-std=c++20','-O3',str(source),'-o',exe],check=True)
        r=subprocess.run([exe],check=True,capture_output=True,text=True)
    print(r.stderr.strip(),flush=True)
    masks=[int(s) for s in r.stdout.splitlines()]
    require(masks==sorted(set(masks)) and len(masks)==27487 and masks[-2:]==[FULL-1,FULL], 'family enumeration mismatch')
    return masks[:-2]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--jobs',type=int,default=8);ap.add_argument('--report',type=Path);args=ap.parse_args()
    masks=family_masks(); boolean=check_boolean(); print('PASS 94 exact Boolean pattern certificates; 2 analytic cases',flush=True)
    out=[]
    with Pool(args.jobs) as pool:
        for r in pool.imap_unordered(check_family,masks,chunksize=8):
            out.append(r)
            if len(out)%1000==0:print('checked',len(out),'families',flush=True)
    out.sort(); require([r[0] for r in out]==masks)
    stats={}
    for stage in (1,2):
        q=[r[2] for r in out if r[1]==stage]
        stats[stage]={'families':len(q),'nodes':sum(v[0] for v in q),'leaves':sum(v[1] for v in q),'max_depth':max(v[2] for v in q),'max_coefficient':max(v[3] for v in q)}
    report={'stats':stats,'boolean':boolean,'families':out}
    raw=json.dumps(report,separators=(',',':'),sort_keys=True).encode()
    print('PASS',len(out),'non-Boolean orbits',json.dumps(stats,sort_keys=True),'report_sha256',hashlib.sha256(raw).hexdigest(),flush=True)
    if args.report:args.report.write_bytes(raw+b'\n')

if __name__=='__main__':main()
