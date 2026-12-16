"""Finite high-corner certificate for packing eleven (Agent 64).

Only Python's standard library. Run with no arguments to check all cases
with 2, 3 or 4 high-high S edges. The manuscript proves 0 and 1 analytically.
No bound on the order of the original graph is used by this certificate.
"""
import itertools as it
from collections import Counter,defaultdict
from functools import lru_cache
COMP={1:[((0,1),)],2:[((0,1),(1,2))],3:[((0,1),(1,2),(2,3)),((0,1),(0,2),(0,3))],4:[((0,1),(1,2),(2,3),(3,4)),((0,1),(0,2),(0,3),(3,4)),((0,1),(0,2),(0,3),(0,4)),((0,1),(1,2),(2,3),(3,0))]}
def graphs(k,lo=1):
 if k==0:yield ()
 else:
  for a in range(lo,k+1):
   for i,c in enumerate(COMP[a]):
    for rest in graphs(k-a,a):
     if rest and rest[0][0]==a and rest[0][1]<i:continue
     yield ((a,i,c),)+rest
def make_graph(cs):
 es=[];n=0
 for _,_,c in cs:
  es += [tuple(sorted((a+n,b+n))) for a,b in c];n+=max(max(e) for e in c)+1
 assert n<=8
 return tuple(sorted(es))
def canonical_face(S,H,l):
 ans=[]
 for r in range(l):
  for sign in (-1,1):
   order=[(r+sign*i)%l for i in range(l)]
   ans.append((tuple(int(x in H) for x in order),tuple(int((x if sign==1 else y) in S) for x,y in zip(order,order[1:]+order[:1]))))
 return min(ans)
def templates():
 seen=set()
 for l in range(5,9):
  for St in it.combinations(range(l),8-l):
   S=set(St)
   for c in range(2 if l==5 else 1,min(l,5 if l==5 else 4)+1):
    q=c-1 if l==5 else c;Q=max(0,l-6)
    if q+Q>4:continue
    for Ht in it.combinations(range(l),c):
     H=set(Ht)
     if l==5:
      O=set(range(5))-S
      if any(r in O and (r+1)%5 in O for r in range(5)):
       r=next(r for r in range(5) if r in O and (r+1)%5 in O);pairs=((r,(r+3)%5),((r+2)%5,(r+4)%5))
      else:
       r=next(r for r in range(5) if r in O and (r+2)%5 in O);pairs=(((r+1)%5,(r+4)%5),((r+2)%5,(r+4)%5))
      if any(a not in H and b not in H for a,b in pairs):continue
     h,s=canonical_face(S,H,l)
     if (h,s) in seen:continue
     seen.add((h,s));A=sum(s[i] and h[i] and h[(i+1)%l] for i in range(l));assert q>=A
     yield h,s,q,Q,A
TEMPLATES=list(templates())
def face_patterns(es,max_sigma):
 eid={e:i for i,e in enumerate(es)};out=set()
 for h,s,q,Q,A in TEMPLATES:
  if q-A>max_sigma:continue
  l=len(h);hp=[i for i in range(l) if h[i]]
  for labels in it.permutations(range(8),len(hp)):
   vl=dict(zip(hp,labels));hs=[];ho=[];corners=[];valid=True
   for i in hp:
    v=vl[i];p=(i-1)%l;n=(i+1)%l
    pc=(vl[p]+(0 if s[p] else 8)) if h[p] else (-1 if s[p] else -2)
    nc=(vl[n]+(0 if s[i] else 8)) if h[n] else (-1 if s[i] else -2)
    corners.append((v,min(pc,nc),max(pc,nc)))
    if h[n]:
     e=tuple(sorted((v,vl[n])))
     if s[i]:
      if e not in eid:valid=False;break
      hs.append(eid[e])
     else:
      if e in eid:valid=False;break
      ho.append(e)
   if not valid:continue
   groups=[]
   for i in range(l):
    j=(i+1)%l
    if not s[i] or h[i] or h[j]:continue
    g=[];p=(i-1)%l;n=(j+1)%l
    if s[p] and h[p]:g.append(vl[p])
    if s[j] and h[n]:g.append(vl[n])
    if g:groups.append(tuple(sorted(g)))
   out.add((q,Q,tuple(sorted(hs)),tuple(sorted(ho)),tuple(sorted(corners)),tuple(sorted(groups))))
 return sorted(out)
