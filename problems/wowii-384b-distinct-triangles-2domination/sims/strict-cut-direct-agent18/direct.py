"""Literal CNF necessary-condition search for even WOWII 384b failures.
The model uses labeled high graph adjacency and exact triangle counts, low
triangle matching, strict maximum-cut classes, and high-only removable sets.
No external solver is imported by the CNF generator.
"""
from itertools import combinations,product
from math import comb
import sys,ctypes as ct,os,re,time,json,hashlib

class CNF:
 def __init__(self):self.n=1;self.cs=[];self.T=self.var();self.add(self.T)
 def var(self):self.n+=1;return self.n
 def add(self,*lits):
  # The sole constant is T. Keep its unit clause explicit.
  s=set(lits)
  if any(-l in s for l in s):return
  self.cs.append(tuple(dict.fromkeys(lits)))
 def AND(self,*l):
  l=tuple(dict.fromkeys(l));T=self.T
  if -T in l or any(-x in l for x in l):return -T
  l=tuple(x for x in l if x!=T)
  if not l:return T
  if len(l)==1:return l[0]
  v=self.var()
  for x in l:self.add(-v,x)
  self.add(v,*(-x for x in l));return v
 def OR(self,*l):return -self.AND(*(-x for x in l))
 def atmost1(self,l):
  for x,y in combinations(l,2):self.add(-x,-y)
 def total(self,l,cap=None):
  # Exact truncated unary totalizer; output j-1 iff >= j inputs true.
  if not l:return []
  if cap is None:cap=len(l)
  if len(l)==1:return list(l)[:cap]
  a=self.total(l[:len(l)//2],cap);b=self.total(l[len(l)//2:],cap)
  r=[self.var() for _ in range(min(cap,len(a)+len(b)))]
  # The c_(i+j) forward clauses, and reverse c_(i+j+1).
  for i in range(len(a)+1):
   for j in range(len(b)+1):
    z=i+j
    if 1<=z<=len(r):self.add(*([-a[i-1]] if i else []),*([-b[j-1]] if j else []),r[z-1])
    if z<len(r):self.add(*([a[i]] if i<len(a) else []),*([b[j]] if j<len(b) else []),-r[z])
  # Monotonicity is redundant but propagates cap-related implications.
  for x,y in zip(r,r[1:]):self.add(x,-y)
  return r
 def ge(self,u,k):return self.T if k<=0 else u[k-1] if k<=len(u) else -self.T
 def le(self,u,k):return -self.ge(u,k+1)
 def eq(self,u,k):return self.AND(self.ge(u,k),self.le(u,k))
 def require(self,*l):self.add(*l)
 def finish(self):
  # Anchor clauses make Z3 SAT literal numbering independently checkable.
  # They do not constrain any old variable, since variable 1 can be true.
  return [(1,v) for v in range(2,self.n+1)]+self.cs
 def dimacs(self,path):
  cs=self.finish()
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(cs)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in cs)

class Model:
 def __init__(self,K,p,swaps=2):
  self.K=K;self.p=tuple(p);a,b,s,t=p;h=2*K;self.h=h;self.F=F=CNF()
  self.N=(a,s,K-a-s,b,t,K-b-t);self.cls=[j for j,n in enumerate(self.N) for _ in range(n)]
  self.side=[int(v>=K) for v in range(h)];self.kind=[j%3 for j in self.cls]
  self.E={uv:F.var() for uv in combinations(range(h),2)}
  self.L=[(F.var(),F.var()) for v in range(h)]
  self.M={ (u,v):F.var() for u in range(K) for v in range(K,h)}
  self.I=[];self.C=[];self.IT=[];self.CT=[];self.tri=[];self.tau=[];self.Sseen=set()
  for u in range(h):
   i=[self.edge(u,v) for v in range(h) if u!=v and self.side[u]==self.side[v]]
   c=[self.edge(u,v) for v in range(h) if self.side[u]!=self.side[v]]
   self.I.append(i);self.C.append(c);it=F.total(i);ct=F.total(c);self.IT.append(it);self.CT.append(ct)
   l1,l2=self.L[u];F.add(-l2,l1);j=self.kind[u]
   F.add(F.ge(ct,1))
   for k in range(1,len(it)+1):F.add(-F.ge(it,k),F.ge(ct,k+1))
   if j==0:
    F.add(F.ge(it,1));F.add(F.le(it,1));F.add(F.ge(ct,2));F.add(F.le(ct,2));F.add(-l1);F.add(-l2)
   else:
    il=F.total(i+[l1,l2],2);cl=F.total(c+[l1,l2],3)
    F.add(F.ge(cl,3));F.add(F.ge(il,2) if j==1 else F.le(il,1))
    if j==1:F.add(*(self.edge(u,v) for v in range(h) if self.side[u]!=self.side[v] and self.kind[v]==0))
   if os.getenv("STRONG") == "1":
    # When all tight cross slots are consumed by opposite heavies, each
    # heavy has exactly one such neighbor and nonheavies have none.
    oppT=[self.edge(u,v) for v in range(h) if self.side[u]!=self.side[v] and self.kind[v]==0]
    if oppT and self.N[3*self.side[u]+1]==2*len(oppT):
     if j==1:F.atmost1(oppT)
     else:
      for m in oppT:F.add(-m)
   ms=[m for e,m in self.M.items() if u in e];F.atmost1(ms)
   for m in ms:
    F.add(-m,l1)
    for k in range(len(it)+1):F.add(-m,-F.ge(it,k),F.ge(ct,k+2))
  for (u,v),m in self.M.items():F.add(-m,self.edge(u,v))
  anym=F.OR(*self.M.values());self.anym=anym
  # Potential triangles. An all-own triangle cannot contain a nonheavy.
  Ts=[[] for _ in range(h)]
  for x,y,z in combinations(range(h),3):
   if self.side[x]==self.side[y]==self.side[z] and any(self.kind[w]!=1 for w in (x,y,z)):continue
   tr=F.AND(self.edge(x,y),self.edge(x,z),self.edge(y,z));self.tri.append(tr)
   for w in (x,y,z):Ts[w].append(tr)
  # Exactly one exceptional vertex is permitted; its omission leaves h-1
  # distinct values >=2. If there are no low triangles, all h are distinct >=1.
  drop=[F.var() for _ in range(h)];F.atmost1(drop);self.drop=drop
  for u in range(h):
   mt=F.OR(*(m for e,m in self.M.items() if u in e))
   own=self.side[u];oppH=self.N[3*(1-own)+1];ownH=self.N[3*own+1]
   if self.kind[u]==0:U=3
   else:
    imax=K-1 if self.kind[u]==1 else 1
    eo=comb(max(0,ownH-(self.kind[u]==1)),2) if self.kind[u]==1 else 0
    ec=comb(oppH,2)+(K-oppH if oppH else K//2)
    U=min(comb(imax+K,2),eo+ec+imax*K)+1
   tot=F.total(Ts[u]+[mt],U+1);F.add(F.le(tot,U));self.tau.append(tot[:U]);F.add(drop[u],F.ge(tot,2));F.add(anym,F.ge(tot,1))
   if os.getenv("STRONG") == "1" and a+b==3 and self.kind[u]!=0:F.add(F.ge(tot,4));F.add(-drop[u])
  for u,v in combinations(range(h),2):
   X,Y=self.tau[u],self.tau[v]
   for r in range(min(len(X),len(Y))+1):
    # Cannot have both exactly r unless one is exceptional, or (no low
    # triangle) cannot have both exactly r at all.
    noeq=(-F.ge(X,r),-F.ge(Y,r),F.ge(X,r+1),F.ge(Y,r+1))
    F.add(drop[u],drop[v],*noeq);F.add(anym,*noeq)
   if self.cls[u]==self.cls[v] and v==u+1:
    for r in range(1,len(X)+1):F.add(-F.ge(X,r),F.ge(Y,r))
  # Label Hall inequalities are implied by distinctness, but strengthen
  # propagation. At least h+1-r high counts are >= r for 2<=r<=h.
  for r in range(2,h+1):
   z=F.total([F.ge(X,r) for X in self.tau],h+1-r);F.add(F.ge(z,h+1-r))
  # Total high triangles >= ceil((0+2+...+h - 2K)/3).
  lo=(K*(2*K+1)-1-2*K+2)//3
  tt=F.total(self.tri,lo);F.add(F.ge(tt,lo))
  # Unbalanced triple flip cannot be a maximum cut. For two tight cross
  # neighbors x,y of z, a missing xy forces z's cut margin >=3.
  for z in range(h):
   T=[x for x in range(h) if self.side[z]!=self.side[x] and self.kind[x]==0]
   for x,y in combinations(T,2):
    for k in range(K):F.add(-self.edge(x,z),-self.edge(y,z),self.edge(x,y),-F.ge(self.IT[z],k),F.ge(self.CT[z],k+3))
  if swaps:
   for side in (0,1):
    X=range(K*side,K*(side+1));Y=range(K*(1-side),K*(2-side))
    for r in range(1,min(K,swaps)+1):
     for R in combinations(X,r):
      for W in combinations(Y,r-1):self.add_set(tuple(sorted(set(Y)-set(W)|set(R))))
 def edge(self,u,v):return self.E[min(u,v),max(u,v)]
 def add_set(self,S):
  S=tuple(sorted(S));assert len(S)==self.K+1
  if S in self.Sseen:return
  self.Sseen.add(S);F=self.F;K=self.K;X=set(S);outside=set(range(self.h))-X;W=[]
  # Witness vertex has at most one outside neighbor, including all lows.
  # For r=1, non-tight vertices on majority side are certainly good, so
  # can omit them. Ordinary inserted vertices may automatically fail;
  # these constraints remain valid without trying to detect all such cases.
  for u in S:
   n_opp=sum(self.side[v]!=self.side[u] for v in S)
   if n_opp<=1 and self.kind[u]!=0:continue
   b=F.var();W.append(b);ls=[self.edge(u,v) for v in outside]+list(self.L[u]);F.add(-b,-self.L[u][1])
   for x,y in combinations(ls,2):F.add(-b,-x,-y)
  F.add(*W)
 def badsets(self,vals):
  E=[0]*self.h;ls=[sum(vals[x] for x in row) for row in self.L]
  for (u,v),x in self.E.items():
   if vals[x]:E[u]|=1<<v;E[v]|=1<<u
  out=[];univ=(1<<self.h)-1
  for S in combinations(range(self.h),self.K+1):
   B=univ^sum(1<<u for u in S)
   if all((E[u]&B).bit_count()+ls[u]>=2 for u in S):out.append(S)
  return out

def solve(F,prefix,timeout=120000,values=()):
 z=ct.CDLL('libz3.so.4');z.Z3_get_full_version.restype=ct.c_char_p
 z.Z3_mk_config.restype=ct.c_void_p;z.Z3_mk_context.argtypes=[ct.c_void_p];z.Z3_mk_context.restype=ct.c_void_p
 z.Z3_eval_smtlib2_string.argtypes=[ct.c_void_p,ct.c_char_p];z.Z3_eval_smtlib2_string.restype=ct.c_char_p
 z.Z3_del_context.argtypes=[ct.c_void_p];z.Z3_del_config.argtypes=[ct.c_void_p]
 cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
 cs=F.finish();path=prefix+'.drat'
 # Direct CNF: sat tactic has no non-Boolean theory reduction.
 opts=f'(set-option :timeout {timeout})(set-option :sat.drat.file "{path}")(set-option :sat.drat.binary false)'
 opts+=''.join(f'(set-option :sat.{k} false)' for k in ('elim_vars','elim_vars_bdd','probing','probing_binary','asymm_branch','ate','scc','scc.tr','subsumption','dyn_sub_res','enable_pre_simplify'))
 opts+='(set-option :sat.simplify.delay 1000000000)'
 if os.getenv('NOMIN')=='1':opts+='(set-option :sat.minimize_lemmas false)(set-option :sat.backtrack.conflicts 4294967295)(set-option :sat.backtrack.scopes 4294967295)(set-option :sat.probing_cache false)'
 if os.getenv('SEED'):opts+='(set-option :sat.random_seed '+os.environ['SEED']+')' 
 def lit(x):return 'v'+str(x) if x>0 else '(not v'+str(-x)+')'
 text=opts+''.join(f'(declare-const v{i} Bool)' for i in range(1,F.n+1))
 text+=''.join('(assert '+('false' if not c else lit(c[0]) if len(c)==1 else '(or '+' '.join(map(lit,c))+')')+')' for c in cs)
 t=time.monotonic();res=z.Z3_eval_smtlib2_string(ctx,(text+'(check-sat-using sat)').encode()).decode().strip();print('SOLVER',z.Z3_get_full_version().decode(),res,'seconds',round(time.monotonic()-t,2),flush=True)
 vals={}
 if res=='sat':
  vals0=z.Z3_eval_smtlib2_string(ctx,('(get-value ('+' '.join('v'+str(x) for x in values)+'))').encode()).decode()
  vals={int(v):y=='true' for v,y in re.findall(r'\(v(\d+) (true|false)\)',vals0)}
 z.Z3_del_context(ctx);return res,vals

if __name__=='__main__':
 K=int(sys.argv[1]);p=tuple(map(int,sys.argv[2].split(',')));prefix=os.path.abspath(sys.argv[3]);swaps=int(sys.argv[4]) if len(sys.argv)>4 else 2;timeout=int(sys.argv[5]) if len(sys.argv)>5 else 120000
 M=Model(K,p,swaps);F=M.F
 for rnd in range(100):
  F.dimacs(prefix+'.cnf');print('MODEL',K,p,'round',rnd,'vars',F.n,'clauses',len(F.cs)+F.n-1,'sets',len(M.Sseen),flush=True)
  res,vals=solve(F,prefix,timeout,list(M.E.values())+[v for l in M.L for v in l]+list(M.M.values()))
  if res=='unsat':print('UNSAT',K,p,'round',rnd,'cnf_sha256',hashlib.sha256(open(prefix+'.cnf','rb').read()).hexdigest(),flush=True);break
  if res!='sat':break
  bad=M.badsets(vals);print('BADSETS',len(bad),flush=True)
  if not bad:print('POTENTIAL',vals,flush=True);break
  for S in bad[:100]:M.add_set(S)
  json.dump(sorted(M.Sseen),open(prefix+'.sets.json','w'))
