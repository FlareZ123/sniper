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
    if n==5 and lo==0 and hi==216:
        assert tuple(total[k]for k in ('supports','masks','star','first','second','trace2','residual'))==(32576,815612672,317650262,486340927,531640,11089843,0)
    print('EXACT M9 PASS',n,lo,hi,dict(total),flush=True)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]) if len(sys.argv)>4 else 4)
