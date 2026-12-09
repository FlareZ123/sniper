#!/usr/bin/env python3
"""Generate conservative 4096-grid bounds using Agent5's exact packed ratio code."""
import concurrent.futures,itertools,subprocess,sys
def run(args):
 s=subprocess.check_output(['./packed_ratio',*map(str,args)],text=True).split()
 i=s.index(':');l,h=map(int,s[i+1:i+3]);assert s[i+3:i+5]==['/','16384']
 return ' '.join(map(str,[args[0],args[1]-2,*args[2:],l//4,(h+3)//4]))
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as E:
 with open('baseline.txt','w') as f:
  for s in E.map(run,itertools.product(range(2,51),range(3,11))):print(s,file=f)
 jobs=[(d,g,x,y) for d in range(31,51) for g in (3,6,10) for x,y in itertools.combinations_with_replacement([x for x in (6,10,14,18,24) if x>=g],2)]
 # First 100 rows reproduce the initial 36..40 band; any valid additional rows only strengthen its safe axis intervals.
 with open('packbounds.txt','w') as f:
  for s in E.map(run,jobs[:int(sys.argv[1])] if len(sys.argv)>1 else jobs):print(s,file=f)
