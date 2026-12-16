#!/usr/bin/env python3
"""Solver-free grouped one-neighbor proof check; regenerate with group_scan.py."""
import argparse,copy,json
from pathlib import Path
from colored import build,add_density,add_cube_shadow,cube_shadow_min
from project import objective_check

def check(k,out,u=None):
 M=build(8,13,k,mode=3,only_u=u,nonuniversal=True)
 def ray(N,r):assert r['status']=='excluded' and N.check(r['ray'])==r['bound']<0
 if out['stage']=='raw':ray(M,out['cert']);return (0,1)
 add_cube_shadow(M);add_density(M)
 if out['stage']=='density':ray(M,out['cert']);return (0,1)
 assert out['stage']=='complete';cv=M.countvars['H-z'][13];assert [s for s,z in out['top']]==[-1,1]
 L,U=[s*objective_check(M,[(cv,s)],z)for s,z in out['top']]
 def walk(node,lo,hi):
  assert (node['lo'],node['hi'])==(lo,hi)
  if 'children'in node:
   assert lo<hi and len(node['children'])==2;m=(lo+hi)//2
   return walk(node['children'][0],lo,m)+walk(node['children'][1],m+1,hi)
  N=copy.deepcopy(M);N.le([(cv,1)],hi,'range top upper');N.le([(cv,-1)],-lo,'range top lower');N.box['H-z'][13]=[lo,hi]
  vs=[N.var(('joint top',t),1)for t in range(lo,hi+1)];N.eq([(v,1)for v in vs],1,'joint top mass')
  N.eq([(cv,1)]+[(v,-t)for v,t in zip(vs,range(lo,hi+1))],0,'joint top count')
  for h in range(1,12):N.le([(N.countvars['H-z'][13-h],-1)]+[(v,cube_shadow_min(9,4,h,t))for v,t in zip(vs,range(lo,hi+1))],0,'joint top shadow')
  ray(N,node['cert']);return 1
 return 2,walk(out['tree'],L,U)

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='group');a=p.parse_args();n=m=0
 for k in range(1,13):
  out=json.loads((Path(a.root)/f'{k}-None.json').read_text());x,y=check(k,out);n+=x;m+=y;print('PASS group',k,x,y,flush=True)
 print('COMPLETE forward: 12 groups;',n,'objective bounds;',m,'negative rays',flush=True)
if __name__=='__main__':main()
