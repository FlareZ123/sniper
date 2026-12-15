"""Exact eight-minimum census replay; compile fan_fast66.cpp first."""
from pathlib import Path
from subprocess import check_output
from tempfile import TemporaryDirectory
from expected_m8_66 import EXPECTED,KEYS
from residual66 import replay
import re,sys

def run(n,lo,hi,exe='./fan_fast66'):
    with TemporaryDirectory() as d:
        path=str(Path(d)/'residual.txt');bad=str(Path(d)/'unresolved.txt')
        log=check_output([exe,'8',str(n),str(lo),str(hi),str(n+1),path],text=True)
        print(log,end='',flush=True);seen=[]
        for l in log.splitlines():
            if l.startswith('FAN '):
                i=int(l.split()[1]);data=dict((k,int(v))for k,v in re.findall(r'(\w+)=(\d+)',l))
                assert tuple(data[k]for k in KEYS)==EXPECTED[n][i],(n,i,data)
                seen.append(i)
        assert seen==list(range(lo,hi+1))
        count=sum(EXPECTED[n][i][-1]for i in seen)
        c=replay(path,bad);assert sum(c.values())==count and c['unresolved']==0
        assert c['trace2']==count,(n,lo,hi,c)
        print('EXACT M8 PASS',n,lo,hi,sum(EXPECTED[n][i][1]for i in seen),count,flush=True)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),sys.argv[4] if len(sys.argv)>4 else './fan_fast66')
