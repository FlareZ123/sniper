"""Exact small balanced Khamseh--Safareh double-star Ramsey decision.
Every UNSAT root is accepted only with an independent reverse-unit-propagation
certificate; every SAT model is independently checked by literal disjoint leaf
sets. No stochastic or bounded-search absence is an UNSAT result.
"""
import argparse, itertools as it, json, pathlib, hashlib, subprocess, gzip, time
from pysat.solvers import Glucose3

class CNF:
    def __init__(self): self.n=0; self.clauses=[]
    def var(self): self.n+=1; return self.n
    def add(self,*lits): self.clauses.append(list(lits))
    def bytes(self):
        return ("p cnf %d %d\n"%(self.n,len(self.clauses))+
                "".join(" ".join(map(str,c))+" 0\n" for c in self.clauses)).encode()

def roots(a):
    # Choose vertex 0 incident to a globally maximum color degree d0.
    # Relabel colors and its neighbors to get d0>=d1>=d2.
    return [(x,y,2*a+1-x-y) for x in range(1,2*a+2)
            for y in range(x+1) if 0<=2*a+1-x-y<=y]

def encode(a,root):
    n=2*a+2; F=CNF()
    E={(u,v,c):F.var() for u in range(n) for v in range(u+1,n) for c in range(3)}
    def e(u,v,c): return E[min(u,v),max(u,v),c]
    for u,v in it.combinations(range(n),2):
        vs=[e(u,v,c) for c in range(3)]
        F.add(*vs)
        for x,y in it.combinations(vs,2): F.add(-x,-y)
    H={(u,c):F.var() for u in range(n) for c in range(3)}
    d0=root[0]
    for u in range(n):
        for c in range(3):
            vs=[e(u,v,c) for v in range(n) if v!=u]; h=H[u,c]
            # H iff degree >= a+1, since n-1=2a+1.
            for S in it.combinations(vs,a+1):
                F.add(-h,*S)
                F.add(h,*(-x for x in S))
            # All vertices/colors have degree <= d0 by the chosen root.
            for S in it.combinations(vs,d0+1): F.add(*(-x for x in S))
        for c,d in it.combinations(range(3),2): F.add(-H[u,c],-H[u,d])
    for u,v in it.combinations(range(n),2):
        for c in range(3):
            W=[]
            for w in range(n):
                if w in (u,v): continue
                q=F.var(); W.append(q)
                F.add(-q,e(u,w,c)); F.add(-q,e(v,w,c))
                F.add(q,-e(u,w,c),-e(v,w,c))
            # A bad coloring has no non-c pair with both degrees <= a
            # and zero common c-neighbors.
            F.add(e(u,v,c),H[u,c],H[v,c],*W)
    start=1; groups=[]
    for c,count in enumerate(root):
        group=list(range(start,start+count)); groups.append(group)
        for v in group: F.add(e(0,v,c))
        start+=count
    assert start==n
    # Residual permutations within each root color group, fixing vertex 1.
    # Sort its colors to members of each group. This never changes root data.
    for group in groups:
        G=[v for v in group if v!=1]
        for u,v in zip(G,G[1:]):
            for x in range(3):
                for y in range(x): F.add(-e(1,u,x),-e(1,v,y))
    return F,E

def literal_bad(a,colors):
    n=2*a+2
    assert len(colors)==n*(n-1)//2 and all(c in (0,1,2) for c in colors.values())
    def c(u,v):return colors[min(u,v),max(u,v)]
    for x,y in it.permutations(range(n),2):
        for z in range(3):
            if c(x,y)==z: continue
            U=[v for v in range(n) if v not in (x,y) and c(x,v)!=z]
            for A in it.combinations(U,a):
                B=[v for v in range(n) if v not in (x,y) and v not in A and c(y,v)!=z]
                if len(B)>=a:return False
    return True

def run(a,root,args,out):
    t=time.monotonic(); F,E=encode(a,root); cb=F.bytes()
    key="a%d-%s"%(a,"-".join(map(str,root)))
    row={"a":a,"root":root,"vars":F.n,"clauses":len(F.clauses),"cnf_sha256":hashlib.sha256(cb).hexdigest()}
    with Glucose3(bootstrap_with=F.clauses,with_proof=True) as s:
        if args.budget:
            s.conf_budget(args.budget);ans=s.solve_limited(expect_interrupt=True)
        else:ans=s.solve()
        row["stats"]=s.accum_stats()
        if ans is None:
            row["status"]="CAP"
        elif ans:
            positive={v for v in s.get_model() if v>0}
            assert all(any((v>0)==(abs(v) in positive) for v in cl) for cl in F.clauses)
            colors={(u,v):c for (u,v,c),z in E.items() if z in positive}
            assert literal_bad(a,colors)
            row["status"]="SAT_LITERAL";row["edge_colors"]=[colors[u,v] for u,v in it.combinations(range(2*a+2),2)]
        else:
            proof=s.get_proof() or []
            if not proof or proof[-1].strip()!="0":proof.append("0")
            pb=("\n".join(proof)+"\n").encode()
            cf=out/(key+".cnf");pf=out/(key+".drup")
            cf.write_bytes(cb);pf.write_bytes(pb)
            row["proof_sha256"]=hashlib.sha256(pb).hexdigest()
            try:
                check=subprocess.run([args.rup,str(cf),str(pf)],capture_output=True,text=True,timeout=600)
                row["check"]=check.stdout.strip() if check.returncode==0 else check.stderr.strip()
                row["status"]="RUP_VERIFIED" if check.returncode==0 and check.stdout.startswith("VERIFIED RUP ") else "PROOF_REJECTED"
            except subprocess.TimeoutExpired: row["status"]="CHECK_CAP"
            if row["status"]=="RUP_VERIFIED":
                with open(str(pf)+".gz","wb") as f:
                    with gzip.GzipFile(fileobj=f,mode="wb",mtime=0) as g:g.write(pb)
                pf.unlink();cf.unlink()
    row["seconds"]=round(time.monotonic()-t,3)
    return row

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--a",type=int,required=True);p.add_argument("--shard",type=int,default=0);p.add_argument("--shards",type=int,default=1)
    p.add_argument("--budget",type=int,default=1500000);p.add_argument("--rup",required=True);p.add_argument("--out",required=True)
    args=p.parse_args(); assert 2<=args.a<=5 and 0<=args.shard<args.shards
    out=pathlib.Path(args.out);out.mkdir(parents=True,exist_ok=True)
    rs=roots(args.a); chosen=rs[args.shard::args.shards]
    print("ALL_ROOTS",rs,"SHARD_ROOTS",chosen,flush=True)
    rows=[]
    for root in chosen:
        row=run(args.a,root,args,out); rows.append(row)
        print(json.dumps(row,separators=(",",":")),flush=True)
        (out/"summary.json").write_text(json.dumps(rows,indent=2)+"\n")
        if row["status"]=="SAT_LITERAL":break
    print("FINAL",args.a,args.shard,[r["status"] for r in rows],flush=True)
    return int(not any(r["status"]=="SAT_LITERAL" for r in rows) and any(r["status"]!="RUP_VERIFIED" for r in rows))
if __name__=="__main__":raise SystemExit(main())
