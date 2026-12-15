"""Exact no-high order-12 case by exhaustive nonisomorphic color graphs.
Every no-high bad coloring has each color graph diameter <= 2,
minimum degree >= 3, maximum <= 5, and some color graph with 20..22 edges.
nauty-geng enumerates the latter range; a C++ filter keeps diameter-two graphs.
Every surviving fixed color-0 graph is checked for a 2-color complement split.
All UNSAT conclusions require RUP; all SAT models are checked literally.
"""
import argparse,itertools as it, pathlib, subprocess, json, hashlib, gzip, time
from pysat.solvers import Glucose3
from small_balanced144 import CNF,literal_bad

def decode(s):
    assert len(s)==12 and s[0]=='K'
    G=set(); k=0
    for v in range(1,12):
        for u in range(v):
            if ((ord(s[1+k//6])-63)>>(5-k%6))&1:G.add((u,v))
            k+=1
    assert 20<=len(G)<=22
    def edge(u,v):return (min(u,v),max(u,v)) in G
    for u in range(12):
        assert 3<=sum(edge(u,v) for v in range(12) if u!=v)<=5
        for v in range(u+1,12):
            assert edge(u,v) or any(edge(u,w) and edge(v,w) for w in range(12) if w not in (u,v))
    return G

def encode(G):
    F=CNF()
    allpairs=list(it.combinations(range(12),2))
    E={uv:F.var() for uv in allpairs if uv not in G}
    def edge(u,v):return E.get((min(u,v),max(u,v)),0)
    # x=1 means color 1, x=0 means color 2. Interchanging these two
    # colors allows the first complement edge to be fixed as color 1.
    F.add(next(iter(E.values())))
    for u in range(12):
        inc=[edge(u,v) for v in range(12) if v!=u and edge(u,v)]
        # For both colors, degree is in [3,5], and >= |inc|-5.
        lo=max(3,len(inc)-5); hi=min(5,len(inc)-3)
        for S in it.combinations(inc,len(inc)-lo+1):F.add(*S)
        for S in it.combinations(inc,hi+1):F.add(*(-x for x in S))
    for u,v in allpairs:
        x=edge(u,v)
        for sign in (1,-1):
            W=[]
            for w in range(12):
                if w in (u,v):continue
                y,z=edge(u,w),edge(v,w)
                if not y or not z:continue
                q=F.var(); W.append(q)
                F.add(-q,sign*y);F.add(-q,sign*z)
                F.add(q,-sign*y,-sign*z)
            F.add(*(([sign*x] if x else [])+W))
    return F,E

def run(G,s,args,out,idx):
    F,E=encode(G); cb=F.bytes()
    row={"graph6":s,"edges":len(G),"vars":F.n,"clauses":len(F.clauses),"cnf_sha256":hashlib.sha256(cb).hexdigest()}
    with Glucose3(bootstrap_with=F.clauses,with_proof=True) as solver:
        solver.conf_budget(args.budget);ans=solver.solve_limited(expect_interrupt=True)
        row["stats"]=solver.accum_stats()
        if ans is None:
            row["status"]="CAP"
        elif ans:
            positive={v for v in solver.get_model() if v>0}
            assert all(any((v>0)==(abs(v) in positive) for v in cl) for cl in F.clauses)
            colors={uv:0 for uv in G};colors.update({uv:1 if x in positive else 2 for uv,x in E.items()})
            assert literal_bad(5,colors)
            row["status"]="SAT_LITERAL";row["edge_colors"]=[colors[uv] for uv in it.combinations(range(12),2)]
        else:
            proof=solver.get_proof() or []
            if not proof or proof[-1].strip()!="0":proof.append("0")
            pb=("\n".join(proof)+"\n").encode()
            row["proof_sha256"]=hashlib.sha256(pb).hexdigest()
            cf=out/"current.cnf";pf=out/"current.drup"
            cf.write_bytes(cb);pf.write_bytes(pb)
            check=subprocess.run([args.rup,str(cf),str(pf)],capture_output=True,text=True,timeout=300)
            row["check"]=check.stdout.strip() if check.returncode==0 else check.stderr.strip()
            row["status"]="RUP_VERIFIED" if check.returncode==0 and check.stdout.startswith("VERIFIED RUP ") else "PROOF_REJECTED"
            if row["status"]=="RUP_VERIFIED":
                with open(out/f"proof-{idx:08d}.drup.gz","wb") as f:
                    with gzip.GzipFile(fileobj=f,mode="wb",mtime=0) as g:g.write(pb)
                cf.unlink();pf.unlink()
    return row

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--geng",required=True);p.add_argument("--filter",required=True);p.add_argument("--rup",required=True);p.add_argument("--out",required=True)
    p.add_argument("--shard",type=int,required=True);p.add_argument("--shards",type=int,required=True);p.add_argument("--budget",type=int,default=300000)
    args=p.parse_args(); assert 0<=args.shard<args.shards
    out=pathlib.Path(args.out);out.mkdir(parents=True,exist_ok=True)
    cmd=[args.geng,"-q","-c","-d3","-D5","12","20:22",f"{args.shard}/{args.shards}"]
    print("GENG",cmd,flush=True)
    gen=subprocess.Popen(cmd,stdout=subprocess.PIPE)
    filt=subprocess.Popen([args.filter],stdin=gen.stdout,stdout=subprocess.PIPE,text=True)
    gen.stdout.close()
    n=0; counts={}; h=hashlib.sha256(); t=time.monotonic()
    with open(out/"manifest.jsonl","w",buffering=1) as manifest:
        for line in filt.stdout:
            s=line.rstrip("\n");h.update((s+"\n").encode());G=decode(s)
            row=run(G,s,args,out,n);manifest.write(json.dumps(row,separators=(",",":"))+"\n")
            n+=1;counts[row["status"]]=counts.get(row["status"],0)+1
            if row["status"]!="RUP_VERIFIED":print("UNRESOLVED",json.dumps(row),flush=True)
            if n%100==0:print("PROGRESS",n,counts,round(time.monotonic()-t,2),flush=True)
    fr=filt.wait();gr=gen.wait()
    summary={"shard":args.shard,"shards":args.shards,"candidate_graphs":n,"status_counts":counts,"stream_sha256":h.hexdigest(),"geng_rc":gr,"filter_rc":fr,"seconds":round(time.monotonic()-t,3)}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    print("SUMMARY",json.dumps(summary),flush=True)
    return int(gr!=0 or fr!=0 or counts.get("RUP_VERIFIED",0)!=n)

if __name__=="__main__":raise SystemExit(main())
