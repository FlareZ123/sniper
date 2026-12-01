#!/usr/bin/env python3
"""Independent exact Bernstein control proof; C++ checker verifies rounded controls
by exact integer congruence/DD or Bareiss. No floating result can accept a cell."""
from fractions import Fraction as F
from math import comb,lcm
from pathlib import Path
import subprocess,sys,time,importlib.util
import numpy as np
spec=importlib.util.spec_from_file_location('reconstruct',Path(__file__).with_name('independent-sextic-reconstruct-agent43.py'))
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
build,IJ,K,N=mod.build,mod.IJ,mod.K,mod.N

def transform(net,axis,lo,hi):
 a=np.moveaxis(net,axis,0);shape=a.shape;d=len(a)-1
 q=lcm(lo.denominator,hi.denominator);l=int(lo*q);w=int((hi-lo)*q)
 S=np.array([[comb(k,j)*l**(k-j)*w**j*q**(d-k) if k>=j else 0 for k in range(d+1)] for j in range(d+1)],dtype=object)
 den=lcm(*(comb(d,j) for j in range(d+1)))
 T=np.array([[comb(i,j)*(den//comb(d,j)) if j<=i else 0 for j in range(d+1)] for i in range(d+1)],dtype=object)
 return np.moveaxis((T@(S@a.reshape(d+1,-1))).reshape(shape),0,axis)

def rounded(v):
 mx=max(abs(x) for x in v);s=max(1,(mx+10**12-1)//10**12)
 r=[x//s for x in v]
 if s>1:
  for k,(i,j) in enumerate(IJ):
   if i==j:r[k]-=N
 assert max(abs(x) for x in r)<=10**12+N
 return r

def prove(arr,exe):
 base=transform(arr,0,F(725,1000),F(739,1000));base=transform(base,2,F(0),F(27,20))
 stack=[(F(0),F(1),0)];leaves=[];dd=bb=attempts=0
 start=time.monotonic()
 while stack:
  lo,hi,depth=stack.pop();attempts+=1
  net=transform(base,1,lo,hi);rows=net.reshape(-1,K)
  payload=str(len(rows))+'\n'+'\n'.join(' '.join(map(str,rounded(row))) for row in rows)+'\n'
  p=subprocess.run([exe],input=payload,text=True,capture_output=True)
  if p.returncode==0:
   a=p.stdout.split();assert a[:2]==['PASS',str(len(rows))];dd+=int(a[4]);bb+=int(a[6]);leaves.append((lo,hi));print('leaf',lo,hi,p.stdout.strip(),'elapsed',round(time.monotonic()-start,2),flush=True)
  else:
   assert p.returncode==2 and depth<8,(p.returncode,p.stdout,p.stderr)
   mid=(lo+hi)/2;stack.extend([(mid,hi,depth+1),(lo,mid,depth+1)]);print('split',lo,hi,p.stdout.strip(),flush=True)
 leaves.sort();assert leaves[0][0]==0 and leaves[-1][1]==1 and all(a[1]==b[0] for a,b in zip(leaves,leaves[1:]));assert attempts==2*len(leaves)-1
 assert dd+bb==len(leaves)*arr.shape[0]*9
 print('PASS exact full box:',len(leaves),'leaves',dd+bb,'controls;',dd,'integer congruence/DD,',bb,'Bareiss',flush=True)
if __name__=='__main__':
 arr,_=build(sys.argv[1]);prove(arr,sys.argv[2])
