#!/usr/bin/env python3
"""Finite non-prime/non-twice-prime composite orders, 20<q<1000."""
from math import gcd,isqrt
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import subprocess,sys
def prime(q):return q>1 and all(q%d for d in range(2,isqrt(q)+1))
qs=[q for q in range(20,1000) if q%4 and gcd(q,15015)==1 and not prime(q) and not (q%2==0 and prime(q//2))]
assert qs==[289,323,361,391,437,493,527,529,551,578,589,629,646,667,697,703,713,722,731,779,782,799,817,841,851,874,893,899,901,943,961,986,989]
script=Path(__file__).with_name("composite-affine-overlap9.py")
def check(q):
    p=subprocess.run([sys.executable,str(script),"finite",str(q)],capture_output=True,text=True)
    lines=[x for x in p.stdout.splitlines() if x.startswith("BAD ")]
    print(q,p.returncode,*lines,flush=True)
    if q==323:
        assert lines==["BAD 323 (83, 83, 63, 63, 230, 230)","BAD 323 (83, 83, 64, 64, 230, 230)"] and p.returncode!=0
    else:
        assert p.returncode==0 and not lines,(q,p.stdout,p.stderr)
with ThreadPoolExecutor(4) as ex:list(ex.map(check,qs))
print("33 orders, 32 closed, 2 profiles at 323")
