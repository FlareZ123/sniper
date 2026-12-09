#!/usr/bin/env python3
"""Exact dual-loss + gap-spectral CNF for the degree-four H4 residuals.
LP/eigenvalues only propose multipliers, partitions and disjunctions.
Each successful UNSAT is checked by the independent A26 RUP checker."""
from pathlib import Path
import sys,math,random,json,hashlib,gzip,subprocess,time,argparse,heapq
from collections import Counter
from itertools import combinations
from fractions import Fraction as F
import numpy as np
from pysat.solvers import Glucose3
here=Path(__file__).resolve().parent;h26=here.parent/'agent26_h4'
sys.path[:0]=[str(h26),str(here.parent)]
import reprice5 as a
a.S=4
import residual_sat as phase
import gap_spectral_agent4 as gap
SCALE=10**9
D=a.D
PARAMS=[(F(e,20),F(t,20)) for t in (0,1,3,6,9) for e in range(2,19,2)]
def cover(bad,weights,seed):
    """Deterministic disjoint incompatible partition; arbitrary order is valid."""
    n=len(weights);rng=random.Random(seed)
    order=sorted(range(n),key=lambda i:(-max(0,weights[i]),-bad[i].bit_count(),rng.random()))
    groups=[]
    for i in order:
        fit=[G for G in groups if all((bad[i]>>j)&1 for j in G)]
        if fit:min(fit,key=lambda G:(max(0,weights[i]-max([0]+[weights[j] for j in G])),-len(G))).append(i)
        else:groups.append([i])
    assert sorted(i for G in groups for i in G)==list(range(n))
    assert all((bad[i]>>j)&1 for G in groups for i,j in combinations(G,2))
    return groups
def best_covers(bad,weights,k=2):
    out=[];seen=set()
    for seed in range(12):
        G=cover(bad,weights,911+seed);key=tuple(sorted(tuple(sorted(H)) for H in G))
        if key in seen:continue
        seen.add(key);out.append((sum(max([0]+[weights[i] for i in H]) for H in G),G))
    return sorted(out,key=lambda a:a[0])[:k]
