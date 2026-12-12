#!/usr/bin/env python3
import json,sys,time,copy
from pathlib import Path
from colored import build,add_density,add_cube_shadow,exact_objective,cube_shadow_min,C
from warm import Warm
from project import objective_check

def run(k,u=None):
 T=time.monotonic();M=build(8,13,k,mode=3,only_u=u,nonuniversal=True);r=M.solve(30)
 if r['status']=='excluded':out={'stage':'raw','cert':r}
 else:
  add_cube_shadow(M);add_density(M);r=M.solve(30)
  if r['status']=='excluded':out={'stage':'density','cert':r}
  else:
   cv=M.countvars['H-z'][13];log=[];engine=Warm(M,25)
   for s in (-1,1):
    z,status=engine.objective([(cv,s)])
    if z is None:z,status=exact_objective(M,[(cv,s)],45)
    if z is None:break
    objective_check(M,[(cv,s)],z);log.append((s,z))
   if len(log)<2:out={'stage':'open','cert':r}
   else:
    L,U=-log[0][1]['bound'],log[1][1]['bound'];print('TOP',L,U,flush=True)
    def tree(lo,hi):
     N=copy.deepcopy(M);N.le([(cv,1)],hi,'range top upper');N.le([(cv,-1)],-lo,'range top lower');N.box['H-z'][13]=[lo,hi]
     # All rank lower bounds use same mixture on integral top count.
     vs=[N.var(('joint top',t),1)for t in range(lo,hi+1)];N.eq([(v,1)for v in vs],1,'joint top mass')
     N.eq([(cv,1)]+[(v,-t)for v,t in zip(vs,range(lo,hi+1))],0,'joint top count')
     for h in range(1,12):N.le([(N.countvars['H-z'][13-h],-1)]+[(v,cube_shadow_min(9,4,h,t))for v,t in zip(vs,range(lo,hi+1))],0,'joint top shadow')
     r=N.solve(40);print('RANGE',lo,hi,r['status'],r.get('bound'),flush=True)
     if r['status']=='excluded':return {'lo':lo,'hi':hi,'cert':r},True
     if lo==hi:return {'lo':lo,'hi':hi,'cert':r},False
     m=(lo+hi)//2;A,x=tree(lo,m);B,y=tree(m+1,hi);return {'lo':lo,'hi':hi,'children':[A,B]},x and y
    if U-L>50:out={'stage':'wide','top':log}
    else:
     tr,done=tree(L,U);out={'stage':'complete'if done else'partial','top':log,'tree':tr}
 print('END',k,u,out['stage'],time.monotonic()-T,flush=True);Path(f'group/{k}-{u}.json').write_text(json.dumps(out,separators=(',',':')))
if __name__=='__main__':run(*map(int,sys.argv[1:]))
