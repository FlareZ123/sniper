"""Exhaustive divisor coverage for PSL2(64); optional full certificate replay.

Run from any directory. The default checks the finite coverage arithmetic;
--replay executes every linked direct-product certificate. The subgroup,
doubling, grid and characteristic-transfer lemmas are proved in the reports.
"""
import math
import pathlib
import subprocess
import sys

q=64
n=q*(q*q-1)
orders=(q*(q-1),2*(q-1),2*(q+1),60,504)
pairs={a for a in range(1,math.isqrt(n)+1) if n%a==0}
subgroup={a for a in pairs if any(h%a==0 or h%(n//a)==0 for h in orders)}
doubles={4*d for d in (1,5,13,65)}|{120,1008}
doubling={a for a in pairs-subgroup if a in doubles or n//a in doubles}
grid={min((q-1)*d,q*(q+1)//d) for d in (1,5,13,65)}
bit={min(2*(q-1)*5,(q//2)*(q+1)//5)}
analytic=(grid|bit)&(pairs-subgroup-doubling)
certificates=[
    ({39,45,91,117,180},['verify_even_partial_agent21.py','im-results/certificates-64-partial-agent21.json.gz']),
    ({35,40,80,104,105,273,280},['verify_even_partial_agent21.py','im-results/certificates-64-further-agent21.json']),
    ({208},['psl2_64_transfer5_verify_agent21.py']),
    ({78,156,160,210,240},['verify-middle-invariance-agent21.py']),
    ({182,234,364,468},['verify-dual-fold-agent21.py']),
    ({90,312},['verify-matching-fold-agent21.py']),
    ({70},['verify-trace-slices-agent21.py']),
    ({480},['verify-reverse-fold-agent21.py']),
    ({360},['verify-arbitrary-fold-agent21.py']),
    ({420},['verify-cubic-subfield-agent21.py']),
    ({140},['verify-cubic-subfield-140-agent21.py']),
]
covered=subgroup|doubling|analytic
assert len(pairs)==84 and len(subgroup)==50 and doubling=={52,120}
assert analytic=={315,320,416}
assert len(pairs-covered)==29
for sizes,_ in certificates:
    assert not (covered&sizes)
    covered|=sizes
assert covered==pairs
print('84 unordered splits: 50 subgroup + 2 doubling + 3 grid/bit + 29 exact certificates')
print('missing:',sorted(pairs-covered))
if '--replay' in sys.argv:
    root=pathlib.Path(__file__).resolve().parents[1]
    for sizes,args in certificates:
        print('Replaying',sorted(sizes),flush=True)
        subprocess.run([sys.executable,str(root/'sims'/args[0]),*args[1:]],cwd=root,check=True)
