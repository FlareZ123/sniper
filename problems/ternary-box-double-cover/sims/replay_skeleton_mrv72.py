"""Verify the exact C++ census outputs, including every d=7 symmetry class."""
import re
import subprocess
import sys
from collections import Counter

binary=sys.argv[1]
def run(d,h):
    s=subprocess.check_output([binary,str(d),'3',str(h),'2'],text=True)
    print(s,flush=True)
    assert 'NONPOS' not in s
    m=re.search(r'dimension=(\d+) goal=3 count=(\d+) maxS=(\d+) minE1num=(-?\d+) minE3num=(\d+) denom=(\d+) nodes=(\d+)',s)
    assert m and int(m[1])==d and int(m[6])==3*(1<<d)
    hist=Counter({int(k):int(n) for k,n in re.findall(r'^S=(\d+) count=(\d+) minE3num=\d+',s,re.M)})
    assert sum(hist.values())==int(m[2])
    return int(m[2]),int(m[3]),int(m[5]),int(m[7]),hist

for d,expect in {3:(53,6,24),4:(940,9,48),5:(25985,10,90),6:(885026,12,156)}.items():
    assert run(d,0)[:3]==expect
expected=[(6195189,13,312),(10452792,14,252),(9368240,14,252),(5706400,14,252),(2373000,14,252),(600880,14,252),(68880,14,252)]
total=Counter();nodes=0
for h,expect in enumerate(expected,1):
    count,S,margin,n,hist=run(7,h)
    assert (count,S,margin)==expect
    nodes+=n;total.update(hist)
assert sum(total.values())==34765381
assert nodes==54933623
assert total=={3:7,4:84,5:1050,6:12040,7:113680,8:792960,9:3452680,10:7115920,11:13120800,12:7707840,13:2125760,14:322560}
print('PASS: all exact skeleton counts, wall margins and size histogram')
