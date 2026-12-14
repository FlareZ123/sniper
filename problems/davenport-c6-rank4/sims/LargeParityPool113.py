from AlignedPoolBranch113 import *
from itertools import permutations

@dataclass(frozen=True)
class PV:
 E:tuple
 c:int
 g:int # index of pool type
 groups:tuple
 @property
 def rows(self):return prowdata(self)
@lru_cache(None)
def prowdata(var):
 ns=[n for i,n,a in var.groups];rows=[]
 for k in product(*(range(v+1) for v in ns)):
  if k>tuple(v-x for v,x in zip(ns,k)):continue
  f=add(*(scale(a,ki) for ki,(_,_,a) in zip(k,var.groups)))
  rows.append((k,tuple(add(f,const(len(f)-1,-j)) for j in range(1,var.c))))
 return tuple(rows)
@lru_cache(None)
def pprofs(var):
 E=var.E; U=tuple(g for g in range(4,16) if g not in E);gs=var.groups
 rows=var.rows;ns=[n for i,n,a in gs];types=[i for i,n,a in gs]
 seen=set();out=[]
 for r in (3,2,1,0):
  for Q in combinations(U,r):
   G=[sum(hit(w,g) for g in U)-2*sum(hit(w,g) for g in Q) for w in range(16)]
   if min(G)<0:continue
   modes=tuple(j for j in product(*(range(n+1) for n in ns)) if sum(j)%2==(r+var.c)%2 and any(hit(w,E[var.g]) and G[w]+sum(n-v if hit(w,E[i]) else v for n,v,i in zip(ns,j,types))<=4-r for w in range(16)))
   if ((r+var.c)%2,modes) in seen:continue
   seen.add(((r+var.c)%2,modes));mat=tuple(tuple(mul(kraw(n,jj,kk) for n,jj,kk in zip(ns,j,k)) for j in modes) for k,_ in rows)
   out.append((Q,mat))
 return tuple(sorted(out,key=lambda a:len(a[1][0])))
