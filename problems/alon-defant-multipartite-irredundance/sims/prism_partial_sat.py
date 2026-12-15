import itertools as it, random, time, sys, re, ctypes as C, functools
D=5;rng=random.Random(149)
z=C.CDLL('/usr/lib/x86_64-linux-gnu/libz3.so.4')
z.Z3_mk_config.restype=C.c_void_p
z.Z3_del_config.argtypes=[C.c_void_p]
z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
z.Z3_del_context.argtypes=[C.c_void_p]
z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p

def bits(x):
 while x:
  y=x&-x;yield y.bit_length()-1;x^=y
@functools.lru_cache(maxsize=12)
def setup(shape):
 V=list(it.product(*map(range,shape)));n=len(V);full=(1<<n)-1;idx={x:i for i,x in enumerate(V)}
 sl=[[0]*t for t in shape]
 for i,x in enumerate(V):
  b=1<<i
  for j,a in enumerate(x):sl[j][a]|=b
 N=[]
 for x in V:
  q=0
  for j,a in enumerate(x):q|=sl[j][a]
  N.append(full^q)
 return V,idx,N,sl,full

def indep(H,N,k):
 if k==0:return 0
 if H.bit_count()<k:return None
 if k==1:return H&-H
 while H.bit_count()>=k:
  x=H&-H;H^=x;i=x.bit_length()-1;y=indep(H&~N[i],N,k-1)
  if y is not None:return x|y
 return None

def matchings():
 M=[]
 for p in it.product(range(-1,3),repeat=3):
  used=[x for x in p if x>=0]
  if len(set(used))!=len(used) or any(p[i]==i for i in range(3)):continue
  M.append(p)
 return M

def transform(p,g,transpose=False):
 q=[-1]*3
 for j,i in enumerate(p):
  if i>=0:
   if transpose:q[g[i]]=g[j]
   else:q[g[j]]=g[i]
 return tuple(q)

def types():
 M=matchings();types=[];perms=list(it.permutations(range(3)))
 for seq in it.combinations_with_replacement(M,5):
  if any({p[j] for p in seq if p[j]>=0}!=set(range(3))-{j} for j in range(3)):continue
  can=min(tuple(sorted(transform(p,g,tr) for p in seq)) for g in perms for tr in (False,True))
  if seq==can:types.append(seq)
 return types

def solve(seq,extra,timeout=500):
 ps=[];shape=[]
 for p,e in zip(seq,extra):
  q=list(p);a=3
  for j in range(3):
   if q[j]<0:q[j]=a;a+=1
  ps.append(tuple(q));shape.append(a+e)
 perm=sorted(range(5),key=lambda j:(shape[j],ps[j]));shape=tuple(shape[j] for j in perm);ps=[ps[j] for j in perm]
 V,idx,N,sl,full=setup(shape);n=len(V)
 M=[idx[(i,)*5] for i in range(3)]+[idx[tuple(p[i] for p in ps)] for i in range(3)];Mm=sum(1<<i for i in M)
 CM=full
 for i in M:CM&=~N[i]
 Cids=list(bits(CM));m=len(Cids)
 if not m:return 'noC',None
 F=full
 for i in Cids:F&=~N[i]
 F&=~CM
 if indep(F,N,3) is not None:return 'forced',None
 bad=0
 for j in range(3):
  for k in range(3):
   if j!=k:bad|=full&~(N[M[j]]|N[M[3+k]])
 bad&=~(CM|Mm)
 # Domination of bad noncandidates, and maximality in CM.
 pos=set((N[i]&CM)|((1<<i)&CM) for i in bits(bad|CM))
 if 0 in pos:return 'forced',None
 mins=[]
 for q in sorted(pos,key=int.bit_count):
  if not any((p&q)==p for p in mins):mins.append(q)
 pos=mins
 for rep in range(12):
  A=0;Q=CM;H=full
  while Q:
   light=H&bad
   scores=[((N[i]&light).bit_count()*4+(N[i]&Q).bit_count(),i) for i in bits(Q)]
   mx=max(s for s,i in scores);i=rng.choice([i for s,i in scores if s>=mx-(rep%4)])
   A|=1<<i;H&=~N[i];Q=CM&H&~A
  H&=~A
  if indep(H,N,3) is None:return 'sat',(shape,ps,list(bits(A)),list(bits(H)),M)
 cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
 def ev(s):return z.Z3_eval_smtlib2_string(ctx,s.encode()).decode()
 def clause(q):
  ids=list(bits(q));return '(assert '+('x'+str(ids[0]) if len(ids)==1 else '(or '+' '.join('x'+str(i) for i in ids)+')')+')'
 lines=['(set-option :timeout '+str(timeout)+')']+['(declare-const x'+str(i)+' Bool)' for i in Cids]
 for i in Cids:
  for j in bits(N[i]&CM&~((1<<(i+1))-1)):
   lines.append(f'(assert (or (not x{i}) (not x{j})))')
 lines.extend(clause(q) for q in pos)
 try:
  ans=ev('\n'.join(lines)+'\n(check-sat)')
  for itn in range(10):
   if ans.startswith('unsat'):return 'unsat',None
   if not ans.startswith('sat'):return 'unknown',None
   model=ev('(get-model)');A=sum(1<<int(i) for i in re.findall(r'\(define-fun x(\d+) \(\) Bool\s+true\)',model))
   assert all(not (N[i]&A) for i in bits(A));assert all(A&q for q in pos)
   H=full&~A
   for i in bits(A):H&=~N[i]
   assert H&Mm==Mm
   X=indep(H,N,3)
   if X is None:return 'sat',(shape,ps,list(bits(A)),list(bits(H)),M)
   new=set();hs=list(bits(H))
   for i,j,k in it.combinations(hs,3):
    if N[i]&(1<<j|1<<k) or N[j]&(1<<k):continue
    q=(N[i]|N[j]|N[k])&CM
    if not q:return 'forced',None
    new.add(q)
   if not new:return 'sat',(shape,ps,list(bits(A)),list(bits(H)),M)
   pos.extend(new);ans=ev('\n'.join(clause(q) for q in new)+'\n(check-sat)')
  return 'unknown',None
 finally:z.Z3_del_context(ctx)
if __name__=='__main__':
 T=types();print('types',len(T),flush=True)
 rng.shuffle(T);T.sort(key=lambda seq:-sum(x>=0 for p in seq for x in p))
 counts={};start=time.time();limit=int(sys.argv[1]) if len(sys.argv)>1 else len(T);timeout=int(sys.argv[2]) if len(sys.argv)>2 else 500;extra_mode=int(sys.argv[3]) if len(sys.argv)>3 else 0
 for r,seq in enumerate(T[:limit]):
  extra=(0,)*5 if extra_mode==0 else tuple(int(j==extra_mode-1) for j in range(5))
  status,res=solve(seq,extra,timeout);counts[status]=counts.get(status,0)+1
  if res:
   print('FOUND',res,'type',seq,'extra',extra,flush=True);break
  if (r+1)%25==0:print(r+1,counts,'time',round(time.time()-start,1),flush=True)
 print('done',counts,flush=True)
