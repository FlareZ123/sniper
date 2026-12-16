#!/usr/bin/env python3
"""Search for an explicit full-row IRDCS; accept only a literal checked witness.

This is discovery code. A solver UNSAT response without a checked proof and a
time limit are both unresolved mathematical cases. All files go outside the
research checkout when called by the shared pinned replay controller.
"""
import argparse,json,os,shutil,subprocess,time
from pathlib import Path

def rows(n,lo,hi):
    ans=[]
    for d in range(2,n//(lo-1)+1):
        for a in range(1,d+1):
            k=1+(n-a)//d
            if lo<=k<=hi:ans.append((a,d,tuple(range(a,n+1,d))))
    return ans

def verify(n,lo,hi,pairs):
    assert len({d for a,d in pairs})==len(pairs)
    count=[0]*(n+1);hist={}
    for a,d in pairs:
        assert d>1 and 1<=a<=d
        literal=[x for x in range(1,n+1) if (x-a)%d==0]
        assert lo<=len(literal)<=hi
        hist[len(literal)]=hist.get(len(literal),0)+1
        for x in literal:count[x]+=1
    assert all(v==1 for v in count[1:]),"invalid exact partition"
    return hist

def encode(n,rs,reflection=True):
    points=[[] for _ in range(n+1)];mods={}
    for v,(a,d,xs) in enumerate(rs,1):
        mods.setdefault(d,[]).append(v)
        for x in xs:points[x].append(v)
    clauses=[];nv=len(rs)
    def amo(xs):
        nonlocal nv
        if len(xs)<2:return
        if len(xs)<=5:
            clauses.extend((-a,-b) for i,a in enumerate(xs) for b in xs[i+1:]);return
        ss=list(range(nv+1,nv+len(xs)));nv+=len(xs)-1
        clauses.append((-xs[0],ss[0]))
        for i in range(1,len(xs)-1):
            clauses.extend([(-xs[i],ss[i]),(-ss[i-1],ss[i]),(-xs[i],-ss[i-1])])
        clauses.append((-xs[-1],-ss[-1]))
    for p in points[1:]:clauses.append(tuple(p));amo(p)
    for m in mods.values():amo(m)
    if reflection:
        for i in points[1]:
            for j in points[n]:
                if rs[i-1][1]>rs[j-1][1]:clauses.append((-i,-j))
    return nv,clauses

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--n",type=int,required=True)
    p.add_argument("--min-hits",type=int,default=3)
    p.add_argument("--max-hits",type=int,default=14)
    p.add_argument("--seconds",type=int,default=600)
    p.add_argument("--seed",type=int,default=82)
    p.add_argument("--restrict",help="JSON allowed_moduli set; all eligible full residues are still searched")
    args=p.parse_args()
    n=args.n;lo=args.min_hits;hi=args.max_hits
    assert 2<=lo<=hi<=32 and lo<=n<=2048 and 1<=args.seconds<=900
    solver=shutil.which("cadical");assert solver,"CaDiCaL not available"
    out=Path(os.environ.get("SNIPER_REPLAY_OUT","/tmp/irdcs-search82"))
    out.mkdir(parents=True,exist_ok=True)
    stem=out/f"irdcs-{n}-{lo}-{hi}-s{args.seed}"
    rs=rows(n,lo,hi)
    allowed=None
    if args.restrict:
        target=json.loads(Path(args.restrict).read_text())
        assert (target["n"],target["min_hits"],target["max_hits"])==(n,lo,hi)
        allowed=target["allowed_moduli"]
        assert len(allowed)==len(set(allowed)) and all(type(d) is int and d>1 for d in allowed)
        allowed=set(allowed)
        rs=[r for r in rs if r[1] in allowed]
    nv,cs=encode(n,rs)
    with stem.with_suffix(".cnf").open("w") as f:
        f.write(f"p cnf {nv} {len(cs)}\n")
        for cl in cs:f.write(" ".join(map(str,cl))+" 0\n")
    version=subprocess.run([solver,"--version"],capture_output=True,text=True,check=True).stdout.strip()
    command=[solver,"--sat",f"--seed={args.seed}","-q","-t",str(args.seconds),
             "-w",str(stem.with_suffix(".sol")),str(stem.with_suffix(".cnf"))]
    start=time.monotonic()
    with stem.with_suffix(".log").open("w") as f:
        try:exitcode=subprocess.run(command,stdout=f,stderr=subprocess.STDOUT,timeout=args.seconds+15).returncode
        except subprocess.TimeoutExpired:exitcode=124
    solpath=stem.with_suffix(".sol");solution=solpath.read_text() if solpath.exists() else ""
    report=dict(n=n,min_hits=lo,max_hits=hi,rows=len(rs),variables=nv,clauses=len(cs),
                seed=args.seed,solver=version,exitcode=exitcode,elapsed=time.monotonic()-start,
                allowed_moduli=sorted(allowed) if allowed is not None else None)
    if "s SATISFIABLE" in solution:
        selected={int(v) for line in solution.splitlines() if line.startswith("v ")
                  for v in line.split()[1:] if int(v)>0}
        pairs=[(a,d) for i,(a,d,xs) in enumerate(rs,1) if i in selected]
        report.update(status="literal-witness-verified",hit_histogram=verify(n,lo,hi,pairs),pairs=pairs)
    elif "s UNSATISFIABLE" in solution:report["status"]="solver-unsat-not-certified"
    else:report["status"]="unresolved"
    stem.with_suffix(".json").write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps(report),flush=True)
if __name__=="__main__":main()