@lru_cache(maxsize=200000)
def fastdep(mat,inds,p):
 if p:return dependency(mat,inds,p)
 n=len(mat[0]);bas={}
 for i in inds:
  v=list(mat[i])+[int(i==0)];c={i:1}
  for j in range(n):
   if not v[j]:continue
   if j not in bas:
    bas[j]=(v,c);break
   w,b=bas[j];a=v[j];d=w[j];g=gcd(a,d);aa=d//g;bb=a//g
   v=[aa*x-bb*y for x,y in zip(v,w)];c={k:aa*t for k,t in c.items()}
   for k,t in b.items():c[k]=c.get(k,0)-bb*t
   c={k:t for k,t in c.items() if t}
   gg=gcd(*v,*c.values())
   if gg>1:v=[x//gg for x in v];c={k:t//gg for k,t in c.items()}
  else:
   if v[-1]:return tuple(sorted(c.items())),v[-1]
 return None

class PSolver(Solver):
 def solve(self,forms=()):
  R,exc=rref(forms,self.p);self.exceptions|=exc
  if R in self.memo:return self.memo[R]
  self.nodes+=1
  if self.nodes>self.limit:raise RuntimeError('node limit')
  if impossible(R) or any(not any(reduce_form(f,R,self.p)) for f in self.forbidden):self.memo[R]=True;return True
  best=None
  for vi,var in enumerate(self.variants):
   eqs=[tuple(reduce_form(f,R,self.p) for f in ff) for k,ff in var.rows];inds=[i for i,ff in enumerate(eqs) if all(any(f) for f in ff)]
   assert 0 in inds
   for Q,M in pprofs(var):
    c=fastdep(M,tuple(inds),self.p)
    if c:
     cert,rhs=c;branches={canonical_eq(f,self.p,self.exceptions) for i,a in cert for f in eqs[i] if any(f[1:])}
     ce=set()
     if not self.p:
      for i,a in cert:
       for f in eqs[i]:
        if not any(f[1:]):ce|=prime_factors(f[0].numerator)|prime_factors(f[0].denominator)
     score=(len(branches),len(cert),len(M[0]))
     if best is None or score<best[0]:best=(score,vi,Q,cert,rhs,branches,ce)
     if not branches:break
   if best is not None and best[0][0]==0:break
  if best is None:
   self.leaves.append(R);self.memo[R]=False;return False
  sc,vi,Q,cert,rhs,branches,ce=best
  M=next(M for q,M in pprofs(self.variants[vi]) if q==Q)
  lhs=[sum(a*M[i][j] for i,a in cert) for j in range(len(M[0]))];endpoint=sum(a for i,a in cert if i==0)
  if self.p:assert all(x%self.p==0 for x in lhs) and endpoint%self.p==rhs%self.p!=0
  else:assert not any(lhs) and endpoint==rhs!=0
  self.exceptions|=ce|prime_factors(rhs);self.certcount[(vi,Q)]+=1;self.maxbranch=max(self.maxbranch,len(branches));self.certdata.append((R,vi,Q,cert,rhs,tuple(sorted(branches))))
  ok=True
  for f in sorted(branches):
   rr=[canonical_eq(r,self.p,self.exceptions) for r in R]
   if not self.solve(tuple(rr)+(f,)):ok=False
  self.memo[R]=ok;return ok

def runp(name,variants,forbidden,p=0,limit=50000):
 st=time.time();s=PSolver(tuple(variants),tuple(forbidden),p,limit)
 try:ok=s.solve()
 except RuntimeError as e:print(name,'ABORT',e,flush=True);return s
 print(name,'p',p,'OK',ok,'nodes',s.nodes,'certs',len(s.certdata),'leaves',len(s.leaves),'exceptions',sorted(s.exceptions),'maxbranch',s.maxbranch,'sec',round(time.time()-st,3),flush=True)
 if s.leaves:print('LEAVES',s.leaves[:30],flush=True)
 return s

shapes=((4,5,6,8),(4,5,8,9),(4,5,8,10),(4,5,8,12),(4,5,8,14))
def placements(E,swap=(2,3)):
 # The full binary symmetry stabilizer on the ordered 4 roles.
 P=set()
 for a,b in permutations(range(1,4),2):
  for c,d in permutations(range(1,4),2):
   for x,y in product(range(4),repeat=2):
    q=[]
    for g in E:
     h,l=g>>2,g&3;hh=(a if h&1 else 0)^(b if h&2 else 0);ll=(c if l&1 else 0)^(d if l&2 else 0)^(x if h&1 else 0)^(y if h&2 else 0);q.append((hh<<2)|ll)
    if set(q)==set(E):P.add(tuple(E.index(g) for g in q))
 def canonical(q):
  q2=list(q);q2[swap[0]],q2[swap[1]]=q2[swap[1]],q2[swap[0]]
  return min(tuple(E[p[i]] for i in qq) for p in P for qq in (q,q2))
 return tuple(sorted({canonical(q) for q in permutations(range(4))}))

def cases(c):
 # Pool in type index 0. For c=2 the mass-p-1 fiber has one outlier;
 # remaining active triple arbitrary and two singleton nonzero projections.
 if c==2:
  d=5;s,a,b,f,x=[var(d,i) for i in range(d)];y=add(const(d,2),scale(add(s,a,b,f,x),-1))
  gs=[(0,1,s),(1,1,a),(1,1,b),(1,1,f),(2,1,x),(3,1,y)]
  for E in shapes:
   if E==(4,5,8,9):continue
   for O in placements(E):yield ('P2 '+str(O),[PV(O,2,0,tuple(gs))],[x,y,add(s,const(d,-1))])
 # c=3: two outliers in a mass p-1 fiber; the mass-one type is constant.
 if c==3:
  d=4;s,t,u,x=[var(d,i) for i in range(d)];y=add(const(d,3),scale(add(s,t,scale(u,3),x),-1))
  gs=[(0,1,s),(0,1,t),(1,3,u),(2,1,x),(3,1,y)]
  for E in shapes:
   if E==(4,5,8,9):continue
   for O in placements(E):yield ('P3-1 '+str(O),[PV(O,3,0,tuple(gs))],[x,y,u,add(s,const(d,-1)),add(t,const(d,-1))])
if __name__=='__main__':
 c=int(sys.argv[1]) if len(sys.argv)>1 else 2
 p=int(sys.argv[2]) if len(sys.argv)>2 else 0
 count=0;nodes=0;certs=0;ex=set()
 for name,vs,fs in cases(c):
  for v in vs:
   total=add(*(scale(a,n) for i,n,a in v.groups));assert total==const(len(total)-1,v.c),(name,total,v)
   assert sum(n for i,n,a in v.groups)==v.c+4
  s=runp(name,vs,fs,p,limit=20000)
  assert not s.leaves and s.nodes<=s.limit and s.memo.get((),False),name
  count+=1;nodes+=s.nodes;certs+=len(s.certdata);ex|=s.exceptions
 assert count==16
 print('TOTAL',c,p,count,nodes,certs,sorted(ex),flush=True)
