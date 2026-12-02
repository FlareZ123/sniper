#!/usr/bin/env python3
"""Independent exact terminal-product jets from direct union-find subset ranks.
Usage: g++ -O3 -std=c++17 balanced-flow-rank-replay.cpp -o rank-replay
python balanced-flow-replay.py ./rank-replay balanced-petersen.log balanced-heawood.log
"""
import ast, math, re, subprocess, sys
from fractions import Fraction as F

def mul(a,b):
 return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def power(a,k):
 if not k:return (F(1),F(0),F(0))
 if k<0:
  # reciprocal jet
  v,d,e=a;a=(1/v,-d/v**2,2*d*d/v**3-e/v**2);k=-k
 out=(F(1),F(0),F(0))
 while k:
  if k&1:out=mul(out,a)
  a=mul(a,a);k//=2
 return out

def calc(hist,p,n,s,L,z):
 y=1/z-1;A=1+y;b=p-n+1;nl=L.bit_count();ns=p-nl
 short=(A**s-1,s*A**(s-1),s*(s-1)*A**(s-2))
 long=(A**(s+1)-1,(s+1)*A**s,(s+1)*s*A**(s-1))
 rpow=[power((-y,F(-1),F(0)),i) for i in range(b+1)]
 spow=[power(short,i) for i in range(ns+1)];lpow=[power(long,i) for i in range(nl+1)]
 jet=[F(0)]*3
 for r,j,k,c in hist:
  t=mul(rpow[r],mul(spow[ns-j],lpow[nl-k]))
  jet=[a+c*v for a,v in zip(jet,t)]
 # f = y^(1-b) times terminal-product sum.
 f,d,e=mul(tuple(jet),power((y,F(1),F(0)),1-b))
 assert f>0
 return (f*e-d*d)/(f*f)

def check(exe,path):
 lines=open(path).read().splitlines();header=lines[0];name=header.split()[1]
 E=ast.literal_eval(header.split('edges ',1)[1].split(' rank ',1)[0]);p=len(E);n=1+max(max(e) for e in E)
 witnesses=[]
 for l in lines:
  if not l.startswith('WITNESS '):continue
  q=l.split();s=int(q[q.index('s')+1]);L=int(q[q.index('extra')+1]);z=F(q[q.index('z')+1]);witnesses.append((s,L,z))
 inp=f'{n} {p}\n'+''.join(f'{a} {b}\n' for a,b in E)+f'{len(witnesses)}\n'+'\n'.join(str(L) for s,L,z in witnesses)+'\n'
 out=subprocess.run([exe],input=inp,text=True,check=True,capture_output=True).stdout.splitlines();hs={}
 for l in out:
  if l.startswith('MASK '):L=int(l.split()[1]);hs[L]=[]
  else:hs[L].append(tuple(map(int,l.split())))
 vals=[]
 for s,L,z in witnesses:
  hist=hs[L];assert sum(c for r,j,k,c in hist)==2**p
  v=calc(hist,p,n,s,L,z);assert v>0
  vals.append(v)
 # Assert a simple common rational lower bound using exact arithmetic.
 lower=F(1,100);assert min(vals)>lower,(name,float(min(vals)))
 print(name,'independent strict witnesses',len(vals),'min curvature >',lower,'display approximation',float(min(vals)))
if __name__=='__main__':
 for path in sys.argv[2:]:check(sys.argv[1],path)
