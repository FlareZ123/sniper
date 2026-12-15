#!/usr/bin/env python3
"""Exact finite and symbolic shifted-tail UD compatibility queries.
Adapted from A57's unbounded-m first-deficit forms. SAT symbolic = candidate
only; UNSAT excludes all literal UD tails of the specified counts.
"""
import ctypes as C,itertools,sys,time
from pathlib import Path
z=C.CDLL('libz3.so.4')
z.Z3_mk_config.restype=C.c_void_p
z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
z.Z3_del_context.argtypes=[C.c_void_p];z.Z3_del_config.argtypes=[C.c_void_p]
z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p
def AND(*v):return '(and '+' '.join(v)+')' if v else 'true'
def OR(*v):return '(or '+' '.join(v)+')' if v else 'false'
def eq(a,b):return f'(= {a} {b})'
def add(a,b):return f'(+ {a} {b})'
def lt(a,b):return f'(< {a} {b})'
def NOT(a):return f'(not {a})'
def imp(a,b):return f'(=> {a} {b})'
def cp(i,j,k,l):return f'(compat {i} {j} {k} {l})'
def count(cs):return '(+ 0 '+' '.join(f'(ite {c} 1 0)' for c in cs)+')'
def init(timeout):
 return ['(set-option :timeout %d)'%timeout,'(set-option :produce-models true)',
 '(declare-fun S (Int) Bool)','(assert (not (S 0)))',
 '(define-fun ad ((x Int)(y Int)) Int (ite (>= x y) (- x y) (- y x)))',
 '(define-fun compat ((i Int)(j Int)(k Int)(l Int)) Bool (or (and (not (= i k)) (not (S (ad i k)))) (and (not (= j l)) (S (ad j l)))))']
def run(txt,name,modelvars):
 prefix='\n'.join(txt)+'\n';cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg);t0=time.time()
 out=z.Z3_eval_smtlib2_string(ctx,(prefix+'(check-sat)').encode()).decode().strip()
 print(name,out,'seconds',round(time.time()-t0,3),'assertions',len(txt),flush=True)
 if out=='sat':
  res=z.Z3_eval_smtlib2_string(ctx,('(get-value ('+' '.join(modelvars)+'))').encode()).decode()
  print(res[:8000],flush=True)
 z.Z3_del_context(ctx);return out
def fixed(m,prof,timeout):
 L=len(prof)-1;txt=init(timeout);tail=[]
 def ass(s):txt.append(f'(assert {s})')
 for s in range(m+L+1):
  cs=[]
  for i in range(s+1):
   j=s-i;c=f'x{i}_{j}'
   txt.append(f'(declare-const {c} Bool)');cs.append(c);tail.append((i,j,s,c))
  ass(eq(count(cs),1 if s<m else prof[s-m]))
 for (i,j,s,c),(u,v,t,d) in itertools.combinations(tail,2):
  ass(imp(AND(c,d),cp(i,j,u,v)))
 # reverse orientation wlog S(1) false
 ass(NOT('(S 1)'))
 return run(txt,f'm={m},prof={prof}',[v[3] for v in tail])
def symbolic(prof,timeout,extra=True):
 L=len(prof)-1;txt=init(timeout)
 txt+=['(declare-const m Int)',f'(assert (> m {L}))']
 def dec(n,t):txt.append(f'(declare-const {n} {t})');return n
 def ass(s):txt.append(f'(assert {s})')
 A=[(str(i),dec(f'A{i}','Bool')) for i in range(L+1)]
 B=[(str(i),dec(f'B{i}','Bool')) for i in range(L+1)]
 ass('A0');ass('B0');ass('A1')
 for s in range(L+1):ass(eq(count([f'(and A{i} B{s-i})' for i in range(s+1)]),'1'))
 old=[]
 for d in range(L+1):
  c=dec(f'c{d}','Bool');a=dec(f'a{d}','Int');b=dec(f'b{d}','Int')
  ass(imp(c,AND(lt('0',a),lt(a,'m'),lt('0',b),lt(b,'m'),eq(add(a,b),add('m',str(d))))))
  A.append((a,c));B.append((b,c));old.append((c,a,b))
 if extra:
  for d in range(1,L+2):
   a=dec(f'pa{d}','Int');b=dec(f'pb{d}','Int')
   ass(AND(f'(<= 0 {a})',f'(<= 0 {b})',eq(add(a,b),f'(- m {d})')))
   A.append((a,'true'));B.append((b,'true'))
 # Every active low axis within [0,L] must agree with the corresponding flag.
 for T,active in [(A,False),(B,True)]:
  for a,ca in T:
   for i in range(L+1):
    ass(imp(AND(ca,eq(a,i)),T[i][1]))
  for (a,ca),(b,cb) in itertools.combinations(T,2):
   cond=AND(ca,cb,NOT(eq(a,b)));pr=f'(S (ad {a} {b}))'
   ass(imp(cond,pr if active else NOT(pr)))
 low=[(a,b,AND(ca,cb,lt(add(a,b),'m'))) for a,ca in A for b,cb in B]
 tail=[]
 def candidate(name,i,j,s,cond='true'):
  c=dec(name,'Bool');ass(imp(c,cond));tail.append((i,j,s,c))
 for s in range(1,L+1):
  for x in range(s+1):
   y=s-x
   candidate(f'X{x}_{y}',add('m',str(x)),str(y),s)
   candidate(f'Y{x}_{y}',str(y),add('m',str(x)),s)
 for d,(c,a,b) in enumerate(old):
  for s in range(L-d+1):
   if d+s==0:continue
   for t in range(s+1):
    u=s-t;i=add(a,str(t));j=add(b,str(u))
    candidate(f'O{d}_{t}_{u}',i,j,d+s,AND(c,f'B{t}',f'A{u}',lt(i,'m'),lt(j,'m')))
 for i,j,s,c in tail:
  for a,b,ca in low:ass(imp(AND(c,ca),cp(i,j,a,b)))
 for (i,j,s,c),(k,l,t,d) in itertools.combinations(tail,2):
  ass(imp(AND(c,d),AND(OR(NOT(eq(i,k)),NOT(eq(j,l))),cp(i,j,k,l))))
 for s in range(1,L+1):ass(eq(count([c for i,j,t,c in tail if t==s]),prof[s]))
 return run(txt,f'symbolic m>{L} prof={prof}', ['m']+[c for _,c in A[:L+1]]+[c for _,c in B[:L+1]]+[v for triple in old for v in triple]+[c for i,j,s,c in tail])
if __name__=='__main__':
 prof=list(map(int,sys.argv[1].split(','))) if len(sys.argv)>1 else [0,2,1,2]
 timeout=int(sys.argv[2]) if len(sys.argv)>2 else 120000
 results=[fixed(m,prof,timeout) for m in range(len(prof))]
 results.append(symbolic(prof,timeout))
 if any(x!='unsat' for x in results):sys.exit(1)
 print('CERTIFIED_LITERAL_EXCLUSION',prof,len(results),'UNSAT cases',flush=True)
