#!/usr/bin/env python3
"""Profile 417: clean saturated-intersection pair normalization.

The two anchor classes A=5=(2,1,2), B=6=(2,2,1), each of size 16,
both cover every one of the 32 color-0 views. Color-0 views index 32
edges between the two seat packings, with degree 2 at every seat.
For each missing view of color 0, at most three such edges are dirty;
for other colors, at most four, or at most two if missing from A or B.
The joint clean requirements below cost 28 < 32 dirty edges.
"""
import argparse,json,hashlib,subprocess,re,time
from pathlib import Path
import anchor_cnf18 as base
A,B=5,6
M,H,N=base.PROFILES[417]
Q=((8,0),(9,0),(1,1),(3,1),(4,2),(5,2))
assert M==[32,34,34] and H[A]==(2,1,2) and H[B]==(2,2,1) and N[A]==N[B]==16
assert N[A]*H[A][0]==N[B]*H[B][0]==M[0]
D=[[M[c]-N[j]*H[j][c] for c in range(3)] for j in range(10)]
COST=sum(D[j][c]*(3 if c==0 else 2 if j in (A,B) else 4) for j,c in Q)
assert COST==28<M[0]
NEIGHBORS=[s for s in range(1,120) if set(base.SV[0])&set(base.SV[s])]
assert len(NEIGHBORS)==21
def make(out,shard,shards,word_mode='none'):
    # Force A at identity, and retain base reflection normalization of its word.
    # B is allowed to be any of the 21 conflicting seats, so that reflection
    # never removes the guaranteed pair. Partition candidates by deterministic stride.
    QA=[(j,c) for j,c in Q if j!=A]
    base.clean_anchor=lambda m,h,n:(A,QA,sum(D[j][c] for j,c in QA))
    tmp=out.with_suffix('.base.cnf')
    base.generate(417,tmp,mode=2)
    s=tmp.read_text().splitlines();_,_,n,k=s[0].split();n,k=int(n),int(k);assert len(s)==k+1
    tmp.unlink()
    # X[v,c]: 1..300; Y[s,j]: 301..1500. C is allocated only after
    # global exact cardinality networks, so recover its start independently
    # by replaying the initial deterministic allocations.
    f=base.CNF();X=[[f.var() for c in range(3)] for v in base.V];Y=[[f.var() for j in H] for t in base.P]
    for c in range(3):f.exact([x[c] for x in X],M[c])
    for j in range(10):f.exact([y[j] for y in Y],N[j])
    C=[[f.var() for j in H] for v in base.V]
    assert f.n<=n
    # Check that every C[v,j] actually has the literal cover equivalence
    # in the base DIMACS, avoiding any dependence on implicit numbering.
    old={tuple(map(int,l.split()[:-1])) for l in s[1:]}
    for v,ss in enumerate(base.VS):
        for j in range(10):
            assert (-C[v][j],*[Y[t][j] for t in ss]) in old
            assert all((-Y[t][j],C[v][j]) in old for t in ss)
    clauses=[];sels=[]
    for t in NEIGHBORS[shard::shards]:
        n+=1;z=n;sels.append(z)
        clauses.append((-z,Y[t][B]))
        shared=sorted(set(base.SV[0])&set(base.SV[t]))
        clauses.append((-z,*[X[v][0] for v in shared]))
        for j,c in Q:
            if j==B:continue
            for v in base.SV[t]:clauses.append((-z,-X[v][c],C[v][j]))
    assert sels
    clauses.append(tuple(sels))
    with out.open('w') as f:
        print('p cnf',n,k+len(clauses),file=f)
        for l in s[1:]:print(l,file=f)
        for cl in clauses:print(*cl,0,file=f)
    print('PAIR_ANCHOR',shard,shards,'neighbors',NEIGHBORS[shard::shards],'dirty bound',COST,'vars',n,'clauses',k+len(clauses),flush=True)

def validate(w):
    from collections import Counter
    assert len(w)==100 and set(w)<=set('012')
    assert [w.count(str(c)) for c in range(3)]==M
    HH=[tuple(sum(w[v]==str(c) for v in ss) for c in range(3)) for ss in base.SV]
    assert Counter(HH)==Counter(dict(zip(H,N)))
    assert all(len({HH[s] for s in ss})==6 for ss in base.VS)

def run(args):
    args.out.mkdir(parents=True,exist_ok=True)
    cnf=args.out/'pair417.cnf';lrat=args.out/'pair417.lrat';log=args.out/'solver.log'
    make(cnf,args.shard,args.shards)
    start=time.monotonic()
    try:
        with log.open('wb') as f:p=subprocess.run([args.cadical,'--lrat','--binary',str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT,timeout=args.seconds)
    except subprocess.TimeoutExpired:p=None
    if p is not None and p.returncode==10:
        lits={int(x) for line in log.read_text().splitlines() if line.startswith('v ') for x in line.split()[1:]}
        w=''.join(str(next(c for c in range(3) if 3*v+c+1 in lits)) for v in range(100))
        validate(w);print('VERIFIED_WITNESS',w,flush=True);return
    if p is None or p.returncode!=20:
        print('UNKNOWN',args.shard,flush=True);return
    c=subprocess.run([args.checker,str(cnf),str(lrat)],capture_output=True,text=True,timeout=600)
    assert c.returncode==0 and 'PASS' in c.stdout,c.stdout+c.stderr
    sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
    r=dict(profile=417,shard=args.shard,shards=args.shards,neighbors=NEIGHBORS[args.shard::args.shards],cnf_sha256=sha(cnf),lrat_sha256=sha(lrat),actions=int(re.search(r'actions=(\d+)',c.stdout).group(1)))
    (args.out/'receipt.json').write_text(json.dumps(r)+'\n')
    print('RECEIPT '+json.dumps(r,separators=(',',':')),flush=True)
    print('SECONDS',round(time.monotonic()-start,1),flush=True)
    cnf.unlink();lrat.unlink()

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,required=True)
    p.add_argument('--shard',type=int,required=True);p.add_argument('--shards',type=int,default=21)
    p.add_argument('--seconds',type=int,default=600);p.add_argument('--cadical',default='cadical')
    p.add_argument('--checker',required=True);a=p.parse_args()
    assert 0<=a.shard<a.shards<=21
    run(a)
