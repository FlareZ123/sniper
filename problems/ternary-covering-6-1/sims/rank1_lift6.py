"""Reproduce the complete full-weight translation exclusion (Python 3.10+, GCC).

Creates temporary anchored masks (~600 MB), generates all affine representatives,
then exhausts the exact CSP and the exact join for bounded-search leftovers.
Run from any directory. Pass --compiler to use a different GCC executable.
"""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess
import tempfile


def run_cases(exe, args, rows, jobs=1):
    """Every case ID must appear once. Status 2 is unresolved, never a rejection."""
    if not rows:
        return {}
    def shard(items):
        data = "".join(" ".join(map(str, row)) + "\n" for row in items)
        r = subprocess.run([str(exe), *map(str,args)], input=data,
                           capture_output=True,text=True)
        if r.returncode:
            raise RuntimeError(f"Solver returned {r.returncode}:\n{r.stdout[-3000:]}\n{r.stderr}")
        out={}
        for line in r.stdout.splitlines():
            fields=list(map(int,line.split()))
            assert len(fields) >= 4
            i,status,*stats=fields
            assert i not in out and status in (0,2)
            out[i]=(status,stats)
        assert set(out)=={row[0] for row in items}
        return out
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        parts=list(pool.map(shard,[rows[j::jobs] for j in range(jobs) if rows[j::jobs]]))
    out={}
    for part in parts:
        assert not set(out).intersection(part)
        out.update(part)
    assert len(out)==len(rows)
    return out


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiler",default="g++")
    parser.add_argument("--jobs",type=int,default=1,
                        help="Parallel CSP processes; final join uses one shared library.")
    args=parser.parse_args()
    assert args.jobs>=1
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="rank1-lift6-") as td:
        temp=Path(td)
        exes={}
        for name in ("gen","csp","join"):
            exe=temp/name
            subprocess.run([args.compiler,"-O3","-std=c++17",
                            str(here/f"rank1_lift6_{name}.cpp"),"-o",str(exe)],check=True)
            exes[name]=exe
        for k,expected in ((5,0),(6,12),(7,924),(8,68340)):
            anchors=temp/f"anchors{k}.txt"
            r=subprocess.run([str(exes["gen"]),str(k),str(anchors)],
                             capture_output=True,text=True,check=True)
            print(r.stderr,end="",flush=True)
            reps={}
            for line in r.stdout.splitlines():
                i,d,c,n,*s=map(int,line.split())
                assert i not in reps and len(s)==k and s[0]==0
                reps[i]=(d,c,n,s)
            assert set(reps)==set(range(expected))
            rows=[]
            metadata={}
            for i,(d,c,n,s) in reps.items():
                for m in range(k,(24-k)//2+1):
                    case=len(rows)
                    rows.append((case,k,m,*s))
                    metadata[case]=(d,s)
            res=run_cases(exes["csp"],[10000 if k==8 else 0],rows,args.jobs)
            print(f"k={k} first pass: {dict(Counter(v[0] for v in res.values()))}",flush=True)
            if k!=8:
                assert all(v[0]==0 for v in res.values())
                continue
            pending=[i for i,v in res.items() if v[0]==2]
            # For the balanced profile, choose C0 of maximum line demand.
            # Demand <=14 cases use the complete two-layer join. Any harder
            # demand 15/16 cases are rerun without a CSP node cap.
            small=[(i,*metadata[i][1]) for i in pending if metadata[i][0]<=14]
            large=[rows[i] for i in pending if metadata[i][0]>14]
            if large:
                rr=run_cases(exes["csp"],[0],large,args.jobs)
                assert all(v[0]==0 for v in rr.values())
                res.update(rr)
                print(f"uncapped CSP exclusions: {len(rr)}",flush=True)
            if small:
                md=max(metadata[row[0]][0] for row in small)
                rr=run_cases(exes["join"],[anchors,md],small)
                assert all(v[0]==0 for v in rr.values())
                res.update(rr)
                print(f"exact join exclusions: {len(rr)}",flush=True)
            assert len(res)==len(rows) and all(v[0]==0 for v in res.values())
            print(f"k=8 complete: {len(res)} exclusions",flush=True)
        print("NO FULL-WEIGHT TRANSLATION-INVARIANT COVER OF SIZE <=72")


if __name__=="__main__":
    main()
