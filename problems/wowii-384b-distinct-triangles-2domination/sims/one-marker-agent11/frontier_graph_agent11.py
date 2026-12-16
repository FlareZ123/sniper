#!/usr/bin/env python3
"""One-marker graph refutation extension; no SAT decision is accepted without RUP.
Rows in frontier.txt are h, (a,u,z,b,s,t), endpoint types, k, allowed leaf classes.
The rows are the disjoint grouping of the 172 retained stage-3 branches.
"""
from itertools import combinations
from pathlib import Path
import argparse, concurrent.futures, hashlib, subprocess, sys, os, time
HERE=Path(__file__).resolve().parent
SIMS=HERE.parent
sys.path.insert(0,str(SIMS))
from leaf_model_agent36 import LeafModel

def records():
    out=[]
    for line in (HERE/'frontier.txt').read_text().splitlines():
        if not line or line.startswith('#'):continue
        h,p,br,k,anc=line.split()
        out.append((int(h),tuple(map(int,p)),br,int(k),tuple(map(int,anc.split(',')))))
    assert len(out)==60 and len({r[:2] for r in out})==22 and sum(len(r[-1]) for r in out)==172
    assert len({r[:-1] for r in out})==len(out)
    return out

def add_strong_cut(M,S):
    F=M.F; W=M.W; q=M.q; S=set(S)
    if len(S)<q: S=set(W)-S
    mask=sum(1<<v for v in S)
    if mask in M.cutseen:return
    M.cutseen.add(mask)
    alt={uv for uv in combinations(W,2) if (uv[0] in S)!=(uv[1] in S)}
    if alt==M.basecut:return
    lhs=F.total([M.E[e] for e in sorted(M.basecut-alt)])
    rhs=F.total([M.E[e] for e in sorted(alt-M.basecut)])
    F.require_ge(lhs,rhs,int(len(S)>q))
    if len(S)!=q:return
    a,u,z,b,s,t=M.prof; base_t=a+u+z
    more=F.OR(*(F.AND(F.ge(lhs,k+1),F.le(rhs,k)) for k in range(len(rhs)+1)))
    tight=[];heavy=[]
    for v in sorted(S):
        outside=[M.edge(v,x) for x in sorted(set(W)-S)]+[M.edge(v,x) for x in M.P]
        inside=[M.edge(v,x) for x in sorted(S-{v})]+[M.edge(v,x) for x in M.P]
        ot=F.total(outside,3);it=F.total(inside,2)
        tight.append(F.eq(ot,2));heavy.append(F.AND(F.ge(ot,3),F.ge(it,2)))
    ts=F.total(tight,base_t+1);hs=F.total(heavy,s)
    F.add(more,F.ge(ts,base_t))
    F.add(more,F.ge(ts,base_t+1),F.ge(hs,s))

def exact_labels(M):
    F=M.F; h=M.h
    tr=[[] for _ in range(h)]
    for x,y,z in combinations(range(h),3):
        t=F.AND(M.edge(x,y),M.edge(x,z),M.edge(y,z))
        for v in (x,y,z):tr[v].append(t)
    totals=[F.total(tr[v]+([F.T] if v in M.P else [])) for v in range(h)]
    for v,U in enumerate(totals):
        for k,r in enumerate(M.tau[v],1):
            F.add(-r,F.ge(U,k));F.add(r,-F.ge(U,k))
    for x,y in combinations(range(h),2):
        X,Y=totals[x],totals[y]
        if M.cls[x]==M.cls[y] and y<M.w:
            if y==x+1:F.require_ge(Y,X,1)
        else:
            for k in range(2,min(len(X),len(Y))+1):F.add(-F.ge(X,k),-F.ge(Y,k),F.ge(X,k+1),F.ge(Y,k+1))
    return M

