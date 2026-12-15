import itertools as it,time
from prism_partial_sat import solve
seq=((1,2,0),)*3+((2,0,1),)*2
counts={};start=time.time()
for a in it.combinations_with_replacement(range(3),3):
 for b in it.combinations_with_replacement(range(3),2):
  extra=a+b
  status,res=solve(seq,extra,2000)
  counts[status]=counts.get(status,0)+1
  print(extra,status,round(time.time()-start,1),flush=True)
  if res:
   print('FOUND',res,flush=True);raise SystemExit
print('done',counts,flush=True)
