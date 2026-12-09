"""Exact all-length 6->7 certificate: compile the C++ file without -DNDEBUG."""
import concurrent.futures
import subprocess
import sys
exe=sys.argv[1]
def run(case):
 t,n=case
 p=subprocess.run([exe,str(t),str(n),str(min(n,10)),'50',str(1 if t==6 else -1)],
                  check=True,capture_output=True,text=True)
 rows=[tuple(map(int,l.split())) for l in p.stdout.splitlines()]
 assert rows and [r[0] for r in rows]==list(range(1,len(rows)+1))
 h,z,e=rows[-1]
 assert h<=50 and h>=t and z>0,(case,rows)
 earlier=[e for k,_,e in rows if 15<=k<h]
 assert all(e>0 for e in earlier),(case,rows)
 return t,n,h,z,min(earlier,default=None) if earlier else None
cases=[(t,n) for n in range(9,119) for t in (6,7)]
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
 results=list(pool.map(run,cases))
for t in (6,7):
 a=[r for r in results if r[0]==t]
 summary=(max(r[2] for r in a),min(r[3] for r in a),min(r[4] for r in a if r[4] is not None))
 assert summary==({6:(31,16766,7648862),7:(35,145,198338)}[t]),(t,summary)
 print('PASS',t,len(a),summary)
for r in results:print(*r)
