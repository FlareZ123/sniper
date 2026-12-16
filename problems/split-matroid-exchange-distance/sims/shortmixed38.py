#!/usr/bin/env python3
# Classify cycle patterns with no cross or length-2 chord; literal pivot templates.
from itertools import combinations
import sys
N=int(sys.argv[1]);bit=lambda i:1<<i
mk=lambda q:sum(bit(i) for i in set(q))
def patterns(slots,pairs=()):
 if not slots:
  yield pairs;return
 i=slots[0];rest=slots[1:]
 yield from patterns(rest,pairs)
 for j in rest:
  if (j-i)%N not in (1,N-1):yield from patterns(tuple(k for k in rest if k!=j),pairs+((i,j),))
def canon(p):
 return min(tuple(sorted(tuple(sorted(((a*t+r)%N,(b*t+r)%N))) for a,b in p)) for t in (1,-1) for r in range(N))
def add(ls,bs,r):
 ls=list(ls)
 while True:
  hit=next((i for i,l in enumerate(ls) if (l&r).bit_count()>=2),None)
  if hit is None:break
  r|=ls.pop(hit)
 if any(b&r==b for b in bs):return None
 return tuple(sorted(ls+[r]))
def setup(p):
 paired={a:b for i,j in p for a,b in ((i,j),(j,i))};rows=tuple(sorted([tuple(sorted((i,j))) for i,j in p]+[(i,) for i in range(N) if i not in paired]));owners={s:i for i,row in enumerate(rows) for s in row}
 anchors=[];k=N
 for r in rows:
  anchors.append(tuple(range(k,k+3-len(r))));k+=3-len(r)
 X=tuple(mk(r+anchors[i]) for i,r in enumerate(rows));Y=tuple(mk(tuple((j-1)%N for j in r)+anchors[i]) for i,r in enumerate(rows));bases=set(X+Y)
 for i,r in enumerate(rows):
  if len(r)==2:
   for j in r:bases.add(X[i]^bit(j)^bit((j-1)%N))
 ls=()
 for i in range(N):
  r=owners[i];L=list(anchors[r])+[(i+1)%N,(i-2)%N]
  if i in paired:L.extend([paired[i],(paired[i]-1)%N])
  ls=add(ls,bases,mk(L))
  if ls is None:return None
 return rows,owners,anchors,X,Y,frozenset(bases),ls

def templates(data):
 rows,owners,anchors,X,Y,bases,ls=data
 P=[]
 for i in range(N):
  r=owners[i];double=len(rows[r])==2
  js=tuple(j for j in rows[r] if j!=i) if double else tuple(j for j in range(N) if owners[j]!=r)
  for j in js:
   for d in ([-1] if double else anchors[r]):
    for head in combinations(range(N-2),(j-i-1)%N):
     z=list(X);tests=[];ok=True
     def sw(p,a,q,b):
      nonlocal ok
      if p==q or not z[p]&bit(a) or not z[q]&bit(b):ok=False;return
      z[p]^=bit(a)|bit(b);z[q]^=bit(a)|bit(b)
      for u in (z[p],z[q]):
       if any(u&l==u for l in ls):ok=False;return
       if u not in tests:tests.append(u)
     if d>=0:sw(r,d,owners[j],j)
     u,v=i,j;h,t=(i+1)%N,(j+1)%N
     for k in range(N-2):
      if not ok:break
      if k in head:sw(r,u,owners[h],h);u=h;h=(h+1)%N
      else:sw(r,v,owners[t],t);v=t;t=(t+1)%N
     if ok and d>=0:sw(r,u,owners[j],d)
     if ok:
      assert tuple(z)==Y
      P.append(tuple(tests))
 return P

def prove(ls,bs,P,choices,cert,stats,depth=0):
 stats[0]+=1;stats[1]=max(stats[1],depth)
 if stats[0]>1000000:return False
 cands=[(len(set(P[i])-bs),i) for i in choices if all(all(r&l!=r for l in ls) for r in P[i])]
 if not cands:return False
 _,i=min(cands);cert.append(('P',i));branches=0
 for r in P[i]:
  if r in bs:continue
  nl=add(ls,bs,r)
  if nl is not None:
   branches+=1;cert.append(('B',r))
   if not prove(nl,bs,P,[j for _,j in cands],cert,stats,depth+1):return False
  bs=bs|{r}
 if not branches:stats[2]+=1
 cert.append(('E',));return True

if __name__=='__main__':
 ps=sorted(set(canon(p) for p in patterns(tuple(range(N))) if p));cnt=0;bad=0;tot=0;roots=[]
 for p in ps:
  data=setup(p)
  if data is None:continue
  cnt+=1;P=templates(data);ls,bs=data[-1],data[-2];cert=[];stats=[0,0,0];ok=prove(ls,bs,P,range(len(P)),cert,stats);tot+=stats[0]
  print('root',p,'templates',len(P),'nodes',stats[0],'depth',stats[1],'ok',ok,flush=True)
  if not ok:bad+=1
  else:roots.append((p,cert))
 print('patterns',len(ps),'consistent',cnt,'failed',bad,'nodes',tot,flush=True)
 if not bad:
  with open('shortmixed%d.cert'%N,'w') as f:
   for p,cert in roots:
    f.write('R '+' '.join(str(x) for pair in p for x in pair)+'\n')
    for rec in cert:f.write(' '.join(map(str,rec))+'\n')
