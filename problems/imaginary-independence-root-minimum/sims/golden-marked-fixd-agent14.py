#!/usr/bin/env python3
import runpy
from pathlib import Path
# Load the shared exact integer model without executing its CLI.
globals().update({k:v for k,v in runpy.run_path(str(Path(__file__).with_name("golden-marked-oneedge-agent14.py"))).items() if not k.startswith("__")})
from itertools import permutations,combinations_with_replacement
from collections import Counter

def canon_patterns(t,k):
 n=1<<k;perms=list(permutations(range(k)))
 maps=[tuple(sum(1<<p[j] for j in range(k) if s>>j&1) for s in range(n)) for p in perms]
 B=[list(combinations_with_replacement(range(n),l)) for l in t]
 for blocks in product(*B):
  allbits=0
  for L in blocks:
   for s in L:allbits|=s
  if allbits!=n-1:continue
  if any(tuple(tuple(sorted(m[s] for s in L)) for L in blocks)<blocks for m in maps[1:]):continue
  yield blocks

def fixed_model(T,t,h,blocks,level=0):
 A,B,Cc,D=T;N=sum(T);k=D-h;assert len(blocks)==4 and tuple(map(len,blocks))==t
 btype=[];sz=[]
 for b,L in enumerate(blocks):
  for mask,n in sorted(Counter(L).items()):btype.append((b,mask));sz.append(n)
 sz=tuple(sz);U=parts(sz);z=(0,)*len(sz);V={};M=Model();p={};bcd={}
 for u in U:
  b=int(all(u[i]==sz[i] for i,(r,m) in enumerate(btype) if r in (1,3)));c=int(all(u[i]==sz[i] for i,(r,m) in enumerate(btype) if r in (2,3)))
  rem=0
  for i,(r,m) in enumerate(btype):
   if u[i]!=sz[i]:rem|=m
  d=D-rem.bit_count();bcd[u]=(b,c,d);j=sum(u)
  S=[a for a in range(A+1) if (u!=z or a==0) and (u!=sz or a==A) and (u==sz or a+b+c+d<=N-7+j) and a+max(b,c)<=N-8+j]
  if not S:return None,('no state',u)
  V[u]=S;p[u]=M.group(u,S)
 for l in range(4):
  row={}
  for u in U:
   b,c,d=bcd[u];j=sum(u);m=mult(sz,u)
   for a in V[u]:row[p[u][a]]=m*(P[6-j][a+b+c+d][l]+P[7-j][a+b][l]+P[7-j][a+c][l])
  M.eq(row,tag=('root',l))
 row={}
 for u in U:
  if sum(u)==5:
   b,c,d=bcd[u]
   for a in V[u]:row[p[u][a]]=-mult(sz,u)*(a+b+c+d)
 M.row(row,86-6*N-B-Cc-2*D,tag=('cross',))
 if level==0:return M,V
 for i in range(1,(A+1 if level>=2 else 2)):
  val=[C(a,i) for a in range(A+1)]
  for u in U:
   if u==z:continue
   row={}
   for v in U:
    if not sub(v,u):continue
    w=-(-1)**(sum(u)-sum(v))*mult(u,v)
    for a in V[v]:
     q=val[a]*w
     if q:row[p[v][a]]=q
   M.row(row,tag=('moment',i,u))
 for u in U:
  for ax in range(len(sz)):
   if u[ax]==sz[ax]:continue
   v=u[:ax]+(u[ax]+1,)+u[ax+1:]
   for i in range(1,A+1):
    row={p[u][a]:1 for a in V[u] if a>=i};row.update({p[v][a]:-1 for a in V[v] if a>=i});M.row(row,tag=('monotone',u,v,i))
    if level>=2:
     l=sz[ax]-u[ax];row={p[u][a]:max(0,(l-1)*(A-a)-l*i) for a in V[u]};row.update({p[v][a]:-l*max(0,A-a-i) for a in V[v]});M.row(row,tag=('hinge',u,v,i))
 if level<3:return M,V
 for ui,u in enumerate(U):
  if u in (z,sz):continue
  for v in U[ui:]:
   if v in (z,sz):continue
   uv=add(u,v)
   if sub(sz,uv):
    w=diff(uv,sz)
    for i in range(1,max(V[u])+1):
     for j in range(max(1,A+1-i),max(V[v])+1):
      row=defaultdict(int)
      for a in V[u]:
       if a>=i:row[p[u][a]]+=1
      for a in V[v]:
       if a>=j:row[p[v][a]]+=1
      for a in V[w]:
       if a>=i+j-A:row[p[w][a]]-=1
      M.row(row,1,tag=('overlap',u,v,i,j))
   if sub(uv,sz):
    w=uv
    for i in range(1,max(V[u])+1):
     for j in range(1,max(V[v])+1):
      row=defaultdict(int)
      for a in V[u]:
       if a>=i:row[p[u][a]]+=1
      for a in V[v]:
       if a>=j:row[p[v][a]]+=1
      for a in V[w]:
       if a>=i+j:row[p[w][a]]-=1
      M.row(row,1,tag=('disjoint',u,v,i,j))
 return M,V

