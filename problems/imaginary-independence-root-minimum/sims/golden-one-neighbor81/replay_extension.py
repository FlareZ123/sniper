#!/usr/bin/env python3
"""One-neighbor extensions of golden-order23-colored-u12-agent81.tar.gz.
Run from an extracted copy of that archive with hall_top.py alongside.
Modes: generate exact certificates or solver-free check existing certificates.
"""
import argparse,copy,json,sys,time
from pathlib import Path
from colored import build,add_density,add_cube_shadow,exact_objective
from warm import Warm
from project import objective_check
from hall_top import add_hall_top,add_unique_mixed_cap

def states(scope):
 if scope in ('all','forward'):
  for u in range(8,12):
   for k in range(1,13):
    for v in range(max(1,u+k-13),min(u,k,11)+1):yield 8,13,k,u,v
 if scope in ('all','reverse'):
  for k in range(1,10):
   for v in range(max(1,k-1),min(8,k)+1):yield 12,9,k,8,v

def path_for(root,st):return Path(root)/('-%s.json'%'-'.join(map(str,st))).lstrip('-')

def check_ray(M,r):
 assert r['status']=='excluded' and M.check(r['ray'])==r['bound']<0

def fixed(M,cv,t,u,v):
 N=copy.deepcopy(M);N.eq([(cv,1)],t,'fixed top');N.box['whole'][13]=[t,t]
 z=t-int(u==12)-int(v==11);assert z>=0
 N.box['H-z'][13]=[z,z];add_cube_shadow(N);return N

def hall_model(k,u,v,t,unique=False):
 M=build(12,9,k,mode=3,only_u=u,only_v=v,nonuniversal=True)
 cv=M.countvars['whole'][13];M.eq([(cv,1)],t,'fixed top');M.box['whole'][13]=[t,t];M.box['H-z'][13]=[t,t]
 add_cube_shadow(M);add_density(M);add_hall_top(M,k,t)
 if unique:add_unique_mixed_cap(M,k)
 return M

def generate(st,limit=90):
 a,b,k,u,v=st;M=build(a,b,k,mode=3,only_u=u,only_v=v,nonuniversal=True);r=M.solve(limit)
 if r['status']=='excluded':return {'stage':'raw','cert':r}
 add_cube_shadow(M);add_density(M);r=M.solve(limit)
 if r['status']=='excluded':return {'stage':'cube-density','cert':r}
 cv=M.countvars['whole'][13];engine=Warm(M,limit);log=[]
 for sign in (-1,1):
  z,status=engine.objective([(cv,sign)])
  if z is None:z,status=exact_objective(M,[(cv,sign)],limit)
  assert z is not None,('open objective',st,sign,status)
  objective_check(M,[(cv,sign)],z);log.append((sign,z))
 L,U=-log[0][1]['bound'],log[1][1]['bound'];out={'stage':'top','top':log,'cases':{},'residual':{}}
 for t in range(L,U+1):
  N=fixed(M,cv,t,u,v);r=N.solve(limit);out['cases'][str(t)]=r
  if r['status']=='excluded':continue
  assert a==12 and b==9 and 1<=t<=4,('unclosed branch',st,t)
  P=hall_model(k,u,v,t);q=P.solve(limit)
  if q['status']=='excluded':out['residual'][str(t)]={'kind':'hall','cert':q}
  else:
   assert t==1,('open Hall branch',st,t)
   P=hall_model(k,u,v,t,True);q=P.solve(limit);check_ray(P,q);out['residual'][str(t)]={'kind':'unique','cert':q}
 return out

def check(st,out):
 a,b,k,u,v=st;M=build(a,b,k,mode=3,only_u=u,only_v=v,nonuniversal=True)
 if out['stage']=='raw':check_ray(M,out['cert']);return (0,1,0,0)
 add_cube_shadow(M);add_density(M)
 if out['stage']=='cube-density':check_ray(M,out['cert']);return (0,1,0,0)
 assert out['stage'] in ('top','top-complete')
 cv=M.countvars['whole'][13];assert [s for s,z in out['top']]==[-1,1]
 L,U=[s*objective_check(M,[(cv,s)],z)for s,z in out['top']];cases=out['cases'];res=out.get('residual',{})
 assert set(map(int,cases))==set(range(L,U+1));n=h=w=0
 for t in range(L,U+1):
  r=cases[str(t)]
  if r['status']=='excluded':N=fixed(M,cv,t,u,v);check_ray(N,r);n+=1
  else:
   assert a==12 and b==9 and 1<=t<=4
   q=res[str(t)];kind=q['kind'];assert kind in ('hall','unique')and(kind!='unique'or t==1)
   P=hall_model(k,u,v,t,kind=='unique');check_ray(P,q['cert']);h+=kind=='hall';w+=kind=='unique'
 assert set(res)=={t for t,r in cases.items()if r['status']!='excluded'}
 return 2,n,h,w

def collect_local(st):
 a,b,k,u,v=st;key='-'.join(map(str,st));p=Path('more2')/(key+'.json')
 if not p.exists():p=Path('more')/(key+'.json')
 out=json.loads(p.read_text());out['residual']={}
 for t,r in out.get('cases',{}).items():
  if r['status']=='excluded':continue
  q=json.loads(Path(f'hall/{k}-{u}-{v}-{t}-166-193.json').read_text());kind='hall'
  if q['status']!='excluded':q=json.loads(Path(f'unique/{k}-{u}-{v}-166-193.json').read_text());kind='unique'
  out['residual'][t]={'kind':kind,'cert':q}
 return out

def main():
 ap=argparse.ArgumentParser();ap.add_argument('scope',choices=['all','forward','reverse']);ap.add_argument('--root',default='one-neighbor-certs');ap.add_argument('--generate',action='store_true');ap.add_argument('--collect-local',action='store_true');ap.add_argument('--state',nargs=5,type=int);ap.add_argument('--limit',type=float,default=90);args=ap.parse_args()
 Path(args.root).mkdir(exist_ok=True,parents=True);tot=[0]*4;n=0
 for st in states(args.scope):
  if args.state and tuple(args.state)!=st:continue
  p=path_for(args.root,st)
  if args.collect_local:out=collect_local(st);p.write_text(json.dumps(out,separators=(',',':')))
  elif args.generate:
   if p.exists():out=json.loads(p.read_text())
   else:out=generate(st,args.limit);p.write_text(json.dumps(out,separators=(',',':')))
  else:out=json.loads(p.read_text())
  nums=check(st,out);tot=[x+y for x,y in zip(tot,nums)];n+=1;print('PASS',st,nums,flush=True)
 print('COMPLETE',args.scope,n,'states;',tot,'objective bounds, ordinary rays, Hall rays, unique rays',flush=True)
if __name__=='__main__':main()
