#!/usr/bin/env python3
"""Strengthened cut comparisons, exact labels and h13 AM guard constraints."""
from itertools import combinations
from leaf_model_agent36 import LeafModel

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

def augment(M,depth):
    W=M.W;A=set(M.A)
    for k in range(1,depth+1):
        for X in combinations(W,k):add_strong_cut(M,A^set(X))
    return M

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

def add_am_guards(M,gcase=None):
    assert (M.h,M.m,M.prof)==(13,1,(0,0,0,0,6,0))
    F=M.F; A=M.A; B=M.B; p,r=M.P
    guards=[F.eq(M.C[y],2) for y in B]
    semis=[F.eq(F.total([M.edge(y,x) for x in A]+[M.edge(y,z) for z in M.P],4),3) for y in B]
    G=F.total(guards);F.add(F.le(G,1))
    F.add(F.le(F.total(semis),4))
    if gcase is not None:F.add(F.eq(G,gcase))
    l2=[F.AND(F.eq(M.I[x],2),F.eq(M.PN[x],0)) for x in A]
    F.add(F.le(F.total(l2),1)); F.add(F.ge(G,1),-F.ge(F.total(l2),1))
    pA=F.total([M.edge(x,p) for x in A]);rA=F.total([M.edge(x,r) for x in A])
    for x in A:
        ux=F.AND(M.edge(x,p),F.eq(pA,1)); vx=F.AND(M.edge(x,r),F.eq(rA,1))
        Gx=[F.AND(g,M.edge(x,y)) for g,y in zip(guards,B)]
        F.add(-F.ge(M.I[x],2),ux,vx,*Gx)
    budget={x:F.total([M.edge(x,y) for y in A if y!=x]+[M.edge(x,z) for z in M.P],3) for x in A}
    blocked=[]
    for x,z in combinations(A,2):
        bx=F.AND(M.edge(x,z),F.OR(F.eq(budget[x],2),F.eq(budget[z],2)))
        blocked.append(bx)
        F.add(bx,*(F.AND(s,M.edge(y,x),M.edge(y,z)) for s,y in zip(semis,B)))
    BT=F.total(blocked);F.add(F.ge(BT,3));F.add(-F.ge(G,1),F.ge(BT,5))
    for g,y in zip(guards,B):
        hits=F.total([F.AND(M.edge(y,x),M.edge(x,r)) for x in A],2)
        F.add(-g,F.ge(hits,1)); F.add(-g,-F.eq(pA,1),F.ge(hits,2))
    return M

def build(branch):
    M=augment(LeafModel(13,1,(0,0,0,0,6,0),None,0,True,branch),2)
    if branch in ('MM','AM'):exact_labels(M)
    if branch=='AM':add_am_guards(M,1)
    return M

RECORDS={
    'AA':(24913,236762,'4c8915239830bebef83d05cec40d788824f58a94abd42b8eb47a85ca0afbbf42'),
    'AB':(24913,236749,'59387332c40167f47f1e54ceaecd056810bc76aca02bb077ffba41374805d382'),
    'MM':(30415,318648,'0f61eeaae2773bd7cb76e9de5c3ca1925739bff398dc252ae80cb48d521fad91'),
    'AM':(31049,321945,'8cd14ea15bbd90e86edf32504d1cae74884ebc1ad633aaf0d8d881f38c499793'),
}

def replay(branches,seconds):
    import hashlib,subprocess as sp,tempfile
    from pathlib import Path
    HERE=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        D=Path(td);rup=D/'rup';cdcl=D/'cdcl'
        sp.run(['g++','-O3','-std=c++17',str(HERE/'strict-cut-direct-agent18'/'rup.cpp'),'-o',str(rup)],check=True)
        sp.run(['g++','-O3','-std=c++17',str(HERE/'odd-matching-graph-agent3'/'cdcl_min.cpp'),'-o',str(cdcl)],check=True)
        for branch in branches:
            M=build(branch); cnf=D/'in.cnf';proof=D/'out.drat';proof.unlink(missing_ok=True)
            M.F.dimacs(cnf); n,c,d=RECORDS[branch]
            assert M.F.n==n and len(M.F.finish())==c
            assert hashlib.sha256(cnf.read_bytes()).hexdigest()==d,branch
            if branch!='AB':
                r=sp.run([str(cdcl),str(cnf),str(proof),str(seconds),'93'],capture_output=True,text=True,timeout=seconds+30)
                assert r.returncode==0 and 'RESULT -1' in r.stdout,(branch,r.stdout,r.stderr)
            else:proof.write_text('')
            r=sp.run([str(rup),str(cnf),str(proof)],capture_output=True,text=True,timeout=2*seconds+30)
            assert r.returncode==0 and 'PASS' in r.stdout,(branch,r.stdout,r.stderr)
            print(branch,d,r.stdout.strip(),flush=True)
    print('PASS all requested h13 branches',len(branches))

if __name__=='__main__':
    import argparse
    from pathlib import Path
    ap=argparse.ArgumentParser()
    ap.add_argument('--replay',action='store_true')
    ap.add_argument('--branch',choices=RECORDS)
    ap.add_argument('--output',type=Path)
    ap.add_argument('--seconds',type=int,default=180)
    a=ap.parse_args()
    if a.replay:replay([a.branch] if a.branch else list(RECORDS),a.seconds)
    else:
        assert a.branch and a.output
        M=build(a.branch);M.F.dimacs(a.output)
        print(M.F.n,len(M.F.finish()))
