#!/usr/bin/env python3
"""Replay Agent115's independent finite P15 checks. Requires g++ and Python 3."""
import argparse
import concurrent.futures
import hashlib
import pathlib
import re
import subprocess
import tempfile

src = pathlib.Path(__file__).resolve().parent
ap = argparse.ArgumentParser()
ap.add_argument("--mode", choices=["all", "diameter", "half"], default="all")
ap.add_argument("--workers", type=int, default=4)
ap.add_argument("--orders", type=int, nargs="+", default=list(range(35, 40)))
args = ap.parse_args()
assert args.workers > 0 and all(35 <= n <= 39 for n in args.orders)
orders = sorted(set(args.orders))
def build(source, target, *extra):
    subprocess.run(["g++", "-std=c++17", "-O3", *extra, str(source), "-o", str(target)], check=True)
with tempfile.TemporaryDirectory(prefix="geodesic115-") as work:
    w = pathlib.Path(work)
    if args.mode in ("all", "diameter"):
        build(src / "geodesic-full-diameter-agent115.cpp", w / "diameter")
        cutoff = w / "cutoffs.cpp"
        cutoff.write_text('#define main halfmain\n#include "geodesic-half-square-agent115.cpp"\n#undef main\nint main(){for(int n=35;n<=39;n++){I gap=score(n)-score(n-1);cout<<n<<":";for(int r=2;r<=n/2;r++)cout<<" "<<halfcut(r,n-r,gap,r-1);cout<<"\\n";}}\n')
        build(cutoff, w / "cutoffs", "-I", str(src))
        cut = subprocess.check_output([str(w / "cutoffs")], text=True)
        print(cut, end="", flush=True)
        jobs = []
        for line in cut.splitlines():
            n, vals = line.split(":")
            n = int(n)
            if n not in orders:
                continue
            lim = 6 if n == 36 else 7
            for r, D in enumerate(map(int, vals.split()), 2):
                if D <= lim:
                    continue
                for d in range(2*(lim+1), min(n-1, 2*r)+1):
                    jobs.append((n,r,d))
                    if d % 2 == 0 and r != n-r:
                        jobs.append((n,n-r,d))
        def run_diam(job):
            p = subprocess.run([str(w / "diameter"), *map(str,job)], text=True, capture_output=True)
            assert p.returncode == 0 and p.stdout.startswith("PASS "), (job,p.returncode,p.stdout,p.stderr)
            return job,p.stdout
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
            result = dict(pool.map(run_diam, jobs))
        for n in orders:
            rows = [result[j] for j in sorted(result) if j[0] == n]
            print(n, len(rows), hashlib.sha256("".join(rows).encode()).hexdigest(), flush=True)
        print("DIAMETER",len(result),hashlib.sha256("".join(result[j] for j in sorted(result)).encode()).hexdigest(),flush=True)
    if args.mode in ("all", "half"):
        build(src / "geodesic-half-square-agent115.cpp", w / "half")
        jobs = [(n,r) for n in orders for r in range(1,n//2+1)]
        def run_half(job):
            n,r = job
            p = subprocess.run([str(w / "half"), str(n), str(r), "0", "6" if n == 36 else "7"], text=True, capture_output=True)
            assert p.returncode == 0 and p.stdout.startswith("PASS "), (job,p.returncode,p.stdout,p.stderr)
            print(p.stdout, end="", flush=True)
            return job,p.stdout
        # The runs are conditional on smaller-order maxima; the logical induction
        # is performed in ascending n after every split of the relevant order passes.
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
            result = dict(pool.map(run_half, reversed(jobs)))
        for n in orders:
            rows = [result[j] for j in sorted(result) if j[0] == n]
            ties = sum(int(m.group(1)) for row in rows if (m:=re.search(r" ties (\d+)",row)))
            assert ties >= 1, (n, ties)
            print("HALF",n,len(rows),"ties",ties,hashlib.sha256("".join(rows).encode()).hexdigest(),flush=True)
