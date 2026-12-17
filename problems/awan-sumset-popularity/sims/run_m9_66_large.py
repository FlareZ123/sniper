"""Reproduce the exact complete M9 census. No heuristic acceptance."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from subprocess import check_output
from tempfile import TemporaryDirectory
from collections import Counter
import re,sys
def run(n,lo,hi,workers=4):
    def one(i):
        with TemporaryDirectory() as d:
            res=Path(d)/'res.txt'
            log=check_output(['./fan_trace66','9',str(n),str(i),str(i),str(n+1),str(res)],text=True)
            rows=[l for l in log.splitlines() if l.startswith('FAN ')]
            assert len(rows)==1 and int(rows[0].split()[1])==i
            a=Counter({k:int(v)for k,v in re.findall(r'(\w+)=(\d+)',rows[0])})
            assert not a['residual'] and not res.stat().st_size
            assert a['masks']==sum(a[k]for k in ('star','first','second','trace2'))
            print(rows[0],flush=True);return a
    total=Counter()
    with ThreadPoolExecutor(workers) as e:
        for a in e.map(one,range(lo,hi+1)):total.update(a)
    expected={
        (5,0,216):(32576,815612672,317650262,486340927,531640,11089843,0),
        (6,0,216):(162256,4067797312,2257880344,1792366204,1873163,15677601,0),
        (6,0,41):(51792,1298082624,720619308,571011938,428594,6022784,0),
        (6,42,83):(30600,768038400,428997213,334665909,934801,3440477,0),
        (6,84,125):(25134,631534488,342060261,286720374,214159,2539694,0),
        (6,126,167):(22194,555976008,324128749,230208192,75006,1564061,0),
        (6,168,216):(32536,814165792,442074813,369759791,220603,2110585,0),
    }
    if (n,lo,hi) in expected:
        assert tuple(total[k]for k in ('supports','masks','star','first','second','trace2','residual'))==expected[n,lo,hi]
    print('EXACT M9 PASS',n,lo,hi,dict(total),flush=True)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]) if len(sys.argv)>4 else 4)
