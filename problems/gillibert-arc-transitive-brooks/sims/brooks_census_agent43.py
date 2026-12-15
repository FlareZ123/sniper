#!/usr/bin/env python3
"""Independent CaDiCaL census replay. SAT witnesses are checked edgewise.
UNSAT outputs are retained, and any unexpected one is a failure requiring
a separately checked proof/graph-isomorphism certificate, not an automatic claim.
"""
import argparse, json, pathlib, subprocess, tempfile, time
import networkx as nx

def sat3(g, solver, timeout):
    n=len(g)
    def x(v,c): return 3*v+c+1
    clauses=[]
    for v in range(n):
        clauses.append([x(v,c) for c in range(3)])
        for c in range(3):
            for d in range(c+1,3): clauses.append([-x(v,c),-x(v,d)])
    for u,v in g.edges():
        for c in range(3): clauses.append([-x(u,c),-x(v,c)])
    clauses += [[x(0,0)],[x(next(iter(g[0])),1)]]
    with tempfile.TemporaryDirectory() as td:
        f=pathlib.Path(td)/"graph.cnf"
        f.write_text(f"p cnf {3*n} {len(clauses)}\n"+"".join(" ".join(map(str,c))+" 0\n" for c in clauses))
        try: p=subprocess.run([solver,"-q",str(f)],capture_output=True,text=True,timeout=timeout)
        except subprocess.TimeoutExpired: return "UNKNOWN",None
        if p.returncode==20 and "s UNSATISFIABLE" in p.stdout:return "UNSAT",None
        if p.returncode!=10 or "s SATISFIABLE" not in p.stdout:
            raise RuntimeError(f"solver {p.returncode}: {p.stdout[-500:]} {p.stderr[-500:]}")
        model={int(t) for l in p.stdout.splitlines() if l.startswith("v ") for t in l[2:].split() if int(t)>0}
        colors=[]
        for v in range(n):
            z=[c for c in range(3) if x(v,c) in model]
            assert len(z)==1,(v,z)
            colors.append(z[0])
        assert all(colors[u]!=colors[v] for u,v in g.edges())
        return "SAT","".join(map(str,colors))

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("data",type=pathlib.Path)
    ap.add_argument("--solver",default="cadical")
    ap.add_argument("--timeout",type=float,default=10)
    ap.add_argument("--max-order",type=int,default=640)
    ap.add_argument("--output",type=pathlib.Path,default=pathlib.Path("census-result.json"))
    a=ap.parse_args()
    expected=[nx.complete_graph(5),nx.circulant_graph(13,[1,5]),nx.line_graph(nx.petersen_graph())]
    paths=sorted(a.data.glob("AT_4valent_*.s6"),key=lambda p:int(p.stem.split("_")[-1]))
    report={"source":"rhysje00/graphsym@7f41251f06d341722428190bd33e8685436cf389","count":0,"sat":0,"unsat":[],"unknown":[],"per_order":[]}
    start=time.monotonic()
    for path in paths:
        n=int(path.stem.split("_")[-1])
        if n>a.max_order:break
        row=[n,0,0,0,0]
        for j,s6 in enumerate(path.read_bytes().splitlines(),1):
            g=nx.from_sparse6_bytes(s6)
            assert len(g)==n and nx.is_connected(g) and all(d==4 for _,d in g.degree())
            status,w=sat3(g,a.solver,a.timeout)
            row[1]+=1;report["count"]+=1
            if status=="SAT":
                row[2]+=1;report["sat"]+=1
            elif status=="UNSAT":
                row[3]+=1;known=next((k for k,h in enumerate(expected) if len(h)==n and nx.is_isomorphic(g,h)),None)
                report["unsat"].append({"n":n,"index":j,"s6":s6.decode(),"exception":known})
            else:
                row[4]+=1;report["unknown"].append({"n":n,"index":j,"s6":s6.decode()})
        report["per_order"].append(row)
        if len(report["per_order"])%25==0:print("progress",n,report["count"],round(time.monotonic()-start,1),flush=True)
    a.output.write_text(json.dumps(report,indent=2)+"\n")
    print("summary",report["count"],report["sat"],len(report["unsat"]),len(report["unknown"]))
    print("UNSAT",report["unsat"])
    if a.max_order==640: assert report["count"]==4820,report["count"]
    assert not report["unknown"],f"{len(report['unknown'])} inconclusive graphs"
    assert all(x["exception"] is not None for x in report["unsat"]), "unexpected UNSAT requires proof and independent validation"
    if a.max_order>=15:assert sorted(x["exception"] for x in report["unsat"])==[0,1,2]
    print("PASS: all non-exception census graphs have validated 3-colour witnesses.")
if __name__=="__main__":main()