def square_patterns(es):
 d=Counter(v for e in es for v in e);eid={e:i for i,e in enumerate(es)};out=[]
 for i,(a,b) in enumerate(es):out.append((0,(i,),((a,-1,b),(b,-1,a)),((a,b),)))
 for v in range(8):
  ns=[b if a==v else a for a,b in es if v in (a,b)]
  for a,b in it.combinations(ns,2):out.append((1,tuple(sorted((eid[tuple(sorted((a,v)))],eid[tuple(sorted((b,v)))]))),tuple(sorted(((a,-1,v),(b,-1,v),(v,min(a,b),max(a,b))))),()))
 if len(es)==4 and all(x==2 for x in d.values()):out.append((2,tuple(range(4)),tuple((v,*sorted(b if a==v else a for a,b in es if v in (a,b))) for v in sorted(d)),()))
 return out
def square_configs(es,q):
 pats=square_patterns(es);d=Counter(v for e in es for v in e)
 def rec(k,left,sc,qs,corners,groups,faces):
  yield left,tuple(sc),tuple(qs),tuple(corners),tuple(groups),tuple(faces)
  for i in range(k,len(pats)):
   c,edges,cs,gs=pats[i]
   if c>left or any(sc[e]>=2 for e in edges) or any(qs[v]>=d[v] for v,_,_ in cs):continue
   for e in edges:sc[e]+=1
   for v,_,_ in cs:qs[v]+=1
   yield from rec(i,left-c,sc,qs,corners+list(cs),groups+list(gs),faces+[i])
   for e in edges:sc[e]-=1
   for v,_,_ in cs:qs[v]-=1
 yield from rec(0,q,[0]*len(es),[0]*8,[],[],[])
