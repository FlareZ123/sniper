#!/usr/bin/env python3
"""Solver-free extension of A3's membership-six exclusion through n=27.
   Reuses the frozen exact descending mass census, then checks integer support
   certificates. No floating-point LP or external solver is used here."""
from pathlib import Path
import sys, argparse, subprocess, tempfile, json, os, re
from concurrent.futures import ProcessPoolExecutor
ROOT=Path(__file__).resolve().parent
PREV=ROOT.parent/'facet-six-agent3'
sys.path.insert(0,str(PREV))
from replay import runorder, shifted, COUNTS, MAXP

def compile_cpp(source,exe):
 subprocess.run(['g++','-std=c++17','-O3',str(source),'-o',str(exe)],check=True)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--lean',default=None);a=ap.parse_args()
 dirs=[(5,-4,0),(1,-1,1),(20,-16,-7),(1,-1,0)];H=[50,17,200,11]
 data=json.loads((ROOT/'directions.json').read_text());cert={ (n,r,tuple(c)):(w,h) for n,r,c,w,h in data };assert len(cert)==len(data)==44
 with tempfile.TemporaryDirectory() as d:
  d=Path(d);helly=d/'helly';mass=d/'mass';orbit=d/'orbit';support=d/'support'
  # Emit precisely the high positive-mass families, without changing recursion.
  src=(PREV/'helly_closed.cpp').read_text();assert src.count('hist[p]++;')==1
  (d/'emit.cpp').write_text(src.replace('hist[p]++;','if(p>=7)cout<<"HIGH "<<fam<<" "<<p<<"\\n";hist[p]++;'))
  for source,exe in [(d/'emit.cpp',helly),(PREV/'reverse_mass.cpp',mass),(ROOT/'high_orbits.cpp',orbit),(ROOT/'size_support.cpp',support)]:compile_cpp(source,exe)
  pts={(1,1,0),(1,0,1),(1,0,0)};families=[]
  for k in range(2,7):
   p=subprocess.run([str(helly),str(k)],text=True,capture_output=True,check=True);l=p.stdout.splitlines();m=next(re.match(r'k=(\d+) count=(\d+) nodes=(\d+) max=(\d+)',x) for x in l if x.startswith('k='));assert int(m[1])==k and int(m[2])==COUNTS[k] and int(m[4])==MAXP[k]
   j2=[tuple(map(int,x.split()[1:])) for x in l if x.startswith('JOINT2 ')];assert sum(z[4] for z in j2)==COUNTS[k]
   for P,u,cp,cn,_ in j2:pts.update(((P,u,-cn),(P,u,cp),(P,0,u),(P,0,0)))
   if k>=5:
    q=subprocess.run([str(orbit),str(k)],input=p.stdout,text=True,capture_output=True,check=True);families.extend(q.stdout.splitlines());print(f'local k={k}: {COUNTS[k]} families; orbit counts {q.stderr.strip()}',flush=True)
  assert len(families)==1175;fp=d/'orbits.txt';fp.write_text('\n'.join(families)+'\n')
  assert H==[max(a*p+b*q+c*r for p,q,r in pts) for a,b,c in dirs]
  with ProcessPoolExecutor(max_workers=2) as ex:orders=list(ex.map(runorder,[(str(mass),27),(str(mass),28)]))
  pairs=[];unresolved=[]
  for n,nodes,profs,live in orders:
   x=[]
   for C,A,c in live:
    if all(u*A+v*c[1]+w*2*c[2]<=n*h for (u,v,w),h in zip(dirs,H)):x.append((C,c))
   assert len(x)=={27:16,28:30}[n]
   for C,c in x:
    r=len(C)-1;q=r-3;assert c[r]==1 and c[r-1]==c[r-2]==0 and c[q]>=0
    k=(n,r,tuple(c));v=cert.pop(k,None)
    if v is None:unresolved.append(k);continue
    w,h=v;assert len(w)==r and all(0<=a<=1000 for a in w)
    target=sum(j*c[j]*w[j-1] for j in range(1,r+1));assert target>n*h
    pairs.append((n,r,c,w,h,target))
  assert not cert and len(pairs)==44 and len(unresolved)==2 and all(x[0]==28 for x in unresolved)
  queries='\n'.join(' '.join(map(str,[r,c[r-3],7,0,0]+w)) for n,r,c,w,h,target in pairs)+'\n'
  p=subprocess.run([str(support),str(fp)],input=queries,text=True,capture_output=True,check=True)
  ans=p.stdout.splitlines();assert len(ans)==len(pairs)
  for (n,r,c,w,h,target),line in zip(pairs,ans):
   v,node,*_=map(int,line.split());assert v==h,(n,r,c,v,h);assert target>n*v
   print(f'PASS n={n} r={r} bound={v} target={target} gap={target-n*v} nodes={node}',flush=True)
  print('Unresolved order-28 shifted profiles:',unresolved,flush=True)
  if a.lean:subprocess.run([a.lean,'--error=hasSorry',str(ROOT/'GoldenFacetSizeCore.lean')],check=True)
  print('PASS: membership cap six impossible through order 27; two order-28 relaxed profiles remain.')
if __name__=='__main__':main()