class CNF:
    def __init__(self,n,C):self.n=n;self.C=list(C);self.guard=None
    def new(self):self.n+=1;return self.n
    def add(self,*l):
        self.C.append(([self.guard] if self.guard is not None else [])+list(l))
    def sparse_loss(self,G,weights,K,offset,cap=180,exact=False):
        """Group loss max(0,max r_i) - selected r_i; round each down.
        A sparse generalized totalizer only represents attainable thresholds.
        Every genuine threshold assignment extends to an accepting CNF model."""
        if K<0:self.add();return
        q=1 if exact else max(1,(K+cap-1)//cap)
        B=K//q;over=B+1
        heap=[];serial=0
        for H in G:
            M=max([0]+[weights[i] for i in H])
            none=min(over,M//q)
            loss={i:min(over,(M-weights[i])//q) for i in H}
            vals=sorted(set([none]+list(loss.values()))-{0})
            L={t:self.new() for t in vals}
            for t,v in L.items():
                if none>=t:self.add(v,*[offset+i for i in H if loss[i]<t])
                else:
                    for i in H:
                        if loss[i]>=t:self.add(-(offset+i),v)
            for s,t in zip(vals,vals[1:]):self.add(-L[t],L[s])
            if L:heapq.heappush(heap,(len(L),serial,L));serial+=1
        if not heap:return
        while len(heap)>1:
            _,_,L=heapq.heappop(heap);_,_,R=heapq.heappop(heap)
            vals=sorted({min(over,s+t) for s in [0,*L] for t in [0,*R]}-{0})
            Z={t:self.new() for t in vals}
            for s,u in L.items():self.add(-u,Z[s])
            for t,v in R.items():self.add(-v,Z[t])
            for s,u in L.items():
                for t,v in R.items():self.add(-u,-v,Z[min(over,s+t)])
            for s,t in zip(vals,vals[1:]):self.add(-Z[t],Z[s])
            heapq.heappush(heap,(len(Z),serial,Z));serial+=1
        Z=heap[0][2]
        if over in Z:self.add(-Z[over])
        return (q,B)
def add_duals(cnf,R,bad,score,lam,T,offset,manifest,tag,k=2):
    red=[D*c for c in score];budget=0
    for row,b,l in zip(R.rows,R.rhs,lam):
        assert l>=0
        budget+=b*l
        for i,v in enumerate(row):red[i]-=l*v
    for M,G in best_covers(bad,red,k):
        K=M+budget-D*T
        enc=cnf.sparse_loss(G,red,K,offset)
        manifest.append({'tag':tag,'dual':[(i,l) for i,l in enumerate(lam) if l],
                         'groups':G,'M':str(M),'K':str(K),'encoding':enc})
    return
def spectral_proposals(base,V,x):
    F0=[w for w in base if 'a' in w];W=F0+V
    z=np.r_[np.ones(len(F0)),x];pro=[]
    for e,t in PARAMS:
        K=gap.K2(e,t);A=np.zeros((2,2))
        for w,y in zip(W,z):
            p,q,*_=gap.info(w);g=float(gap.gamma(w,e,t))*float(y)
            for i in range(2):A[i,q]+=float(K[i][p])*g
        u,v,w,d=A.ravel();rho=(u+d+math.sqrt((u-d)**2+4*v*w))/2
        if rho<1.005 or v<=0 or w<=0:continue
        eta=F(float((rho-u)/v)).limit_denominator(10000)
        if eta<=0:continue
        # Coefficients and residual RHS are computed rationally, not by LP floats.
        rows=[]
        for i in range(2):
            VEC=(F(1),eta)
            def mass(w):
                p,q,*_=gap.info(w)
                return gap.gamma(w,e,t)*K[i][p]*VEC[q]/VEC[i]
            rhs=int(SCALE*(1-sum(mass(w) for w in F0))) if sum(mass(w) for w in F0)<=1 else -1
            r=tuple(int(SCALE*mass(w)) for w in V)
            if rhs>=0 and np.dot(r,x)<=rhs+100:break
            rows.append((r,rhs))
        if len(rows)==2:pro.append((rho,e,t,eta,rows))
    return sorted(pro,key=lambda a:-a[0])[:2]
def run(ids,B,orientation,budget,out,root):
    tick=time.monotonic();base=list(map(a.decode,ids))
    assert B==a.g(4,4)-1-sum(map(a.cost,base))
    if orientation=='column':base=[w[::-1] for w in base]
    F0=[w for w in base if 'a' in w]
    result={'root':root,'orientation':orientation,'base':ids,'B':B}
    if not a.sparse(base) or not phase.functional(F0,2):
        return {**result,'status':'PHASE_CONFLICT'}
    V=[w for w in a.candidates(base) if phase.functional(F0+[w],2)]
    if not V:return {**result,'status':'EMPTY_POOL' if B>=0 else 'WITNESS'}
    R=a.Rows(len(V));score=list(map(a.cost,V));T=B+1
    for row,b in a.prices(base,V,a.XS):R.add(row,b)
    for i in (1,2):
        for j in range(1,5):R.unit([k for k,w in enumerate(V) if a.info(w)[:2]==(i,j)],1-sum(a.info(w)[:2]==(i,j) for w in base))
    a.slot_rows(R,base,V,'row',5,4,1)
    bad=a.graph(R,base,V,'row')
    U,red,x,lam=R.dual(V)
    if U<D*T:return {**result,'status':'DUAL_VERIFIED','bound':str(U),'stage':'ordinary'}
    # New fixed-base resolvent inequalities. Each coefficient is rational rounded down.
    for e,t in PARAMS:
        for row,b in gap.resolvent_rows(V,e,t,F0,scale=SCALE):R.add(row,b)
    U,red,x,lam=R.dual(V)
    for _ in range(4):
        nc=a.clique_cuts(R,bad,x)
        if not nc or U<D*T:break
        U,red,x,lam=R.dual(V)
    if U<D*T:return {**result,'status':'DUAL_VERIFIED','bound':str(U),'stage':'gap'}
    terms=a.slot_rows(R,base,V,'row',5,4,2)
    if a.product_cuts(R,terms,x,bad)+a.rectangle_cuts(R,terms,x,bad,V):
        U,red,x,lam=R.dual(V)
    if U<D*T:return {**result,'status':'DUAL_VERIFIED','bound':str(U),'stage':'product'}
    words=F0+V;K=len(F0);n,C=phase.phase_cnf(words,2);cnf=CNF(n,C);offset=K+1
    for i in range(K):cnf.add(i+1)
    for i,j in combinations(range(len(V)),2):
        if (bad[i]>>j)&1:cnf.add(-(offset+i),-(offset+j))
    manifest=[]
    # Exact unrounded score threshold. Other cuts only strengthen this.
    M,G=best_covers(bad,score,1)[0]
    cnf.sparse_loss(G,score,M-T,offset,exact=True)
    add_duals(cnf,R,bad,score,lam,T,offset,manifest,'base',2)
    # Each chosen spectral split is an exhaustive disjunction of two rational rows.
    # Encode both conditional dual-loss consequences guarded by one fresh selector.
    for rho,e,t,eta,rows in spectral_proposals(base,V,x):
        z=cnf.new()
        for i,(r,b) in enumerate(rows):
            cnf.guard=-z if i==0 else z
            if b<0:cnf.add();continue
            R2=a.Rows(len(V))
            for rr,bb in zip(R.rows,R.rhs):R2.add(rr,bb)
            R2.add(r,b);U2,red2,x2,lam2=R2.dual(V)
            add_duals(cnf,R2,bad,score,lam2,T,offset,manifest,('spectral',str(e),str(t),str(eta),i),1)
        cnf.guard=None
    result.update(pool=len(V),vars=cnf.n,clauses=len(cnf.C),dual_bound=str(U))
    data=('p cnf %d %d\n'%(cnf.n,len(cnf.C))+''.join(' '.join(map(str,c))+' 0\n' if c else '0\n' for c in cnf.C)).encode()
    result['cnf_sha256']=hashlib.sha256(data).hexdigest()
    with Glucose3(bootstrap_with=cnf.C,with_proof=True) as solver:
        if budget:solver.conf_budget(budget);ans=solver.solve_limited(expect_interrupt=True)
        else:ans=solver.solve()
        result['solver']=solver.accum_stats()
        if ans is None:return {**result,'status':'CAP','seconds':round(time.monotonic()-tick,2)}
        if ans:
            model={i for i in solver.get_model() if i>0}
            assert all(any((i>0)==(abs(i) in model) for i in c) for c in cnf.C)
            U0=[w for i,w in enumerate(V,offset) if i in model]
            assert a.sparse(base+U0) and phase.functional(F0+U0,2) and phase.sp(['bb']+F0+U0)
            assert sum(map(a.cost,U0))>=T
            return {**result,'status':'WITNESS','words':['bb']+F0+U0,'score':sum(map(a.cost,U0))}
        proof=solver.get_proof() or []
    if not proof or proof[-1].strip()!='0':proof.append('0')
    pbytes=('\n'.join(proof)+'\n').encode()
    stem=out/f'{root}-{orientation}';cf=Path(str(stem)+'.cnf');pf=Path(str(stem)+'.drup')
    cf.write_bytes(data);pf.write_bytes(pbytes)
    chk=subprocess.run([str(h26/'rup'),str(cf),str(pf)],capture_output=True,text=True,timeout=300)
    result['check']=chk.stdout.strip() if chk.returncode==0 else chk.stderr.strip()
    result['proof_sha256']=hashlib.sha256(pbytes).hexdigest()
    result['status']='RUP_VERIFIED' if chk.returncode==0 and chk.stdout.startswith('VERIFIED RUP ') else 'PROOF_REJECTED'
    result['seconds']=round(time.monotonic()-tick,2)
    if result['status']=='RUP_VERIFIED':
        for path,content in ((cf,data),(pf,pbytes)):
            with open(str(path)+'.gz','wb') as f:
                with gzip.GzipFile(fileobj=f,mode='wb',mtime=0) as g:g.write(content)
            path.unlink()
        (Path(str(stem)+'.manifest.json')).write_text(json.dumps({'base':base,'V':V,'rows':R.rows,'rhs':R.rhs,'dual_loss':manifest},separators=(',',':')))
    return result
def main():
    p=argparse.ArgumentParser();p.add_argument('--shard',type=int,required=True);p.add_argument('--shards',type=int,default=8);p.add_argument('--budget',type=int,default=500000);p.add_argument('--out',default='results');p.add_argument('--root',type=int);a0=p.parse_args()
    roots=json.load(open(here/'roots_s4.json'))['roots'];out=Path(a0.out);out.mkdir(exist_ok=True,parents=True)
    jobs=[(i,o) for i in range(len(roots)) for o in ('row','column')]
    jobs=jobs[a0.shard::a0.shards] if a0.root is None else [(a0.root,o) for o in ('row','column')]
    stats=Counter();print('JOBS',len(jobs),flush=True)
    with (out/'summary.jsonl').open('w',buffering=1) as f:
        for i,o in jobs:
            try:row=run(roots[i][0],roots[i][1],o,a0.budget,out,i)
            except Exception as exc:row={'root':i,'orientation':o,'status':'ERROR','error':repr(exc)}
            s=json.dumps(row,separators=(',',':'));f.write(s+'\n');print(s,flush=True);stats[row['status']]+=1
            if row['status']=='WITNESS':raise SystemExit(2)
    print('DONE',dict(stats),flush=True)
    return int(any(stats[k] for k in ('CAP','ERROR','PROOF_REJECTED','WITNESS')))
if __name__=='__main__':raise SystemExit(main())