def extend(M,row,depth=2,exact=True):
    h,p,br,k,anc=row
    F=M.F;A=M.A;B=M.B;P=M.P;L=M.leaf;W=M.W
    high={v:F.ge(M.I[v],2) for v in A if M.cls[v]==3}
    F.add(F.eq(F.total(list(high.values())),k))
    # The old heavy class is still rank-ordered. The split is a cardinality,
    # not a fixed order on heavy vertices, so no additional symmetry is assumed.
    for v in range(h):
        c=M.cls[v]
        if c==3:
            if 3 not in anc:F.add(-L[v],-high[v])
            if 4 not in anc:F.add(-L[v],high[v])
        else:
            j=({0:0,1:1,2:2,4:5,5:6,6:7,7:8}[c] if v<M.w else 9+P.index(v))
            if j not in anc:F.add(-L[v])
    if br[0]==br[1]:assert (9 in anc)==(10 in anc), 'marker order requires symmetric anchor allowance'
    # Explicit graph-level versions of the near-cut packing obstructions.
    # Each gate is equivalent to the local failure condition, unlike the
    # one-way witness clauses used for the general unit-set enumeration.
    own={v:F.total([M.edge(v,x) for x in (A if v in A else B) if x!=v]+[M.edge(v,x) for x in P]+[L[v]],3) for v in W}
    cross={v:F.total([M.edge(v,x) for x in (B if v in A else A)]+[M.edge(v,x) for x in P]+[L[v]],4) for v in W}
    tightA=[x for x in A if M.cls[x] in (0,1,2)]
    for y in B:
        guards=[F.AND(M.edge(x,y),-L[x]) for x in tightA]
        F.add(-F.ge(own[y],2),*guards)
    for x,y in combinations(A,2):
        # B + x + y, with neither marker endpoint selected.
        fail=[F.le(own[x],1),F.le(own[y],1),
              F.AND(M.edge(x,y),F.OR(F.eq(own[x],2),F.eq(own[y],2)))]
        for b in B:
            ex=M.edge(x,b);ey=M.edge(y,b)
            fail.extend((F.AND(F.eq(cross[b],2),F.OR(ex,ey)),F.AND(F.eq(cross[b],3),ex,ey)))
        F.add(*fail)
    for x in A:
        # B + pair + x. B has c>=2; failure is an unanchored c=2
        # neighbor of x, or the selected pair or x itself fails.
        f=[F.le(F.total([M.edge(x,y) for y in A if y!=x]+[L[x]],2),1)]
        for b in B:f.append(F.AND(F.eq(M.C[b],2),-L[b],M.edge(x,b)))
        for v in P:f.append(F.AND(-L[v],*(-M.edge(v,y) for y in A if y!=x)))
        F.add(*f)
    for d in range(1,depth+1):
        for X in combinations(W,d):add_strong_cut(M,set(A)^set(X))
    if exact:exact_labels(M)
    return M

def build(i,near=2,depth=2,exact=True):
    row=records()[i];h,p,br,k,anc=row
    return extend(LeafModel(h,1,p,near,0,False,br),row,depth,exact)

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def solve(arg):
    i,near,depth,exact,seconds,solver,work=arg
    D=work/str(i);D.mkdir(parents=True,exist_ok=True)
    cnf=D/'in.cnf';proof=D/'out.drat';proof.unlink(missing_ok=True)
    M=build(i,near,depth,exact);M.F.dimacs(cnf);del M
    row=records()[i]
    try:
        cmd=([str(HERE/'cdcl'),str(cnf),str(proof),str(seconds),str(2+row[0]*(row[0]-1)//2+row[0])]
             if solver=='c' else [sys.executable,str(SIMS/'z3sat_producer_agent36.py'),str(cnf),str(proof),str(seconds*1000)])
        env=dict(os.environ,NOMIN='1');env.pop('SEED',None)
        r=subprocess.run(cmd,capture_output=True,text=True,timeout=seconds+60,env=env)
        (D/'solver.txt').write_text(r.stdout+'\n'+r.stderr)
        if not ('RESULT -1' in r.stdout or ' unsat ' in r.stdout):return i,'OPEN',r.stdout.splitlines()[0] if r.stdout else r.stderr[:200]
        r=subprocess.run([str(HERE/'rup'),str(cnf),str(proof)],capture_output=True,text=True,timeout=seconds*3+60)
        if r.returncode==0 and 'PASS' in r.stdout:return i,'PASS',sha(cnf),sha(proof),r.stdout.strip()
        return i,'REJECTED',r.stdout,r.stderr
    except subprocess.TimeoutExpired:return i,'TIMEOUT'

def main():
    p=argparse.ArgumentParser();p.add_argument('--cases',default='all');p.add_argument('--near',type=int,default=2);p.add_argument('--depth',type=int,default=2);p.add_argument('--saturated',action='store_true');p.add_argument('--seconds',type=int,default=60);p.add_argument('--jobs',type=int,default=4);p.add_argument('--solver',choices=('c','z'),default='c');p.add_argument('--work',type=Path,default=HERE/'work');p.add_argument('--build',type=int)
    a=p.parse_args()
    if a.build is not None:
        M=build(a.build,a.near,a.depth,not a.saturated);M.F.dimacs(a.work);print(M.F.n,len(M.F.finish()));return
    ids=list(range(len(records()))) if a.cases=='all' else [int(x) for x in a.cases.split(',')]
    jobs=[(i,a.near,a.depth,not a.saturated,a.seconds,a.solver,a.work) for i in ids]
    with concurrent.futures.ProcessPoolExecutor(a.jobs) as ex:
        for f in concurrent.futures.as_completed([ex.submit(solve,j) for j in jobs]):print(*f.result(),flush=True)
if __name__=='__main__':main()
