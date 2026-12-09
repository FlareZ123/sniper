#!/usr/bin/env python3
"""Exact cap-three exclusion through order 34; additional cap-four order-27 cases."""
from pathlib import Path
from importlib.util import spec_from_file_location,module_from_spec
import subprocess,tempfile,sys
def load(name,file):
 spec=spec_from_file_location(name,Path(__file__).with_name(file));m=module_from_spec(spec);spec.loader.exec_module(m);return m
h=load("hall3","golden-ratio-hall-three-agent12.py")
f=load("hall5","golden-ratio-hall-five-agent12.py")
ENC='1:-1000,1000,-1000,1000;2:-1000,1000,-1000,0;1:-1000,1000,1000,-200;1:-193,781,1000,-1000;1:-120,792,1000,-1000;1:71,443,160,-1000;1:73,398,-55,-1000;1:53,400,-136,-1000;9:-;10:58,397,-141,-1000;1:58,397,-143,-1000;1:-5,1000,959,-1000;1:159,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0'
PIV={10:[(0,0),(0,1),(2,8),(6,8),(-1,1),(-1,2),(-1,3)],18:[(9,0),(7,3),(5,7),(4,8),(5,8),(10,8),(14,8)]}
EXPECTED={11:(8250405,0,0),12:(59729,15735,0),13:(109,0,0),14:(73075280,130890,0),15:(218334220,764,0),16:(2339902,19,0),17:(1530,1,0)}
ENC4='1:-1000,1000,-1000,1000;1:-1000,1000,-1000,0;1:-1000,1000,1000,-276;1:-1000,1000,1000,-200;1:-225,796,1000,-1000;1:-150,732,1000,-1000;1:39,460,247,-1000;1:15,404,67,-1000;1:-13,407,44,-1000;7:-;5:-13,401,22,-1000;1:-8,402,27,-1000;1:-16,1000,745,-1000;1:243,1000,1000,1000;2:1000,1000,-964,1000;1:0,1,0,0'
PIV4={10:[(1,0),(0,1),(0,2),(1,18),(5,18),(-1,2),(-1,3),(-1,4)],11:[(3,0),(0,4),(0,7),(0,8),(2,18),(6,18),(-1,3),(-1,4)],13:[(5,0),(1,7),(2,8),(0,16),(0,17),(4,18),(8,18),(-1,4)],16:[(8,0),(5,8),(3,16),(2,17),(1,18),(2,18),(7,18),(11,18)]}
def decode(enc,N):
 ds=[]
 for v in enc.split(';'):
  k,d=v.split(':');ds.extend([None if d=='-' else tuple(map(int,d.split(',')))]*int(k))
 assert len(ds)==N;return ds
def support(sh,r,N,D):
 cols=[(ta,h.mul(h.power(h.P,a-r),w)) for al,ta,w in sh for a in range(r-al)]
 assert h.dot(D,h.H)>sum(max(h.dot(D,v) for ta,v in cols if ta<=j) for j in range(N-r))

def generate4(r,sh,N=27):
 from math import gcd,lcm
 from functools import reduce
 m=4;t=N-r;dim=8
 cs=[(a,s) for s,(al,ta,w) in enumerate(sh) for a in range(r-al)]+[(-1,k) for k in range(1,m+1)]
 A=[];cost=[]
 for a,s in cs:
  if a>=0:
   al,ta,w=sh[s];A.append(h.mul(h.power(h.P,a-r),w)+tuple(int(ta<k) for k in range(1,m+1)));cost.append(1)
  else:A.append((0,)*4+tuple(-int(k==s) for k in range(1,m+1)));cost.append(0)
 target=h.H+tuple(range(1,m+1))
 pivkeys=[(7,0),(4,8),(2,16),(1,17),(0,18),(1,18),(6,18),(10,18)]
 piv=[cs.index(c) for c in pivkeys];B=h.inverse([[A[j][i] for j in piv] for i in range(dim)])
 q=[tuple(h.dot(row,v) for row in B) for v in A];z=tuple(h.dot(row,target) for row in B);pc=[cost[i] for i in piv];sl=[c-h.dot(pc,v) for c,v in zip(cost,q)];assert min(sl)>=0
 budget=t-h.dot(pc,z);assert budget>=0
 den=lcm(budget.denominator,*(x.denominator for x in sl));S=int(budget*den);ix=sorted((i for i,s in enumerate(sl) if 0<s<=budget),key=lambda i:sl[i]);w=[int(sl[i]*den) for i in ix];g=reduce(gcd,w+[S]);w=[a//g for a in w];S//=g
 zero=[i for i,s in enumerate(sl) if not s and i not in piv];L=lcm(*(x.denominator for v in q for x in v),*(x.denominator for x in z));Q=[tuple(int(x*L) for x in v) for v in q];z0=tuple(int(x*L) for x in z)
 assert S==49650760 and len(ix)==170 and len(zero)==0
 rows=[[dim,t,len(ix),len(zero),len(cs),S,L],piv,pc,z0]+[[i,cost[i],a,*Q[i]] for i,a in zip(ix,w)]+[[i,cost[i],0,*Q[i]] for i in zero]
 return '\n'.join(' '.join(map(str,row)) for row in rows)+'\n'

def main():
 sh=h.shapes(3);assert sh==f.shapes(3)
 with tempfile.TemporaryDirectory() as d:
  exe=Path(d)/'hall';subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('golden-ratio-hall-advanced-agent12.cpp')),'-o',str(exe)],check=True)
  for r,D in enumerate(decode(ENC,34),1):
   if len(sys.argv)>1 and r!=int(sys.argv[1]):continue
   if D is not None:support(sh,r,34,D);continue
   if r in PIV:
    S,w=f.budget(r,34,sh,PIV[r],3);assert not f.attainable(S,w);print('UNATTAINABLE',r,S,len(w),flush=True);continue
   inp=h.generate(r,sh,34);cmd=[str(exe)]
   if r==14:
    lines=inp.splitlines();dim,t,k,nz,n,S,L=map(int,lines[0].split());pos=[list(map(int,x.split())) for x in lines[4:4+k]]
    pos.sort(key=lambda x:(x[1],next((j for j in range(3) if x[3+j]>0),3),-x[2]))
    inp='\n'.join(lines[:4]+[' '.join(map(str,x)) for x in pos]+lines[4+k:])+'\n';cmd.append('group')
   res=subprocess.run(cmd,input=inp,text=True,capture_output=True,check=True)
   print('CASE',r,res.stdout.strip(),flush=True)
   assert res.stdout.splitlines()==['DONE '+' '.join(map(str,EXPECTED[r]))]
  if len(sys.argv)==1:
   print('PASS all 34 clique sizes')
   inp=generate4(15,f.shapes(4));res=subprocess.run([str(exe)],input=inp,text=True,capture_output=True,check=True)
   assert res.stdout.splitlines()==['DONE 1143158 8 0'];print('CAP4 order27 r15',res.stdout.strip(),flush=True)
 if len(sys.argv)==1:
  sh=f.shapes(4);assert len(sh)==19
  for r,D in enumerate(decode(ENC4,27),1):
   if D is not None:support(sh,r,27,D)
   elif r in PIV4:
    S,w=f.budget(r,27,sh,PIV4[r],4);assert not f.attainable(S,w);print('CAP4 UNATTAINABLE',r,S,len(w))
  print('CAP4 partial: excluded all r outside 12,14 at order 27')
if __name__=='__main__':main()
