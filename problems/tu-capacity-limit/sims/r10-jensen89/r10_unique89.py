import sys,pickle,itertools as I
from collections import Counter
from r10_chambers89 import Model, automorphisms, dot
from r10_poly89 import Cert,subst,RADIX,check,deriv,sub
from r10_orient89 import orientations

def canonical(P,n):
 terms=[(tuple((e//RADIX**i)%RADIX for i in range(n)),c) for e,c in P.items()]
 ids=[i for i in range(n) if any(e[i] for e,c in terms)]
 def sig(i):return tuple(sum(c for e,c in terms if sum(e)==d and e[i]==k) for d in range(1,6) for k in range(1,d+1))
 ids.sort(key=sig)
 return len(ids),tuple(sorted((sum(e[i]*RADIX**j for j,i in enumerate(ids)),c) for e,c in terms))

class Unique(Cert):
 def __init__(self,m,out):super().__init__(m);self.out=out
 def check_cone(self,P,forms,rays,active):
  for t in self.triangulate(tuple(range(len(rays))),self.n,forms,rays,active):
   rr=[rays[i] for i in t];Q=subst(P,rr,self.n);key=canonical(Q,self.n);self.out[key]+=1;self.nsimplex+=1

if __name__=='__main__':
 out=Counter();reps=orientations(automorphisms());
 for i,(e,st,n) in enumerate(reps):
  m=Model(e,st);s=Unique(m,out);m.traverse(None,s.oncell);print('UNIQUE',i,len(out),'total',sum(out.values()),flush=True)
 pickle.dump(out,open('/tmp/r10_unique89.pickle','wb'));print('distinct',len(out),'terms',sum(len(p) for _,p in out),Counter(n for n,_ in out))
