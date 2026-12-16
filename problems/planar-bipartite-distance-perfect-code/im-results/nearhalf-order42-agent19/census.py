#!/usr/bin/env python3
import itertools as I, collections as C, functools as F, sys, time
from dataclasses import dataclass
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'nearhalf-six-agent19'))
import nearhalf_six as S
P=S.P; ID=0
SW=tuple(tuple(P.index(S.comp(p,s)) for p in P) for s in (S.S,S.U,S.V))
PERM=tuple(tuple(P.index(tuple(s[x] for x in p)) for p in P) for s in P)
# edge classes 0 short a, 1 long a, 2 c. Directed cycle represented by pairs (permutation, outgoing edge)
def canon(w):
 n=len(w);z=tuple((w[-i % n][0],w[(-i-1)%n][1]) for i in range(n))
 return min(v[i:]+v[:i] for v in (w,z) for i in range(n))
@dataclass(frozen=True)
class Cycle:
 side:int
 w:tuple
 p:int
 q:int
 l:int
 roots:tuple
 aligned:tuple
 split:tuple
 stubs:tuple
 nr:tuple

def cycle_data(side,w):
 n=len(w);p=q=l=0;roots=[0]*6;aligned=[0]*12;split=[0]*12;stubs=[];nr=[0,0]
 for i,(pi,e) in enumerate(w):
  nr[side]+=1
  pp=P[pi];roots[3*side+pp[0]]+=1
  if e==2 or w[i-1][1]==2:split[6*side+pi]+=1;q+=1
  else:aligned[6*side+pi]+=1;p+=1
  if e==0:stubs.append(('C',pp[2],1-side));nr[1-side]+=1
  elif e==1:
   l+=1;stubs.extend([('A',pp[2],1-side),('E',pp[1],side),('A',pp[0],1-side)]);nr[1-side]+=2;nr[side]+=1;roots[3*side+pp[1]]+=1
  else:
   stubs.append(('B',pp[2],1-side));nr[1-side]+=1;roots[3*(1-side)+pp[2]]+=1
 return Cycle(side,w,p,q,l,tuple(roots),tuple(aligned),tuple(split),tuple(stubs),tuple(nr))