def one(T,t,h,blocks,levels=(0,1,2),seconds=3):
 for level in levels:
  M,V=fixed_model(T,t,h,blocks,level)
  if M is None:return {'blocks':blocks,'level':level,'empty':V[1]},('empty',V)
  y,r=solve(M,seconds)
  if y is not None:return {'blocks':blocks,'level':level,'y':y,'gap':r[1]},r
 return None,r

def main():
 import argparse,time
 from pathlib import Path
 from concurrent.futures import ProcessPoolExecutor,as_completed
 p=argparse.ArgumentParser();p.add_argument('T',nargs=4,type=int);p.add_argument('t',nargs=4,type=int);p.add_argument('h',type=int);p.add_argument('--levels',type=int,nargs='+',default=[0,1,2]);p.add_argument('--seconds',type=int,default=3);p.add_argument('--jobs',type=int,default=2);p.add_argument('--out',required=True);p.add_argument('--limit',type=int,default=1000000);p.add_argument('--offset',type=int,default=0);p.add_argument('--verify',action='store_true');p.add_argument('--count',action='store_true');a=p.parse_args();T=tuple(a.T);t=tuple(a.t);file=Path(a.out);patterns=list(canon_patterns(t,T[3]-a.h));print('PATTERNS',len(patterns),flush=True)
 if a.count:return
 data=json.loads(file.read_text()) if file.exists() else {'T':T,'t':t,'h':a.h,'cases':[]};assert tuple(data['T'])==T and tuple(data['t'])==t and data['h']==a.h
 def key(b):return tuple(tuple(L) for L in b)
 seen={key(c['blocks']) for c in data['cases']};assert len(seen)==len(data['cases']) and seen<=set(patterns)
 if a.verify:
  for c in data['cases']:
   M,V=fixed_model(T,t,a.h,key(c['blocks']),c['level'])
   if 'empty' in c:assert M is None and tuple(c['empty'])==V[1]
   else:assert M is not None and M.exact(c['y'])==c['gap']>0
  print('PASS',len(seen),'of',len(patterns));return
 todo=[b for b in patterns[a.offset:a.offset+a.limit] if b not in seen];start=time.monotonic();done=0
 with ProcessPoolExecutor(max_workers=a.jobs) as pool:
  fs={pool.submit(one,T,t,a.h,b,tuple(a.levels),a.seconds):b for b in todo}
  for f in as_completed(fs):
   b=fs[f];done+=1
   try:c,r=f.result()
   except Exception as e:c=None;r=('error',str(e))
   if c is not None:data['cases'].append(c);file.write_text(json.dumps(data,separators=(',',':')))
   print(done,b,r[:3],len(data['cases']),round(time.monotonic()-start,1),flush=True)
 print('COMPLETE',len(data['cases']),'of',len(patterns))
if __name__=='__main__':main()
