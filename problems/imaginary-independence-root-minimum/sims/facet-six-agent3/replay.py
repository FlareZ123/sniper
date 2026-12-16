#!/usr/bin/env python3
"""Solver-free reproduction of the closed-Helly and reverse-mass theorem."""
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from math import comb
import argparse, os, re, subprocess, tempfile
from hull_rows import rows

ROOT=Path(__file__).resolve().parent
COUNTS={2:1,3:7,4:211,5:26473,6:19588746}
MAXP={2:2,3:3,4:5,5:7,6:10}
EXPECTED={24:(6,0),25:(21,0),26:(42,0),27:(92,24),28:(186,67)}
NODES={6:2,7:6,8:14,9:34,10:100,11:206,12:410,13:1585,14:5173,15:17021,16:49021,17:121476,18:281503,19:614985,20:1291814,21:2591588,22:4985817,23:9363383,24:17421433,25:31600225,26:56822274,27:101740554,28:179295405}

def shifted(a):
 return [sum((-1)**(j-i)*comb(j,i)*a[j] for j in range(i,len(a))) for i in range(len(a))]

def residue(a):
 x=(0,0,0,0)
 for k in reversed(a):
  u,v,w,z=x;x=(k-z,u,v-3*z,w)
 return x

def runorder(arg):
 exe,n=arg;profs=[];nodes=0
 for r in range(6,n+1):
  hr=list(rows(n,r));assert all(max(abs(x).bit_length() for x in z)+n+15<127 for z in hr)
  text='\n'.join(' '.join(map(str,z)) for z in hr)+'\n'
  p=subprocess.run([exe,str(n),str(r),str(10*n),'hull'],input=text,text=True,capture_output=True,check=True,env={**os.environ,'PRINT_ALL':'1'})
  lines=p.stdout.splitlines();d=lines[-1];assert d.startswith(f'DONE n={n} r={r} A={10*n} ')
  nodes+=int(re.search(r' nodes=(\d+)',d)[1]);t=[tuple(map(int,l.split()[1:])) for l in lines[:-1]]
  assert all(l.startswith('PROFILE ') for l in lines[:-1]);assert len(t)==int(re.search(r' valid=(\d+)',d)[1]);assert len(set(t))==len(t)
  for a in t:
   assert len(a)==r+1 and a[0]==1 and a[1]==n and residue(a)==(0,0,0,0)
   c=shifted(a);A=sum(j*max(z,0) for j,z in enumerate(c));B=sum(j*max(-z,0) for j,z in enumerate(c));assert A<=10*n and A-B==n
  profs.extend(t)
 live=[]
 for a in profs:
  c=shifted(a);A=sum(j*max(z,0) for j,z in enumerate(c))
  if 5*A-4*c[1]<=50*n:live.append((a,A,c))
 assert (len(profs),len(live))==EXPECTED.get(n,(0,0)),(n,len(profs),len(live))
 assert nodes==NODES[n],(n,nodes)
 return n,nodes,profs,live

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--max-order',type=int,default=26,choices=[26,27,28]);ap.add_argument('--jobs',type=int,default=4);ap.add_argument('--lean',default=None);a=ap.parse_args()
 with tempfile.TemporaryDirectory() as d:
  helly=str(Path(d)/'helly');mass=str(Path(d)/'mass')
  for source,exe in [('helly_closed.cpp',helly),('reverse_mass.cpp',mass)]:subprocess.run(['g++','-std=c++17','-O3',str(ROOT/source),'-o',exe],check=True)
  pts={(1,1,0),(1,0,1),(1,0,0)}
  for k in range(2,7):
   p=subprocess.run([helly,str(k)],text=True,capture_output=True,check=True);l=p.stdout.splitlines();m=re.match(r'k=(\d+) count=(\d+) nodes=(\d+) max=(\d+)',l[0]);assert m and int(m[1])==k and int(m[2])==COUNTS[k] and int(m[4])==MAXP[k]
   joint=[tuple(map(int,x.split()[1:])) for x in l if x.startswith('JOINT ')]
   assert sum(z[2] for z in joint)==COUNTS[k] and all(P<=10 and 5*P+4*max(-u,0)<=50 for P,u,_ in joint)
   j2=[tuple(map(int,x.split()[1:])) for x in l if x.startswith('JOINT2 ')];assert sum(z[4] for z in j2)==COUNTS[k]
   for P,u,cp,cn,_ in j2:pts.update(((P,u,-cn),(P,u,cp),(P,0,u),(P,0,0)))
   print(f'local k={k}: closed families={COUNTS[k]} max P={MAXP[k]} joint bound PASS',flush=True)
  dirs=[(5,-4,0),(1,-1,1),(20,-16,-7),(1,-1,0)]
  H=[max(a*p+b*q+c*r for p,q,r in pts) for a,b,c in dirs]
  print('coatom support directions and maxima:',list(zip(dirs,H)),flush=True)
  with ProcessPoolExecutor(max_workers=a.jobs) as ex:
   for n,nodes,prof,live in ex.map(runorder,[(mass,n) for n in range(6,a.max_order+1)]):
    extra=[]
    for C,A,c in live:
     if all(u*A+v*c[1]+w*2*c[2]<=n*h for (u,v,w),h in zip(dirs,H)):extra.append(C)
    if n==27:assert len(extra)==16
    if n==28:assert len(extra)==30
    print(f'order {n}: {n-5} ranks, {nodes} nodes, {len(prof)} profiles, {len(live)} after joint bound, {len(extra)} after coatom cuts',flush=True)
  if a.lean:subprocess.run([a.lean,str(ROOT/'GoldenFacetSixCore.lean')],check=True)
 print('PASS: no golden-root graph through order 26 with local maximal-clique membership <=6; larger-order residual counts are not exclusions.')
if __name__=='__main__':main()