@F.lru_cache(None)
def cycle_types(p,q,l,a):
 out=[];seen=set()
 for n in range(2,min(p+q,3*a)+1,2):
  for c in range(max(0,(n-p+1)//2),min(n//2,q//2)+1):
   if n-2*c>p:continue
   for cpos in I.combinations(range(n),c):
    cs=set(cpos)
    if any((i+1)%n in cs for i in cs):continue
    for u in range(min(l,n-c,3*a-n)+1):
     for upos in I.combinations([i for i in range(n) if i not in cs],u):
      us=set(upos);es=tuple(2 if i in cs else 1 if i in us else 0 for i in range(n))
      if es!=min(v[i:]+v[:i] for v in (es,es[::-1]) for i in range(n)):continue
      pi=ID
      for e in es:pi=SW[e==1][pi]
      if pi!=ID:continue
      for seed in range(6):
       pi=seed;w=[]
       for e in es:w.append((pi,e));pi=SW[e==1][pi]
       assert pi==seed
       w=canon(tuple(w))
       for side in (0,1):
        if (side,w) in seen:continue
        seen.add((side,w));cy=cycle_data(side,w)
        if max(cy.roots)<=a:out.append(cy)
 return tuple(sorted(out,key=lambda cy:(-(cy.p+cy.q),cy.side,cy.w)))

# b path data from local automaton, shortest path for fixed physical sides
BP={}
for i,j in I.combinations(range(12),2):
 s,p=divmod(i,6);t,q=divmod(j,6)
 opts=S.paths(S.port(P[p],1),S.port(P[q],1),8)
 opts=[w for w in opts if (len(w)+1)%2==s^t]
 if not opts:continue
 w=min(opts,key=len);st=tuple((x,c,s^((k+1)%2)) for k,(x,c) in enumerate(w));
 BP[i,j]=(len(w)-2,st,(sum(k[2]==0 for k in st),sum(k[2]==1 for k in st)))
@F.lru_cache(None)
def bmatch_counts(left,budget):
 if not any(left):return ((),)
 i=next(i for i,x in enumerate(left) if x);out=[]
 for j in range(i+1,12):
  if not left[j] or (i,j) not in BP:continue
  f,st,nr=BP[i,j]
  if f>budget:continue
  new=list(left);new[i]-=1;new[j]-=1
  for e in bmatch_counts(tuple(new),budget-f):out.append(((i,j),)+e)
 return tuple(out)


def arithmetic(N):
 a=N//14;R=6*a;rows=[]
 for p in range(0,R+1,2):
  for q in range(0,R-p+1,2):
   t=p+q
   if t<8:continue
   for l in range(p+q//2+1):
    if t+l+q//2>R or (l-p)%3:continue
    for f in range(0,N+1,3):
     y1=(f+p-l)//3;y2=f//3+l-q//2
     if min(y1,y2)<0:continue
     n=t+p+2*q+2*l+f+y1+y2
     if n>N:continue
     m=N-n;M=abs(2*l-q)+abs(q//2-f)+abs(p+q//2-l-3*y1)+abs(l-3*y2)
     if M>3*m:continue
     rows.append((p,q,l,f,y1,y2,n,m,M))
 return rows

def plus(x,y):return tuple(a+b for a,b in zip(x,y))

def all_cycle_multisets(p,q,l,a):
 ts=cycle_types(p,q,l,a)
 def rec(p,q,l,roots,aligned,split,nr,inds,lo):
  if p==q==0:
   if l or any(aligned[i]!=aligned[6+SW[1][i]] for i in range(6)):return
   key=tuple(sorted((ts[i].side,ts[i].w) for i in inds));
   for s in range(6):
    for t in (0,1):
     if not s and not t:continue
     kk=tuple(sorted((cy.side^t,canon(tuple((PERM[s][pi],e) for pi,e in cy.w))) for cy in (ts[i] for i in inds)))
     if kk<key:return
   yield tuple(ts[i] for i in inds),roots,aligned,split,nr
   return
  for i in range(lo,len(ts)):
   c=ts[i]
   if c.p>p or c.q>q or c.l>l:continue
   r=plus(roots,c.roots)
   if max(r)>a:continue
   al=plus(aligned,c.aligned)
   if sum(abs(al[j]-al[6+SW[1][j]]) for j in range(6))>p-c.p:continue
   nn=plus(nr,c.nr)
   if max(nn)>7*a:continue
   yield from rec(p-c.p,q-c.q,l-c.l,r,al,plus(split,c.split),nn,inds+(i,),i)
 yield from rec(p,q,l,(0,)*6,(0,)*12,(0,)*12,(0,0),(),0)

# R-only cycles have 6 vertices, giving 1 F of each color/side.
MATE={'A':'D','D':'A','B':'F','F':'B','C':'U','U':'C','E':'V','V':'E'}
def feasible_stubs(N,cycs,bmatches,fs,rows,nr,roots):
 a=N//14;p,q,l,f,y1,y2,n,m,M=rows
 st=C.Counter(x for cy in cycs for x in cy.stubs)
 for e in bmatches:st.update(BP[e][1])
 # extension of b path by 6 OR R-only cycle gives same aggregate stubs and nr.
 for c,s in I.product(range(3),(0,1)):st['F',c,s]+=fs//6
 nr=plus(nr,(fs//2,fs//2))
 for ua in range(y1+1):
  for va in range(y2+1):
   m0=7*a-nr[0]-ua-va;m1=7*a-nr[1]-(y1-ua)-(y2-va)
   if min(m0,m1)<0:continue
   if any(sum(a-roots[3*s+i] for i in range(3))>3*mi for s,mi in enumerate((m0,m1))):continue
   z=st.copy()
   for c in range(3):
    z['U',c,0]=ua;z['U',c,1]=y1-ua;z['V',c,0]=va;z['V',c,1]=y2-va
   need=[0,0]
   for (t,c,s),v in z.items():need[1-s]+=max(0,v-z[MATE[t],c,1-s])
   if need[0]>3*m0 or need[1]>3*m1:continue
   yield ua,va,m0,m1,tuple(need)

def main(N=42):
 rows=arithmetic(N);a=N//14;groups=C.defaultdict(list)
 for row in rows:groups[row[:3]].append(row)
 stats=C.Counter();sur=[]
 for (p,q,l),rr in groups.items():
  start=time.time();counts=C.Counter();maxF=max(r[3] for r in rr)
  for cycs,roots,aligned,split,nr in all_cycle_multisets(p,q,l,a):
   counts['cycle_multisets']+=1
   for bm in bmatch_counts(split,maxF):
    counts['b_count_match']+=1
    f0=sum(BP[e][0] for e in bm);nr1=nr
    for e in bm:nr1=plus(nr1,BP[e][2])
    for row in rr:
     extra=row[3]-f0
     if extra<0 or extra%6:continue
     vals=list(feasible_stubs(N,cycs,bm,extra,row,nr1,roots))
     if vals:
      counts['valid']+=1;sur.append((cycs,bm,extra,row,vals))
  print((p,q,l),len(cycle_types(p,q,l,a)),counts,'time',round(time.time()-start,3),flush=True);stats+=counts
 print('TOTAL',stats,len(sur),flush=True)
 import pickle
 with open(f'sur_{N}.pkl','wb') as f:pickle.dump(sur,f)
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 42)
