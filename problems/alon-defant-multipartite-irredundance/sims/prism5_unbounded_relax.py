# Necessary SAT relaxation for triangular-prism obstruction with arbitrary alphabets.
# All unrepresented labels collapse to one wildcard; projected independence survives,
# and adjacency to distinguished-only test cells is exactly preserved.
import itertools as it, random, time, sys, re, ctypes as C
from prism_partial_sat import setup,bits,indep,z,types
rng=random.Random(149)
def solve(seq,timeout=500):
 ps=[];shape=[]
 for p in seq:
  q=list(p);a=3
  for j in range(3):
   if q[j]<0:q[j]=a;a+=1
  ps.append(tuple(q));shape.append(a)
 perm=sorted(range(5),key=lambda j:(shape[j],ps[j]));shape=tuple(shape[j] for j in perm);ps=[ps[j] for j in perm]
 V,idx,N,sl,full=setup(tuple(a+1 for a in shape));n=len(V)
 M=[idx[(i,)*5] for i in range(3)]+[idx[tuple(p[i] for p in ps)] for i in range(3)];Mm=sum(1<<i for i in M)
 CM=full;pure=full
 for j,a in enumerate(shape):pure&=~sl[j][a]
 for i in M:CM&=~N[i]
 Cids=list(bits(CM));m=len(Cids)
 if not m:return 'noC',None
 F=pure&~CM
 for i in Cids:F&=~N[i]
 if indep(F,N,3) is not None:return 'forced',None
 bad=0
 for j in range(3):
  for k in range(3):
   if j!=k:bad|=pure&~(N[M[j]]|N[M[3+k]])
 bad&=~Mm
 pos=set((N[i]&CM)|((1<<i)&CM) for i in bits(bad))
 if 0 in pos:return 'forced',None
 mins=[]
 for q in sorted(pos,key=int.bit_count):
  if not any((p&q)==p for p in mins):mins.append(q)
 pos=mins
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
  for itn in range(30):
   if ans.startswith('unsat'):return 'unsat',None
   if not ans.startswith('sat'):return 'unknown',None
   model=ev('(get-model)');A=sum(1<<int(i) for i in re.findall(r'\(define-fun x(\d+) \(\) Bool\s+true\)',model))
   assert all(not (N[i]&A) for i in bits(A));assert all(A&q for q in pos)
   H=pure&~A
   for i in bits(A):H&=~N[i]
   assert H&Mm==Mm
   X=indep(H,N,3)
   if X is None:return 'possible',(shape,ps,list(bits(A)),list(bits(H)),M)
   new=set();hs=list(bits(H))
   for i,j,k in it.combinations(hs,3):
    if N[i]&(1<<j|1<<k) or N[j]&(1<<k):continue
    q=((N[i]|N[j]|N[k])|(1<<i|1<<j|1<<k))&CM
    if not q:return 'forced',None
    new.add(q)
   if not new:return 'possible',(shape,ps,list(bits(A)),list(bits(H)),M)
   pos.extend(new);ans=ev('\n'.join(clause(q) for q in new)+'\n(check-sat)')
  return 'unknown',None
 finally:z.Z3_del_context(ctx)
if __name__=='__main__':
 T=types();print('types',len(T),flush=True);rng.shuffle(T);T.sort(key=lambda seq:-sum(x>=0 for p in seq for x in p))
 counts={};start=time.time();limit=int(sys.argv[1]) if len(sys.argv)>1 else len(T);timeout=int(sys.argv[2]) if len(sys.argv)>2 else 500
 for r,seq in enumerate(T[:limit]):
  status,res=solve(seq,timeout)
  if status=='unknown':status,res=solve(seq,max(8000,timeout))
  counts[status]=counts.get(status,0)+1
  if res:print('POSSIBLE',res,'type',seq,flush=True)
  if (r+1)%25==0:print(r+1,counts,'time',round(time.time()-start,1),flush=True)
 print('done',counts,flush=True)
