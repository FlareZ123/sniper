#!/usr/bin/env python3
"""Independent exact closed quarter-milli slabs, using tracked boundary driver."""
import os,sys,json
from pathlib import Path
from driver import S,crit,cover
# lo and hi are integral milli-q endpoints, step expressed in millionths.
g,lo,hi=map(int,sys.argv[1:4]);step=int(sys.argv[4]) if len(sys.argv)>4 else 250
assert 0<step<=1000
out=Path(f'/tmp/rr_boundary_quarter_{g}_{lo}_{hi}.json')
a,b=.3996023962,1.4318348337
for k in range(550,lo+1):a,b=crit(k/1000,a,b)
records=[]
for k in range(lo*1000,hi*1000,step):
 l=k*S//1000000;u=(min(hi*1000,k+step)*S+999999)//1000000
 a,b=cover(g,l,u,a,b,records)
 tmp=out.with_suffix('.tmp');tmp.write_text(json.dumps(records,separators=(',',':')));tmp.replace(out)
print('ALL PASS QUARTER',g,lo,hi,'slabs',len(records),flush=True)
