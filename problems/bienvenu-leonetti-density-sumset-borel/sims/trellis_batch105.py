import sys, subprocess, math, re
D0=int(sys.argv[1]);D1=int(sys.argv[2]);caps=list(map(int,sys.argv[3:])) or [100000,300000,1000000]
for d in range(D0,D1+1):
 count=0; minimum=None; failures=[]
 for pat in range(1<<(d-1)):
  F=[0]+[i+1 for i in range(d-1) if pat>>i&1]+[d];r=[d-x for x in reversed(F)]
  if math.gcd(*F)!=1 or sum(1<<x for x in F)>sum(1<<x for x in r):continue
  count+=1
  for cap in caps:
   cmd=['/tmp/trellis_relax105',str(cap),'512']+list(map(str,F))
   x=subprocess.run(cmd,capture_output=True,text=True,check=True)
   print('cap',cap,x.stdout.strip(),flush=True)
   a=int(re.search(r'lowerNumer=(\d+)',x.stdout)[1]); b=int(re.search(r'denom=(\d+)',x.stdout)[1])
   if 10*a>b:
    minimum=a if minimum is None else min(minimum,a)
    break
  else: failures.append(F)
 print('diameter',d,'count',count,'minimum',minimum,'failures',failures,flush=True)
 if failures: raise AssertionError(failures)
