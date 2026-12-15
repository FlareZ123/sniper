import re, subprocess
primes=[p for p in range(103,252) if all(p%d for d in range(2,int(p**.5)+1))]
assert len(primes)==28
for p in primes:
 sums=[]
 for rcap,ws in [(20,range(6,15)),(21,range(12,15))]:
  L=E=R=S=0
  for w in ws:
   proc=subprocess.run(['./runs24-high',str(p),str(w),str(rcap)],check=True,text=True,capture_output=True)
   row=next(l for l in proc.stdout.splitlines() if l.startswith('DONE '))
   pp,ww,rr,k,l,e,nr,s=map(int,re.findall(r'\d+',row));assert (pp,ww,rr)==(p,w,rcap)
   L+=l;E+=e;R+=nr;S+=s
  assert S==0 and (rcap!=20 or R==0)
  sums.append((L,E,R,S))
 lo,hi=sums
 print(','.join(map(str,[p,lo[0],lo[1],hi[0],hi[1],hi[2],hi[3]])),flush=True)
