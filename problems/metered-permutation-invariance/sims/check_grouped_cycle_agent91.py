#!/usr/bin/env python3
"""Literal oracle: enumerate all queues, never use the grouped row identity."""
import collections,itertools,os,re,subprocess,sys
from fractions import Fraction
CAP=65520

def compositions(n):
 if n==0:yield ()
 else:
  for i in range(1,n+1):
   for tail in compositions(n-i):yield (i,)+tail

def check(n,t,caps,sign,H):
 groups=tuple(g for g,c in enumerate(caps) for _ in range(c))
 queues=[q for p in range(t+1) for q in itertools.permutations(range(n),p)]
 proj={q:tuple(groups[x] for x in q) for q in queues}
 keys=set(proj.values()); trans={}
 for q in queues:
  occ=set(q);c=collections.Counter()
  for p in range(n):
   x=next((x for x in range(p,-1,-1) if x not in occ),None)
   if x is not None:c[proj[(q+(x,))[-t:]]]+=1
  trans[q]=c
 f=dict.fromkeys(keys,sign*CAP);out=[(0,CAP,CAP,CAP,1,Fraction(0),0)]
 for h in range(1,H+1):
  d=max(1,(n*max(map(abs,f.values()))+CAP-1)//CAP);new={}
  for q in queues:
   v=sum(c*f[z] for z,c in trans[q].items())//d;k=proj[q];new[k]=min(new.get(k,10**20),v)
  ratio=(min if sign>0 else max)(Fraction(new[k],f[k]) for k in keys)
  assert all(sign*v>0 for v in new.values())
  f=new;out.append((h,min(map(abs,f.values())),max(map(abs,f.values())),abs(f[()]),d,ratio,0))
 cmd=[sys.argv[1],str(t),str(H),str(sign),str(n),"1",str(H+1),*map(str,caps)]
 p=subprocess.run(cmd,check=True,capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'2'})
 rows=[]
 for line in p.stdout.splitlines():
  z=list(map(int,re.findall(r'=(\d+)',line)));rows.append((*z[:5],Fraction(*z[5:7]),z[7]))
 assert out==rows,(cmd,out,rows)
 assert f'state={sum(len(k)==t for k in keys)} ' in p.stderr
 return len(keys)*H,len(queues)*H

if __name__=='__main__':
 cases=proj=lit=0
 for n in range(2,8):
  for c in compositions(n):
   if n==7 and len(c) not in (2,4,7):continue
   for t in range(1,n):
    for sign in (-1,1):
     x,y=check(n,t,c,sign,6);cases+=1;proj+=x;lit+=y
 print(f'PASS: {cases} cases, {proj} projected and {lit} literal state-iterations')
