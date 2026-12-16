"""Finite synchronous batches for one-cap R10 certificate; cache exact PSD algebra."""
import itertools as I,math,sys,time,pickle,os
from collections import defaultdict, Counter
from functools import reduce,lru_cache
from multiprocessing import Pool
from r10_caps89 import CapModel,classify
from r10_chambers89 import rank,dot,vsum
from r10_poly89 import Cert,mul,der,sub,subst,psd,RADIX,SCALE,deriv
from r10_unique89 import canonical
from r10_npcheck89 import checknp

@lru_cache(maxsize=250000)
def psdkey(key):return psd([list(r) for r in key])
def psdc(M):
 ids=[i for i,r in enumerate(M) if any(r)]
 if not ids:return True
 g=reduce(math.gcd,(v for r in M for v in r),0)
 ids.sort(key=lambda i:(M[i][i],sum(M[i])))
 return psdkey(tuple(tuple(M[i][j]//g for j in ids) for i in ids))
def checkkey0(n,key):
 P=dict(key)
 if any(c<0 for c in P.values()):return False,'negative coefficient'
 if P[0]!=SCALE:return False,'constant'
 g=[der(P,i) for i in range(n)];M={}
 for i,j in I.combinations_with_replacement(range(n),2):
  for e,v in sub(mul(g[i],g[j]),mul(P,der(g[i],j))).items():
   if e not in M:M[e]=[[0]*n for _ in range(n)]
   M[e][i][j]=M[e][j][i]=v
 for e,m in M.items():
  if not psdc(m):return False,(e,m)
 return True,len(M)
CHECKCACHE={}
def checkkey(n,key):
 k=(n,key)
 if k not in CHECKCACHE:CHECKCACHE[k]=checknp(dict(key),n)
 return CHECKCACHE[k]

class FastCert(Cert):
 def check_cone(self,P,forms,rays,active):
  for t in self.triangulate(tuple(range(len(rays))),self.n,forms,rays,active):
   rr=[rays[i] for i in t];Q=subst(P,rr,self.n);key=canonical(Q,self.n);ok,z=checkkey(*key);self.nsimplex+=1
   if not ok:print('BAD PSD',self.ncell,'rays',rr,'poly',Q,'why',z,flush=True);raise AssertionError
   self.npsd+=z

def timed_traverse(m,s,path,seconds):
 from collections import deque,Counter
 if os.path.exists(path):q,known,seen,totalr,totalf,outer,maxr,counts=pickle.load(open(path,'rb'))
 else:
  mask=m.initial();q=deque([mask]);known={m.canon(mask)};seen=totalr=totalf=outer=maxr=0;counts=Counter()
 start=time.time()
 while q:
  mask=q.popleft();forms,rays,active=m.chamber(mask);bd=m.dots(vsum(rays,m.N));assert m.mask_from_dots(bd)==mask
  faces=m.facets(forms,rays,active);neigh=[]
  for face,fi in faces.items():
   mm=m.across(rays,face,bd);neigh.append((face,fi,mm))
   if not mm:outer+=1;continue
   key=m.canon(mm)
   if key not in known:known.add(key);q.append(mm)
  s.oncell(mask,forms,rays,active,neigh)
  seen+=1;totalr+=len(rays);totalf+=len(faces);maxr=max(maxr,len(rays));counts[len(rays)]+=1
  if time.time()-start>=seconds:break
 pickle.dump((q,known,seen,totalr,totalf,outer,maxr,counts),open(path,'wb'))
 print('END',seen,len(known),'queue',len(q),flush=True)
 return seen,len(known),len(q)

def run(arg):
 k,i,rep,batch,root=arg;caps,e,st,n=rep
 m=CapModel(caps,e,st);s=FastCert(m)
 path=f'{root}/k{k}-orbit{i}.pickle';cnt=f'{root}/k{k}-orbit{i}.counts';cache=f'{root}/cache-{i}.pickle';shared=f'{root}/cache.pickle'
 global CHECKCACHE
 if os.path.exists(shared):CHECKCACHE.update(pickle.load(open(shared,'rb')))
 if os.path.exists(cache):CHECKCACHE.update(pickle.load(open(cache,'rb')))
 old=pickle.load(open(cnt,'rb')) if os.path.exists(cnt) else (0,0,0,0,0)
 if os.path.exists(path) and not pickle.load(open(path,'rb'))[0]:return i,old,0,True
 seen,known,queue=timed_traverse(m,s,path,batch)
 cc=tuple(x+y for x,y in zip(old,(s.ncell,s.nsimplex,s.npsd,s.nwall,s.nmono)));assert cc[0]==seen
 pickle.dump(cc,open(cnt,'wb'));pickle.dump(CHECKCACHE,open(cache,'wb'))
 return i,cc,queue,not queue

if __name__=='__main__':
 k=int(sys.argv[1]);batch=int(sys.argv[2]);root=f'/tmp/r10cap{k}';os.makedirs(root,exist_ok=True);reps=classify(k)
 ids=list(map(int,sys.argv[3:])) if len(sys.argv)>3 else list(range(len(reps)))
 with Pool(min(5,len(ids))) as p:
  rows=p.map(run,[(k,i,reps[i],batch,root) for i in ids])
 
 for i in ids:
  path=f'{root}/cache-{i}.pickle'
  if os.path.exists(path):CHECKCACHE.update(pickle.load(open(path,'rb')))
 pickle.dump(CHECKCACHE,open(f'{root}/cache.pickle','wb'))
 print('BATCH',rows,'cache',len(CHECKCACHE),flush=True)
