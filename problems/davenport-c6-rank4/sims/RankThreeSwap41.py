#!/usr/bin/env python3
"""Rank-three outsider gate. Exact neighbor census, grouped pure/mixed tests.

Usage: python3 RankThreeSwap41.py /path/to/one-domains.txt /path/to/zero-domains.txt
The two input files are the frozen rank-free A47 domains. The C++ worker
GroupedPure41.cpp must be in the same directory as this script.
"""
import hashlib
import subprocess
import sys
import tempfile
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from pathlib import Path

BASE=(17,17,23,23,55,55,80,80,68,68,93,93)
EXPECTED=("4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82",
          "4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376")

def enc(v): return sum(x*5**i for i,x in enumerate(v))
V=[tuple((x//5**i)%5 for i in range(4)) for x in range(625)]
def diff(a,b): return tuple((x-y)%5 for x,y in zip(V[a],V[b]))
def proj(v):
 c=next((x for x in v if x),0)
 return tuple(x*pow(c,-1,5)%5 for x in v) if c else v

def doubles(y):
 return sum(len(set(y[k:k+4]))==2 and all(y[k:k+4].count(a)==2 for a in set(y[k:k+4])) for k in (0,4,8))

def common_rad(y):
 for d in (1,2,3):
  dirs={proj(diff(y[k+i],y[k+(i^d)])) for k in (0,4,8) for i in range(4)
        if i<(i^d) and y[k+i]!=y[k+(i^d)]}
  if len(dirs)==1:
   v=next(iter(dirs));q=2 if d==1 else 1
   if all(y[k]!=y[k+q] and proj(diff(y[k],y[k+q]))!=v for k in (0,4,8)):
    yield d,v

def canonv(vs,dim):
 """Coordinates in greedy first independent actual labels; None if rank deficient."""
 rows={};vout=[];r=0
 for xx in vs:
  x=list(xx);c=[0]*dim
  for i in sorted(rows):
   a,b=rows[i];k=x[i]
   if k:
    x=[(s-k*t)%5 for s,t in zip(x,a)];c=[(s+k*t)%5 for s,t in zip(c,b)]
  if any(x):
   i=next(i for i,t in enumerate(x) if t);u=pow(x[i],-1,5)
   z=[(-s*u)%5 for s in c];z[r]=u
   rows[i]=([s*u%5 for s in x],z);c=[0]*dim;c[r]=1;r+=1
  vout.append(enc(c))
 return tuple(vout) if r==dim else None

def canon(y): return canonv([V[i] for i in y],4)

def binary_perms():
 for rp in permutations(range(3)):
  for lo in permutations((1,2,3)):
   m=(0,)+lo;assert m[1]^m[2]==m[3]
   for s,t in product(range(4),repeat=2):
    shifts=(s,t,s^t)
    yield tuple(4*rp[r]+(m[i]^shifts[r]) for r in range(3) for i in range(4))

def read(f,sha,n):
 raw=Path(f).read_bytes();assert hashlib.sha256(raw).hexdigest()==sha
 out=[]
 for l in raw.decode().splitlines():
  a=list(map(int,l.split()));y=tuple(a[:12]);a=a[12:];D=[]
  for i in range(12):
   k=a[0];D.append(a[1:k+1]);a=a[k+1:]
   assert y[i] in D[-1]
  assert not a
  out.append((y,D))
 assert len(out)==n
 return out

def neighbor_census(data):
 known={canon(y) for y,D in data};assert len(known)==966 and None not in known
 raw=set();counts=Counter()
 for y,D in data:
  for g,domain in enumerate(D):
   for z in domain:
    if z==y[g]:continue
    t=y[:g]+(z,)+y[g+1:];counts['alternative']+=1
    if doubles(t)>1:continue
    counts['lowdouble']+=1
    if list(common_rad(t)):
     counts['candidate']+=1;raw.add(t)
 assert counts=={'alternative':29595,'lowdouble':28571,'candidate':15920}
 assert len(raw)==13686
 gl={canon(y) for y in raw};assert None not in gl
 assert len(gl)==11988 and len(gl&known)==423
 gl-=known;assert len(gl)==11565
 P=defaultdict(list);Vbase=[V[i][:3] for i in BASE]
 for p in binary_perms():
  b=canonv([Vbase[i] for i in p],3)
  inv=tuple(p.index(i) for i in range(12));P[b].append(inv)
 assert len(P)==36 and {len(v) for v in P.values()}=={16}
 out=set();normal=0
 for y in gl:
  vs=[V[i] for i in y]
  for d,k in common_rad(y):
   j=next(i for i,x in enumerate(k) if x);assert k[j]==1
   pv=[tuple((v[i]-v[j]*k[i])%5 for i in range(4) if i!=j) for v in vs]
   p=canonv(pv,3)
   if p not in P:continue
   normal+=1
   # The dictionary supplies the inverse binary permutations taking the
   # quotient GL-normal form to BASE; all 16 are tested for canonicalization.
   out.add(min(canonv([vs[i] for i in pp],4) for pp in P[p]))
 assert normal==9452 and len(out)==4652
 print('neighbors',dict(counts),'raw',len(raw),'GL after known',len(gl),
       'normal-form records',normal,'canonical',len(out),flush=True)
 return sorted(out)

GOOD=[J for J in combinations(range(12),3) if len({g//4 for g in J})==1 or (J[0]+4)^(J[1]+4)^(J[2]+4)==0]
assert len(GOOD)==28

def poly(y,exps):
 p={0:1}
 for a,k in zip(y,exps):
  for _ in range(k):
   q={}
   for b,v in p.items():
    for i,c in enumerate(V[a]):
     if c and V[b][i]<4:
      t=b+5**i;q[t]=(q.get(t,0)+v*c)%5
   p={t:v for t,v in q.items() if v}
 return p

def mixed(Y,survivors):
 counts=Counter()
 for i,a,b in survivors:
  y=Y[i];vs=list(dict.fromkeys(y));g=[vs.index(t) for t in y];cut=len(vs)//2
  m=[a//5**j%5 for j in range(cut)]+[b//5**j%5 for j in range(len(vs)-cut)]
  assert sum(m)==13
  rad=list(common_rad(y));assert len(rad)==1
  d,k=rad[0]
  for h,v in enumerate(vs):
   if m[h]==0:continue
   rows=[]
   for J in GOOD:
    ex=m.copy()
    for j in J:ex[g[j]]+=1
    ex[h]-=1;p=poly(vs,ex)
    row=tuple(p.get(624-5**j,0) for j in range(4))
    assert sum(x*t for x,t in zip(row,V[v]))%5==3
    rows.append(row)
   D={x for x in range(625) if all(sum(s*t for s,t in zip(r,V[x]))%5==3 for r in rows)}
   line={enc(tuple((s+t*j)%5 for s,t in zip(V[v],k))) for j in range(5)}
   assert v in D and D<=line
   counts[len(D)]+=1
 assert counts=={1:195,5:3}
 print('mixed replacement domains',dict(counts),'outside-radical survivors 0',flush=True)

def main():
 assert len(sys.argv)==3
 data=read(sys.argv[1],EXPECTED[0],256)+read(sys.argv[2],EXPECTED[1],710)
 Y=neighbor_census(data)
 with tempfile.TemporaryDirectory() as td:
  td=Path(td);labels=td/'labels.txt';exe=td/'grouped-pure'
  labels.write_text(''.join(' '.join(map(str,y))+'\n' for y in Y))
  subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('GroupedPure41.cpp')),'-o',str(exe)],check=True)
  ranges=[(0,1000,27129920,1),(1000,2000,45356647,0),(2000,3000,41056197,6),
          (3000,4000,110266534,11),(4000,4652,96906716,4)]
  jobs=[subprocess.Popen([str(exe),str(labels),str(lo),str(hi)],stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
        for lo,hi,n,k in ranges]
  allsurv=[];total=0
  for job,(lo,hi,n,k) in zip(jobs,ranges):
   out,err=job.communicate();assert job.returncode==int(k>0)
   assert f'profiles {n} survivors {k}' in err.splitlines()[-1],err
   sv=[tuple(map(int,l.split())) for l in out.splitlines()]
   assert len(sv)==k and all(lo<=s[0]<hi for s in sv)
   allsurv+=sv;total+=n;print(err.splitlines()[-1],flush=True)
  assert total==320716014 and len(allsurv)==22
  mixed(Y,allsurv)
 print('PASS: all rank-three outsider neighbors excluded',flush=True)

if __name__=='__main__':main()
