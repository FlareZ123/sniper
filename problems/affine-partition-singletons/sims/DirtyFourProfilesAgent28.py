#!/usr/bin/env python3
"""Exact dirty-four profiles. Run stages 'covers', then 'profiles' after generating C++ tables."""
from DirectionGap1315Agent28 import orbits
from collections import defaultdict,Counter
from itertools import product
from math import prod
import json,sys

def covers(A,B):
 r,s=len(A),len(B);pos={x:i for i,x in enumerate(B)}
 rows=[]
 for a in range(1,17):
  for b in range(17):
   v=[(a*x+b)%17 for x in A]
   if all(y in pos for y in v):rows.append((sum(1<<(i*s+pos[y]) for i,y in enumerate(v)),(a,b)))
 inc=[[i for i,(m,ab) in enumerate(rows) if m>>j&1] for j in range(r*s)]
 def dfs(rem,chosen):
  if not rem:
   yield tuple(sorted(rows[i][1] for i in chosen));return
  best=None;t=rem
  while t:
   l=t&-t;t-=l
   c=[i for i in inc[l.bit_length()-1] if rows[i][0]&rem==rows[i][0]]
   if not c:return
   if best is None or len(c)<len(best):best=c
   if len(c)==1:break
  for i in best:yield from dfs(rem^rows[i][0],chosen+[i])
 yield from dfs((1<<(r*s))-1,[])
def pack(c):
 z=p=0
 for a in c:z|=((1<<a)-1)<<p;p+=a+1
 return z
def unpack(z):
 c=[]
 for i in range(17):
  a=0
  while z&1:a+=1;z>>=1
  c.append(a);z>>=1
 return c
def canon(c):return min(pack(c[i:]+c[:i]) for i in range(17))
def marg(B,F,t):
 c=[int(y not in B) for y in range(17)]
 for a,b in F:c[(a*t+b)%17]+=1
 return c
ranges=[(1,6),(6,11),(11,17)]
def cover_stage():
 H=[]
 for j in range(3):
  raw=set().union(*(set(map(int,open(f'threehist-{lo}-{hi}-{j}.txt'))) for lo,hi in ranges))
  H.append({canon(unpack(z)) for z in raw})
 assert list(map(len,H))==[11437,12761,12677]
 targets=[set() for _ in range(3)]
 for r,nexpected,sexpected in [(12,97,[76,93,97]),(13,235,[195,235,234]),(14,781,[661,758,770]),(15,3066,[2544,2982,3052])]:
  n=0;surv=[0]*3;out=[]
  for A,B in product(orbits(4),orbits(r)):
   for F in covers(A,B):
    n+=1;cs=[canon(marg(B,F,t)) for t in range(17) if t not in A]
    good=[j for j in range(3) if all(z in H[j] for z in cs)]
    for j in good:surv[j]+=1;targets[j].update(cs)
    if good:out.append((A,B,F,good))
  print('COVERS',r,n,surv,flush=True)
  assert n==nexpected and surv==sexpected
  json.dump(out,open(f'fourcovers-{r}.json','w'))
 assert list(map(len,targets))==[3394,3750,3767]
 for j,h in enumerate(targets):open(f'fourtargets-{j}.txt','w').write('\n'.join(map(str,h))+'\n')
