"""Exhaustive diameter-15/16 and order-36 diameter-14 exclusion for conditional P15 orders 35..39."""
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import concurrent.futures
import subprocess

HERE=Path(__file__).resolve().parent

def run(lo,hi,workers):
    # At even D both diametral endpoints can be in either color class.
    tasks=[(n,p,d) for n in range(lo,hi+1) for d in (15,16)
           for p in range(1,n if d%2==0 else n//2+1)]
    if lo<=36<=hi:
        tasks.extend((36,p,14) for p in range(1,36))
    with TemporaryDirectory() as td:
        exe=str(Path(td)/"gpn30")
        subprocess.check_call(["g++","-std=c++17","-O3",
            str(HERE/"diameter-corridor-agent30.cpp"),"-o",exe])
        def check(task):
            n,p,d=task
            result=subprocess.check_output([exe,str(n),str(p),str(d)],text=True).strip()
            assert result.startswith(f"n={n} p={p} D={d} "),result
            assert " NO queries=" in result,result
            return result
        with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
            for result in pool.map(check,tasks):
                print(result,flush=True)
    print("ALL PASS",len(tasks),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--lo",type=int,default=35)
    p.add_argument("--hi",type=int,default=39)
    p.add_argument("--workers",type=int,default=2)
    a=p.parse_args()
    assert 35<=a.lo<=a.hi<=39 and a.workers>0
    run(a.lo,a.hi,a.workers)
