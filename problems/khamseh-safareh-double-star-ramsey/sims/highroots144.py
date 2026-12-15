"""Certified high-degree order-12 root decomposition.
The base formula is the exact small_balanced144 encoding. For remaining roots,
we may select a root with lexicographically largest sorted degree triple among
all vertices (thus still globally maximum first coordinate). Then choose the
lexicographically least edge-color word among the root-group permutations.
Adjacent-transposition lex leaders and sorted row-1 groups are necessary.
Partition on the sorted color word of vertex 1 to the rest of root group 0.
"""
import argparse,itertools as it, pathlib,subprocess,json,hashlib,gzip,time
from pysat.solvers import Glucose3
from small_balanced144 import encode,literal_bad

def compositions(s):
    return [(x,y,s-x-y) for x in range(s+1) for y in range(s-x+1)]

def augment(root,part):
    F,E=encode(5,root)
    def edge(u,v,c):return E[min(u,v),max(u,v),c]
    # The base encoder allocates all 3*C(12,2) E variables, then H(u,c).
    def H(u,c):return len(E)+3*u+c+1
    d0,d1,d2=root
    groups=[];i=1
    for d in root:groups.append(list(range(i,i+d)));i+=d
    # Short root clauses, obtained directly from the bad-coloring obstruction.
    for c in range(3):
        if root[c]>5:continue
        for z in range(1,12):
            if z not in groups[c]:
                F.add(H(z,c),*(edge(z,w,c) for w in groups[c]))
    # Among all maximum-degree roots choose the largest sorted triple.
    # A vertex of degree d0 cannot have another color of degree > d1.
    for u in range(12):
        for c in range(3):
            M=F.var()
            A=[edge(u,v,c) for v in range(12) if v!=u]
            for S in it.combinations(A,d0):F.add(M,*(-x for x in S))
            for d in range(3):
                if d==c:continue
                B=[edge(u,v,d) for v in range(12) if v!=u]
                for S in it.combinations(B,d1+1):F.add(-M,*(-x for x in S))
    # Lex minimum of the edge word (u,v) ordered first by u then v.
    # Under a transposition u<v, first differing position is (min(u,w),max(u,w))
    # for the least w outside {u,v} with differing colors. Compare those rows.
    for group in groups:
        for u,v in zip(group,group[1:]):
            prev=None
            ws=[w for w in range(1,12) if w not in (u,v)]
            for idx,w in enumerate(ws):
                guard=[] if prev is None else [-prev]
                for hi in range(3):
                    for lo in range(hi):
                        F.add(*guard,-edge(u,w,hi),-edge(v,w,lo))
                if idx==len(ws)-1:break
                P=F.var()
                if prev is not None:F.add(-P,prev)
                for c in range(3):
                    F.add(-P,-edge(u,w,c),edge(v,w,c))
                    F.add(*guard,-edge(u,w,c),-edge(v,w,c),P)
                prev=P
    # Base formula sorts all colors from vertex 1 to group 0 except itself.
    s=0
    rest=groups[0][1:]
    for c,d in enumerate(part):
        for v in rest[s:s+d]:F.add(edge(1,v,c))
        s+=d
    assert s==len(rest)
    return F,E

def run(root,part,args,out):
    t=time.monotonic(); F,E=augment(root,part); cb=F.bytes()
    key="part-"+"-".join(map(str,part))
    row={"root":root,"part":part,"vars":F.n,"clauses":len(F.clauses),"cnf_sha256":hashlib.sha256(cb).hexdigest()}
    with Glucose3(bootstrap_with=F.clauses,with_proof=True) as solver:
        solver.conf_budget(args.budget);ans=solver.solve_limited(expect_interrupt=True)
        row["stats"]=solver.accum_stats()
        if ans is None:
            row["status"]="CAP"
        elif ans:
            positive={v for v in solver.get_model() if v>0}
            assert all(any((v>0)==(abs(v) in positive) for v in cl) for cl in F.clauses)
            colors={(u,v):c for (u,v,c),z in E.items() if z in positive}
            assert literal_bad(5,colors)
            row["status"]="SAT_LITERAL";row["edge_colors"]=[colors[u,v] for u,v in it.combinations(range(12),2)]
        else:
            proof=solver.get_proof() or []
            if not proof or proof[-1].strip()!="0":proof.append("0")
            pb=("\n".join(proof)+"\n").encode()
            row["proof_sha256"]=hashlib.sha256(pb).hexdigest()
            cf=out/(key+".cnf");pf=out/(key+".drup")
            cf.write_bytes(cb);pf.write_bytes(pb)
            try:
                check=subprocess.run([args.rup,str(cf),str(pf)],capture_output=True,text=True,timeout=300)
                row["check"]=check.stdout.strip() if check.returncode==0 else check.stderr.strip()
                row["status"]="RUP_VERIFIED" if check.returncode==0 and check.stdout.startswith("VERIFIED RUP ") else "PROOF_REJECTED"
            except subprocess.TimeoutExpired:row["status"]="CHECK_CAP"
            if row["status"]=="RUP_VERIFIED":
                with open(str(pf)+".gz","wb") as f:
                    with gzip.GzipFile(fileobj=f,mode="wb",mtime=0) as g:g.write(pb)
                pf.unlink();cf.unlink()
    row["seconds"]=round(time.monotonic()-t,3)
    return row

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--root",required=True);p.add_argument("--shard",type=int,required=True);p.add_argument("--shards",type=int,required=True)
    p.add_argument("--budget",type=int,default=300000);p.add_argument("--rup",required=True);p.add_argument("--out",required=True)
    args=p.parse_args();root=tuple(map(int,args.root.split(",")))
    assert root in [(6,3,2),(7,3,1),(9,1,1)] and 0<=args.shard<args.shards
    out=pathlib.Path(args.out);out.mkdir(parents=True,exist_ok=True)
    allparts=compositions(root[0]-1)
    parts=allparts[args.shard::args.shards]
    print("ALL_PARTS",allparts,"SHARD_PARTS",parts,flush=True)
    rows=[]
    for part in parts:
        row=run(root,part,args,out);rows.append(row)
        print(json.dumps(row,separators=(",",":")),flush=True)
        (out/"summary.json").write_text(json.dumps(rows,indent=2)+"\n")
        if row["status"]=="SAT_LITERAL":break
    print("FINAL",root,args.shard,[r["status"] for r in rows],flush=True)
    return int(any(r["status"]!="RUP_VERIFIED" for r in rows))
if __name__=="__main__":raise SystemExit(main())
