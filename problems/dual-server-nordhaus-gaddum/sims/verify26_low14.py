from verify26_trace_pack import *
for d,l in [(5,2),(6,2)]:
 total=0;hard=[]
 for f in maximal_families(d,l):
  total+=1
  if f.bit_count()*(8-d)<=14:hard.append(f)
 reps=list(orbits(d,hard));bad=[]
 for mins,k in reps:
  if min_trace_possible(mins,constraints(d,l,mins),14):bad.append(mins)
 print(d,l,'total',total,'hard',len(hard),'reps',len(reps),'minbad',len(bad),flush=True)
 for mins in bad:
  masks,vs=exact_minima(d,l,mins,14)
  assert not vs,(d,l,mins,vs)
print("PASS e<=14 for d=5,6")
