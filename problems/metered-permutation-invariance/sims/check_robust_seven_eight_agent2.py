"""Exact all-length 7->8 certificate. Compile without -DNDEBUG."""
import concurrent.futures
import subprocess
import sys
exe=sys.argv[1]
def run(case):
 t,n=case
 L=11 if t==7 and n<=18 else 10
 p=subprocess.run([exe,str(t),str(n),str(L),'65',str(1 if t==7 else -1),'72',str(10*(n-7))],
                  check=True,capture_output=True,text=True)
 rows=[tuple(map(int,l.split())) for l in p.stdout.splitlines()]
 assert rows and [r[0] for r in rows]==list(range(1,len(rows)+1))
 h,z,e=rows[-1]
 assert h<=65 and h>=t and z>0,(case,rows)
 earlier=[e for k,_,e in rows if 17<=k<h]
 assert all(e>0 for e in earlier),(case,rows)
 return t,n,h,z,min(earlier) if earlier else None
cases=[(t,n) for n in range(16,148) for t in (7,8)]
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
 results=list(pool.map(run,cases))
for t in (7,8):
 a=[r for r in results if r[0]==t]
 summary=(max(r[2] for r in a),min(r[3] for r in a),min(r[4] for r in a if r[4] is not None))
 assert summary==({7:(23,38489260,1012337531),8:(21,5920029,10963906092)}[t]),(t,summary)
 print('PASS',t,len(a),summary)
for r in results:print(*r)