def dec(a,n):return tuple(a//17**i%17 for i in range(n-1,-1,-1))
def enc(a):
 z=0
 for x in a:z=z*17+x
 return z
def sc(a,s,n):return enc(x*s%17 for x in dec(a,n))
def lag(ts,t):return [prod((t-w)*pow((v-w)%17,-1,17)%17 for w in ts if w!=v)%17 for v in ts]
def interp(vs,P,n):return enc(sum(x*y for x,y in zip(v,P))%17 for v in zip(*(dec(a,n) for a in vs)))
def extend(a,n,N):
 v=dec(a,n);u=[x*pow(i*(i+1)%17,-1,17)%17 for i,x in enumerate(v,1)]
 return [sum(x*y for x,y in zip(u,lag(list(range(1,n+1)),i)))*i*(i+1)%17 for i in range(1,N+1)]
def low_stage(j):
 H=defaultdict(lambda:defaultdict(lambda:defaultdict(set)))
 for lo,hi in ranges:
  for row in open(f'fourmom-{lo}-{hi}-{j}.txt'):
   h,k,a,b,c,d=map(int,row.split());H[h][a][k].add((b,c,d))
 for r in (12,13,14,15):
  stats=Counter();survs=[]
  for A,B,F,good in json.load(open(f'fourcovers-{r}.json')):
   if j not in good:continue
   stats['covers']+=1
   ts=[t for t in range(17) if t not in A]
   R={t:prod(t-i for i in A)%17 for t in ts};ir={t:pow(R[t],-1,17) for t in ts}
   M={t:marg(B,F,t) for t in ts};K={t:{s:pack(M[t][s:]+M[t][:s]) for s in range(17)} for t in ts}
   T={t:H[min(K[t].values())] for t in ts}
   cs=set.intersection(*({sc(c,ir[t],2) for c in T[t]} for t in ts))
   stats['quartic_profiles']+=len(cs)
   if not cs:continue
   stats['quartic_covers']+=1
   if 0 in cs:stats['zero_quartic']+=1;survs.append((A,B,F));cs.remove(0)
   for C in cs:
    V={t:T[t][sc(C,R[t],2)] for t in ts}
    a=dec(C,2);third=extend(C,2,3)[2]
    nz=[i for i,x in enumerate((*a,third)) if x][:2];free=next(i for i in range(3) if i not in nz)
    opts={t:{(s,dec(b,3)[free]*ir[t]%17) for s,k in K[t].items() for b,c,d in V[t].get(k,())} for t in ts}
    if not all(opts.values()):continue
    u,v=sorted(ts,key=lambda t:len(opts[t]))[:2];L={t:lag([u,v],t) for t in ts}
    for p,q in product(opts[u],opts[v]):
     stats['fifth_anchors']+=1
     profile={t:tuple((p[i]*L[t][0]+q[i]*L[t][1])%17 for i in range(2)) for t in ts}
     if not all(profile[t] in opts[t] for t in ts):continue
     stats['fifth_profiles']+=1
     S={t:{sc(c,ir[t],4) for b,c,d in V[t][K[t][profile[t][0]]] if dec(b,3)[free]*ir[t]%17==profile[t][1]} for t in ts}
     u6=sorted(ts,key=lambda t:len(S[t]))[:3];L6={t:lag(u6,t) for t in ts}
     for vs in product(*(S[t] for t in u6)):
      stats['sixth_anchors']+=1
      if all(interp(vs,L6[t],4) in S[t] for t in ts):stats['sixth_profiles']+=1
  print('QUARTIC',j,r,dict(stats),flush=True)
  assert stats['sixth_profiles']==0
  json.dump(survs,open(f'fourprofiles-{j}-{r}.json','w'))
def high_stage(j):
 slope=[8,11,4][j];H=defaultdict(set)
 for lo,hi in ranges:
  for row in open(f'fourmom-{lo}-{hi}-{j}.txt'):
   h,k,a,b,c,d=map(int,row.split())
   if a==0:H[h].add((k,b,c,d))
 for r in (12,13,14,15):
  stats=Counter()
  for A,B,F in json.load(open(f'fourprofiles-{j}-{r}.json')):
   stats['covers']+=1
   ts=[t for t in range(17) if t not in A]
   R={t:prod(t-i for i in A)%17 for t in ts};ir={t:pow(R[t],-1,17) for t in ts}
   M={t:marg(B,F,t) for t in ts};K={t:defaultdict(set) for t in ts}
   for t in ts:
    for s in range(17):K[t][pack(M[t][s:]+M[t][:s])].add(s)
   V={t:defaultdict(lambda:defaultdict(set)) for t in ts}
   for t in ts:
    for k,b,c,d in H[min(K[t])]:
     if k not in K[t]:continue
     if not b and not c:V[t][0][0].add(0);continue
     e5=extend(b,3,5) if b else [0]*5;e6=extend(c,4,5);e7=dec(d,5)
     lead=sc(b,ir[t],3)
     for s,x in product(K[t][k],range(17)):
      y=(s+slope*x)%17;l=[(y-i*x)%17 for i in range(1,6)]
      v6=enc((e6[i]+6*e5[i]*l[i])*ir[t]%17 for i in range(4))
      v7=enc((e7[i]+7*e6[i]*l[i]+21*e5[i]*l[i]**2)*ir[t]%17 for i in range(5))
      V[t][lead][v6].add(v7)
   if not all(V[t] for t in ts):continue
   u5=sorted(ts,key=lambda t:len(V[t]))[:2];L5={t:lag(u5,t) for t in ts}
   for v5 in product(*(V[t] for t in u5)):
    stats['fifth_anchors']+=1;p5={t:interp(v5,L5[t],3) for t in ts}
    if not all(p5[t] in V[t] for t in ts):continue
    stats['fifth_profiles']+=1
    if not any(v5):stats['zero_fifth']+=1
    S={t:V[t][p5[t]] for t in ts};u6=sorted(ts,key=lambda t:len(S[t]))[:3];L6={t:lag(u6,t) for t in ts}
    for v6 in product(*(S[t] for t in u6)):
     stats['sixth_anchors']+=1;p6={t:interp(v6,L6[t],4) for t in ts}
     if not all(p6[t] in S[t] for t in ts):continue
     stats['sixth_profiles']+=1
     if not any(v5) and not any(v6):stats['zero_sixth']+=1;continue
     W={t:S[t][p6[t]] for t in ts};u7=sorted(ts,key=lambda t:len(W[t]))[:4];L7={t:lag(u7,t) for t in ts}
     for v7 in product(*(W[t] for t in u7)):
      stats['seventh_anchors']+=1
      if all(interp(v7,L7[t],5) in W[t] for t in ts):stats['seventh_profiles']+=1
  print('HIGH',j,r,dict(stats),flush=True)
  assert stats['seventh_profiles']==0
  assert stats['sixth_profiles']==stats['zero_sixth']==(90 if r==15 else 0)
if __name__=='__main__':
 if sys.argv[1]=='covers':cover_stage()
 elif sys.argv[1]=='profiles':
  for j in range(3):low_stage(j);high_stage(j)
 else:raise ValueError(sys.argv[1])
