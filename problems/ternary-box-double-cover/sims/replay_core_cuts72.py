"""Replay the exact bounded primitive-core screen and assert all group counts."""
from pathlib import Path
from collections import defaultdict
import subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

HERE=Path(__file__).resolve().parent
EXPECTED={
 (7,9):(6,13122,1476,432,4,48),
 (7,10):(598,1307826,290628,7224,0,10**9),
 (7,11):(660,1443420,566460,5936,0,10**9),
 (7,12):(883,1931121,1211843,2094,0,10**9),
 (8,10):(11,72171,5511,1078,4,54),
 (8,11):(1800,11809800,1794600,26240,0,10**9),
 (8,12):(3984,26139024,7357560,46568,0,10**9),
 (9,11):(18,354294,18216,2304,4,60),
 (9,12):(3782,74441106,7639640,70200,0,10**9),
 (10,12):(37,2184813,75295,5990,0,10**9),
}
with tempfile.TemporaryDirectory() as td:
    td=Path(td)
    binary=td/'cuts'
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/'ternary_core_cuts72.cpp'),'-o',str(binary)],check=True)
    data=subprocess.check_output([sys.executable,str(HERE/'ternary_core_trees72.py'),'8'],text=True)
    groups=defaultdict(list)
    for line in data.splitlines():
        p,r=map(int,line.split()[:2])
        groups[p,r].append(line)
    assert groups.keys()==EXPECTED.keys()
    def run(key):
        p,r=key
        output=subprocess.check_output([str(binary),'8'],input='\n'.join(groups[key])+'\n',text=True)
        print(output,end='',flush=True)
        assert len(output.splitlines())==1,output
        D={k:int(v) for k,v in (part.split('=') for part in output.split())}
        assert (D['p'],D['r'])==key
        assert tuple(D[k] for k in ('inputs','bip','cuts','valid','primitive','minmargin'))==EXPECTED[key],(key,D)
        assert D['unique']==D['primitive'] and D['nonpos']==0
        assert D['denom']==3*(1<<(p+1))
        assert D['bip']==D['inputs']*3**p
    with ThreadPoolExecutor(max_workers=2) as pool:
        list(pool.map(run,groups))
print("Exact deficiency-eight certificate: all groups PASS; all surviving primitive margins positive.")
