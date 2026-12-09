#!/usr/bin/env python3
"""Independent complete order-17 r=8,h=2 realization replay."""
from pathlib import Path
import tempfile,subprocess,re,runpy,concurrent.futures,sys
P=Path(__file__).resolve().parent
def main():
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)
        for src,exe in [("cover-census-incremental-agent3.cpp","census"),("nine-cover-finite-chain-agent3.cpp","boxes"),("nine-cover-incidence-agent3.cpp","incidence")]:
            subprocess.run(["g++","-O3","-std=c++17",str(P/src),"-o",str(p/exe)],check=True)
        masks=[int(l) for l in subprocess.check_output([str(p/"census"),"9"],text=True).splitlines()]
        assert len(masks)==len(set(masks))==274668
        runpy.run_path(str(P/"finite-smallcover-chain-agent3.py"))["write_weights"](p/"weights",9,8,2)
        n,vecs,_=runpy.run_path(str(P/"finite-linear-coefficients-agent3.py"))["run"](8,2)
        assert n==7355 and len(vecs)==len(set(vecs))==3516
        (p/"vectors").write_text("".join(" ".join(map(str,v))+"\n" for v in vecs))
        workers=max(1,int(sys.argv[1])) if len(sys.argv)>1 else 5
        chunks=[masks[i*len(masks)//workers:(i+1)*len(masks)//workers] for i in range(workers)]
        def do(item):
            i,ms=item
            f=p/f"masks{i}";f.write_text("\n".join(map(str,ms))+"\n")
            a=subprocess.run([str(p/"boxes"),"2",str(p/"weights"),str(f),"8"],capture_output=True,text=True,check=True)
            rows=[tuple(map(int,m)) for m in re.findall(r"^(\d+) nodes=(\d+) residual=(\d+)(?: pre=1)?$",a.stderr,re.M)]
            assert [v[0] for v in rows]==ms
            res=a.stdout.splitlines();count=sum(v[2] for v in rows)
            assert count==len(res) and a.stderr.endswith(f"total {count}\n")
            print("chunk",i,len(ms),sum(v[1] for v in rows),count,flush=True)
            return sum(v[1] for v in rows),res
        with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
            parts=list(pool.map(do,enumerate(chunks)))
        total=sum(v[0] for v in parts);res=[s for _,ls in parts for s in ls]
        assert total==9661981 and len(res)==len(set(res))==13677
        (p/"residual").write_text("\n".join(res)+"\n")
        b=subprocess.run([str(p/"incidence"),"2",str(p/"weights"),str(p/"residual"),str(p/"vectors")],capture_output=True,text=True,check=True)
        rows=re.findall(r"^((?:\d+ ){9}\d+) nodes((?: \d+){10}) prunes((?: \d+){5}) residual=(\d+)$",b.stderr,re.M)
        assert [x[0] for x in rows]==res and all(int(x[3])==0 for x in rows)
        assert sum(sum(map(int,x[1].split())) for x in rows)==168965
        assert b.stderr.endswith("total 0\n")
        print("PASS: 274668 types, 9661981 degree boxes, 13677 residual profiles, 168965 incidence nodes, zero witnesses")
if __name__=="__main__":main()
