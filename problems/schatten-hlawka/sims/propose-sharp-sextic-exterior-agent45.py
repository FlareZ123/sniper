#!/usr/bin/env python3
"""Numerical proposal engine for a strict exterior certificate.
Run the independent exact checker on the completed JSON before accepting it.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from pathlib import Path
import json,sys,time,importlib.util
import numpy as np
def module(name,filename):
 spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(filename));m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
tr=module('trace_proposal','adaptive-sextic-trace-agent45.py')
rp=module('exterior_replay','check-sharp-sextic-exterior-agent45.py')
K,S0,E0,SL,SH,REGIONS=rp.K,rp.S0,rp.E0,rp.SL,rp.SH,rp.REGIONS
point,target=rp.point,rp.target
@lru_cache(None)
def dat(p):
 l=point(p);return tuple(x**6 for x in l),target(l[-1])**6
def decode(cert):
 a,b,t=(tuple(map(Q,cert[k])) for k in ('alpha','beta','t'));assert min(a+b+t)>0 and all(6*x*y**5>=1 for x,y in zip(b,t));h=6*sum(t)**5;return tuple(x*h for x in a),cert
def convert(x):
 row=tr.convert(x)
 if row is None:return None
 return decode(row[2])
def exact_leaf(row,vs):return all(sum(x*y for x,y in zip(row[0],dat(p)[0]))<=dat(p)[1] for p in vs)
def main(src,filename):
 assert Q(816,25)+Q(784,25)*S0**6<=target(S0)**6
 assert Q(816,25)+Q(784,25)==target(Q(1))**6
 sf=lambda t:(2-t)**6/(243*(2+t**6))
 assert sf(Q(739,1000))<SL**6<SH**6<sf(Q(725,1000))
 start=time.monotonic();last=0;rows=[decode(c) for c in json.loads(Path(src).read_text())['certs']];m=np.array([list(map(float,row[0])) for row in rows]);print('loaded',len(rows),flush=True)
 stack=[(r,0) for r in REGIONS];nodes=leaves=depth=tri=discard=0;used=set()
 while stack:
  box,d=stack.pop();nodes+=1;depth=max(depth,d);vs=tuple(product(*box));ls=[point(p) for p in vs]
  if all(a>s for a,b,c,s in ls) or all(c<0 for a,b,c,s in ls):leaves+=1;discard+=1;continue
  if all(1+s+2*c<=target(s) for a,b,c,s in ls):leaves+=1;tri+=1;continue
  x=np.array([list(map(float,dat(p)[0])) for p in vs]);t=np.array([float(dat(p)[1]) for p in vs]);g=np.min(t[None,:]-m@x.T,axis=1);idx=np.flatnonzero(g>=-1e-10)
  good=next((int(i) for i in idx if exact_leaf(rows[i],vs)),None)
  if good is not None:leaves+=1;used.add(good);continue
  center=tuple((a+b)/2 for a,b in box);l=tuple(map(float,point(center)));tar=float(target(point(center)[3]));cg=tar-(m@np.array(l)**6).min()**(1/6)
  if d>=3 and (cg<max(.000005,.00005/(1+d/10)) or (d%3==0 and cg<.0005)):
   xx=tr.optimize(l,tmax=65536);gap=tar-tr.objective(xx,l)
   if gap<.0002:xx=tr.optimize(l,x0=xx,tmax=1048576);gap=tar-tr.objective(xx,l)
   if gap<.00002:xx=tr.optimize(l,x0=xx,tmax=16777216);gap=tar-tr.objective(xx,l)
   if gap<.000003:xx=tr.optimize(l,x0=xx,tmax=67108864);gap=tar-tr.objective(xx,l)
   if gap>0:
    row=convert(xx)
    if row is not None:
     rows.append(row);m=np.vstack([m,list(map(float,row[0]))])
     if exact_leaf(row,vs):leaves+=1;used.add(len(rows)-1);continue
   if d>=40 and gap<1e-7:raise RuntimeError(('uncertified',l,gap))
  assert d<60,('depth',d,l)
  def edge(ax):
   others=[j for j in range(3) if j!=ax];v=[]
   for fixed in product(*(box[j] for j in others)):
    a=list(center);b=list(center);a[ax],b[ax]=box[ax]
    for i,j in enumerate(others):a[j]=b[j]=fixed[i]
    v.append(sum((x-y)**2 for x,y in zip(point(tuple(a)),point(tuple(b)))))
   return max(v)
  ax=max(range(3),key=edge);mid=center[ax];a=list(box);b=list(box);a[ax]=(box[ax][0],mid);b[ax]=(mid,box[ax][1]);stack.extend(((tuple(a),d+1),(tuple(b),d+1)))
  if time.monotonic()-last>10:
   print('progress',nodes,leaves,len(rows),depth,'stack',len(stack),'used',len(used),'seconds',round(time.monotonic()-start,1),flush=True);last=time.monotonic()
 assert nodes==2*leaves-len(REGIONS)
 print('PROPOSED BOX',K,'nodes',nodes,'leaves',leaves,'certs',len(rows),'used',len(used),'depth',depth,'triangle',tri,'discard',discard,'seconds',time.monotonic()-start,flush=True)
 Path(filename).write_text(json.dumps({'K':str(K),'box':True,'certs':[rows[i][1] for i in sorted(used)]})+'\n')
 print('Running independent exact replay...',flush=True);rp.main(filename)
if __name__=='__main__':main(sys.argv[1],sys.argv[2])