@lru_cache(None)
def local_order_ok(cs):
 if len(cs)>4:return False
 cs=tuple(sorted(cs+((-1,-1),)*(4-len(cs))))
 counts=Counter(x for c in cs for x in c)
 if any(n%2 for n in counts.values()) or any(n!=2 for x,n in counts.items() if x>=0):return False
 edges=[]
 for x,n in counts.items():edges += [x]*(n//2)
 if len(edges)!=4:return False
 return any(tuple(sorted(tuple(sorted((p[i],p[(i+1)%4]))) for i in range(4)))==cs for p in set(it.permutations(edges)))
@lru_cache(None)
def independent(es,pure):return [m for m in range(256) if m&~pure==0 and not any((m>>a&1) and (m>>b&1) for a,b in es)]
def score(es,corners,groups,De,squares,badfaces):
 byv=[[] for _ in range(8)]
 for v,a,b in corners:byv[v].append((a,b))
 if any(not local_order_ok(tuple(sorted(byv[v]))) for v in range(8)):return None
 od=[sum(x==-2 or x>=8 for c in cs for x in c)//2 for cs in byv];pure=sum(1<<v for v in range(8) if od[v]==0);ds=Counter(v for e in es for v in e);olim=[4-ds[v]-od[v] for v in range(8)]
 p=32-len(corners);E=De+sum(o==4 for o in od);ins=independent(es,pure);vals={(0,)*8}
 # Pure cubic low vertices with both square corners at an impure high.
 sq2=Counter(v for f in squares if f[0]==0 for v,_,_ in f[2])
 bridge=sum(ds[v]==2 and od[v]==1 and sq2[v]==2 for v in range(8))
 # Clean isolated S-edges: one two-high square and one two-high pentagon,
 # two good corners at each end, all four directions S.
 clean=0
 for j,(a,b) in enumerate(es):
  if ds[a]!=1 or ds[b]!=1 or od[a] or od[b] or len(byv[a])!=2 or len(byv[b])!=2:continue
  if not any(f[0]==0 and f[1]==(j,) for f in squares):continue
  if not any(f[0]==1 and f[1]==0 and f[2]==(j,) and len(f[4])==2 for f in badfaces):continue
  clean+=1
 if De:clean=0 # the port middle must be cubic, including exterior middles
 if clean==4:
  # The orientation lemma for four clean isolated edges gives |P|=4,
  # >=p+4=20 cubic marks after balanced U removal and rank deletion.
  assert p==16 and E==0 and all(len(g)==2 and g in es for g in groups)
  return 12,[],tuple(od),p
 for g in groups:
  new=set()
  for w in vals:
   ww=list(w)
   for v in g:ww[v]+=1
   if all(ww[v]<=olim[v] for v in g):new.add(tuple(ww))
  vals |= new
 worst=99;ff=[]
 for w in vals:
  u=sum(w);best=0
  for m in ins:
   up=sum(w[v] for v in range(8) if m>>v&1);n=max(0,(6*p+3*u-6*up-4*E+6*bridge+6*((clean+1)//2)+5)//6);a=m.bit_count()+(3*n+7)//8;best=max(best,a)
  worst=min(worst,best)
  if best<12:ff.append((w,best))
 return worst,ff,tuple(od),p

def run(es,q):
 sigma=q-len(es);assert sigma>=0
 pats=face_patterns(es,sigma);byedge=defaultdict(list);zeros=[]
 for k,f in enumerate(pats):
  if not f[2]:zeros.append(k)
  for e in f[2]:byedge[e].append(k)
 total=Counter();fails=Counter();ex={};ft=Counter();seen=set()
 for left,sc,qs,scs,sgs,sfs in square_configs(es,q):
  need=tuple(2-x for x in sc)
  if sum(need)>left:continue
  def rec(left,Q,need,ocs,ogs,ho,idxs,minzero=0):
   if sum(need)>left or Q>4-q:return
   if not any(need):
    if left==0:
     if any(n!=2 for n in Counter(ho).values()):return
     cs=tuple(sorted(scs+tuple(ocs)));gs=tuple(sorted(sgs+tuple(ogs)));De=(4-q-Q)//2;key=(cs,gs,De,tuple(sfs),tuple(sorted(idxs)))
     if key in seen:return
     seen.add(key);r=score(es,cs,gs,De,[square_patterns(es)[i] for i in sfs],[pats[i] for i in idxs])
     if r is None:return
     worst,ff,od,p=r;total['profiles']+=1;total['worst'+str(worst)]+=1
     if ff:
      ft[(sum(1 for o in od if o),p,len(sfs),len(idxs))]+=1;fails['profiles']+=1;fails['weights']+=len(ff)
      for w,best in ff:
       if len(ex)<100:ex[(od,p,tuple(sfs),tuple(idxs),w,best)]=1
     return
    candidates=[i for i in zeros if i>=minzero]
   else:candidates=byedge[next(i for i,x in enumerate(need) if x)]
   for i in candidates:
    c,qq,edges,hos,corners,groups=pats[i]
    if c>left or Q+qq>4-q or any(need[e]<=0 for e in edges):continue
    nn=list(need)
    for e in edges:nn[e]-=1
    if sum(nn)>left-c:continue
    cc=ocs+list(corners);counts=Counter(v for v,_,_ in cc)
    if any(counts[v]+qs[v]>4 for v in counts):continue
    hh=ho+list(hos)
    if any(n>2 for n in Counter(hh).values()):continue
    rec(left-c,Q+qq,tuple(nn),cc,ogs+list(groups),hh,idxs+[i],i if not edges else 0)
  rec(left,0,need,[],[],[],[])
 return total,fails,ft,ex,pats
if __name__=='__main__':
 import sys,time
 print('templates',len(TEMPLATES),flush=True)
 for k in [int(x) for x in sys.argv[1:]] or [2,3,4]:
  for cs in graphs(k):
   es=make_graph(cs)
   for q in range(k,5):
    start=time.time();tot,fail,ft,ex,pats=run(es,q)
    print('RESULT',es,'q',q,'faces',len(pats),'counts',dict(tot),'fails',dict(fail),'types',dict(ft),'sec',round(time.time()-start,2),flush=True)
    if fail:
     for (od,p,sfs,idxs,w,best) in ex:
      print('FAIL',es,q,od,p,[square_patterns(es)[i] for i in sfs],[pats[i] for i in idxs],w,best)
     raise AssertionError('unexcluded profile')
 print('PASS: every enumerated profile has packing at least 12')
