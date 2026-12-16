#!/usr/bin/env python3
import pickle, collections as C, functools as F
import order42_check as O
G=O.G

@F.lru_cache(None)
def face_possible(w):
 # no R-only cycles anywhere, so every marked block has r=0.
 if not w:return True
 K0,u,v,r=G.demand(w)
 if min(u,v)<0:return False
 @F.lru_cache(None)
 def part(w):
  if not w:return 0,True
  pos=[i for i in range(1,len(w)) if w[i][1]==w[0][1]]
  best=-1000000;iso=False
  for mask in range(1<<len(pos)):
   inds=[0]+[p for i,p in enumerate(pos) if mask>>i&1]
   ww=tuple(w[i] for i in inds)
   a,b,c,d,e,f=[sum(t==x for t,i,s in ww) for x in 'ABCDEF'];u=f+c-b;v=f+a+e-d-b
   if min(u,v)<0 or (a+b+d+f)%2 or not G.parity(ww,0,u,v,True):continue
   if u==v==0:
    if not G.emptyword(G.changed_word(ww)) or not all(G.emptyword([z for t,c,s in ww if (z:=G.L[t,s,i]) is not None]) for i in range(len(G.H))):continue
    s,j=0,True
   else:s,j=1,False
   for a,b in zip(inds,inds[1:]+[len(w)]):
    t,k=part(w[a+1:b]);s+=t;j &= k
   best=max(best,s);iso |= j
  return best,iso
 sc,iso=part(w)
 if u==v==0:return iso
 return 3*sc>=K0+6

@F.lru_cache(None)
def block(w,mode=0):
 c=C.Counter(t for t,i,s in w)
 if c['F']!=c['B']+c['D']:return False
 u=c['D']+c['C']
 if mode and not G.parity(w,0,u,0,True):return False
 return True
@F.lru_cache(None)
def disk(w,mode=0):
 if not w:return True
 pos=[i for i in range(1,len(w)) if w[i][1]==w[0][1]]
 for mask in range(1<<len(pos)):
  inds=[0]+[p for i,p in enumerate(pos) if mask>>i&1]
  if not block(tuple(w[i] for i in inds),mode):continue
  if all(disk(w[a+1:b],mode) for a,b in zip(inds,inds[1:]+[len(w)])):return True
 return False

def annulus(w1,w2,mode=0):
 for a,x in enumerate(w1):
  for b,y in enumerate(w2):
   if x[1]!=y[1]:continue
   for rev in (0,1):
    z1=w1[a+1:]+w1[:a];z2=w2[b+1:]+w2[:b]
    if rev:z2=z2[::-1]
    w=z1+z2;pos=[i for i,z in enumerate(w) if z[1]==x[1]]
    for mask in range(1<<len(pos)):
     inds={p for i,p in enumerate(pos) if mask>>i&1}
     ww=(x,y)+tuple(w[i] for i in sorted(inds))
     if not block(ww,mode):continue
     rr=tuple(z for i,z in enumerate(w) if i not in inds)
     if disk(rr,mode):return True,ww,rr
 return False,None,None
if __name__=='__main__':
 s=pickle.load(open('fast_sur_56.pkl','rb'));ct=C.Counter();hist=C.Counter();assert len(s)==314
 for x in s:
  assert x[-1]==0
  bad=[[w for w in ww if not face_possible(w)] for ww in x[3]]
  if max(map(len,bad))>len(bad)-1:continue
  ct['disk survivors']+=1
  assert len(bad)==2 and list(map(len,bad))==[1,1]
  w1,w2=bad[0][0],bad[1][0]
  hist[tuple(sorted(map(len,x[2])))]+=1
  K,u,v,r=G.demand(w1+w2)
  if min(u,v)<0:ct['negative']+=1;continue
  assert v==0 and set(t for t,c,s in w1+w2)<=set('BCDF')
  assert sum(t=='F' for t,c,s in w1)!=sum(t in 'BD' for t,c,s in w1)
  assert not annulus(w1,w2,0)[0]
  ct['annulus excluded']+=1
 print(ct,hist)
 assert ct==C.Counter({'disk survivors':6,'negative':1,'annulus excluded':5})
 print('PASS: no order-56 realization')
