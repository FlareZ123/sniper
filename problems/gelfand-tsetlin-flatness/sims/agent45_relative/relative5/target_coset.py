#!/usr/bin/env python3
# Restrict every stage to ancestors of selected complete final sectors.
from pathlib import Path
from sys import argv
from functools import lru_cache
import math

def read(path):
 with open(path) as f:
  np,no,ns=map(int,next(f).split());s=[next(f).split() for _ in range(ns)];rows=[tuple(map(int,line.split())) for line in f]
 assert len(rows)==no
 return np,no,s,rows

def write(path,np,s,rows):
 with open(path,'w') as f:
  print(np,len(rows),len(s),file=f)
  for row in s:print(*row,file=f)
  for row in rows:print(*row,file=f)

@lru_cache(None)
def parts(n,m=None):
 if n==0:return ((),)
 if m is None:m=n
 return tuple((i,)+p for i in range(min(n,m),0,-1) for p in parts(n-i,i))
def vert(a,b):
 return all((a[i] if i<len(a) else 0)<=b[i]<=(a[i] if i<len(a) else 0)+1 for i in range(len(b))) and len(b)>=len(a)
def horiz(a,b):
 return len(b)>=len(a) and all((a[i] if i<len(a) else 0)<=b[i] and (b[i+1] if i+1<len(b) else 0)<=(a[i] if i<len(a) else 0) for i in range(len(b)))
@lru_cache(None)
def support(z,sgn):
 a={()};n=0
 for j,k in enumerate(z):
  n+=k
  a={b for b in parts(n) if any((vert if sgn>>j&1 else horiz)(c,b) for c in a)}
 return a

def shape(pt,w,n):
 a=[]
 for i,x in enumerate(pt):
  c=x+int(w[i]);found=[]
  if i<n:
   for j in range(len(a)+1):
    if j==0 or j==len(a) or a[j]<a[j-1]:
     if (a[j] if j<len(a) else 0)-j==c:found.append(j)
   assert len(found)==1
   j=found[0]
   if j==len(a):a.append(1)
   else:a[j]+=1
  else:
   for j in range(len(a)):
    if (j==len(a)-1 or a[j]>a[j+1]) and a[j]-1-j==c:found.append(j)
   assert len(found)==1
   j=found[0];a[j]-=1
   if a[-1]==0:a.pop()
 return tuple(a)

def selected_words(root,n,allowed):
 with (root/f'sectors{n+2}.dat').open() as f:
  k=int(next(f));words=set()
  for _ in range(k):
   l,c,w=next(f).split();hit=False
   for j in range(int(c)):
    pt=tuple(map(int,next(f).split()))
    if not hit and shape(pt,w,n) in allowed:hit=True
   if hit:words.add(w)
 return words

cmd=argv[1]
if cmd=='select':
 n=int(argv[2]);root=Path(argv[3]).resolve();out=Path(argv[4]).resolve();out.mkdir(exist_ok=True,parents=True)
 words=None if argv[5]=='all' else {line.split()[1] for line in open(argv[5]) if line.startswith('BAD ')}
 if len(argv)>6:
  z=tuple(map(int,argv[6][:-2]));sgn=int(argv[7]);assert sum(z)==n-2
  allowed=support(z,sgn);hit=selected_words(root,n,allowed);words=hit if words is None else words&hit
 plans={j:read(root/f'plan{j}.dat') for j in range(2,n+3)}
 np,no,s,rows=plans[n+2];valid={i for i,(w,c) in enumerate(s) if words is None or w in words};assert valid
 ids={n+2:[i for i,e in enumerate(rows) if e[3] in valid]}
 for j in range(n+2,2,-1):ids[j-1]=sorted({plans[j][3][i][0] for i in ids[j]})
 remap={0:0}
 for j in range(2,n+3):
  np,no,s,rows=plans[j];entries=[((remap[rows[i][0]],*rows[i][1:]),i) for i in ids[j]];entries.sort(key=lambda t:(t[0][0]//16,t[0][1],t[0][2],t[0][0]%16))
  write(out/f'plan{j}.dat',len(remap),s,[r for r,i in entries]);remap={i:q for q,(r,i) in enumerate(entries)}
  link=out/f'sectors{j}.dat'
  if not link.exists():link.symlink_to(root/link.name)
  print(j,'target',len(entries),'/',no)
  if j==n+2:(out/'map.txt').write_text(str(no)+'\n'+'\n'.join(str(i) for _,i in entries)+'\n')
elif cmd=='restore':
 root=Path(argv[2]);out=Path(argv[3]);seed=int(argv[4]);P=int(argv[5]);lines=list(map(int,(out/'map.txt').read_text().split()));total,rows=lines[0],lines[1:];size=P//16*8
 with (root/f'proj{seed}.bin').open('wb') as outp, (out/f'proj{seed}.bin').open('rb') as f:
  outp.truncate(total*size)
  for i in rows:
   a=f.read(size);assert len(a)==size;outp.seek(i*size);outp.write(a)
  assert not f.read(1)
else:raise ValueError(cmd)
