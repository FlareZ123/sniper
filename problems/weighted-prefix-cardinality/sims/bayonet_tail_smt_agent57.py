import ctypes as C,sys,time,itertools
from pathlib import Path
z=C.CDLL('libz3.so.4');z.Z3_mk_config.restype=C.c_void_p;z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p;z.Z3_del_context.argtypes=[C.c_void_p];z.Z3_del_config.argtypes=[C.c_void_p];z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z.Z3_eval_smtlib2_string.restype=C.c_char_p

def AND(*v):return '(and '+' '.join(v)+')' if v else 'true'
def OR(*v):return '(or '+' '.join(v)+')' if v else 'false'
def eq(a,b):return f'(= {a} {b})'
def add(a,b):return f'(+ {a} {b})'
def lt(a,b):return f'(< {a} {b})'
def NOT(a):return f'(not {a})'
def imp(a,b):return f'(=> {a} {b})'
def cp(i,j,k,l):return f'(compat {i} {j} {k} {l})'

def solve(L,timeout,extra=False):
 txt=['(set-option :timeout %d)'%timeout,'(set-option :produce-models true)','(declare-const m Int)',f'(assert (> m {L}))','(declare-fun S (Int) Bool)','(assert (not (S 0)))','(define-fun ad ((x Int)(y Int)) Int (ite (>= x y) (- x y) (- y x)))','(define-fun compat ((i Int)(j Int)(k Int)(l Int)) Bool (or (and (not (= i k)) (not (S (ad i k)))) (and (not (= j l)) (S (ad j l)))))']
 def dec(n,t):txt.append(f'(declare-const {n} {t})');return n
 def ass(s):txt.append(f'(assert {s})')
 A=[(str(i),dec(f'A{i}','Bool')) for i in range(L+1)];B=[(str(i),dec(f'B{i}','Bool')) for i in range(L+1)]
 ass('A0');ass('B0');ass('A1')
 for s in range(L+1):ass(eq('(+ '+' '.join(f'(ite (and A{i} B{s-i}) 1 0)' for i in range(s+1))+')','1'))
 old=[]
 for d in range(L+1):
  c=dec(f'c{d}','Bool');a=dec(f'a{d}','Int');b=dec(f'b{d}','Int');ass(imp(c,AND(lt('0',a),lt(a,'m'),lt('0',b),lt(b,'m'),eq(add(a,b),add('m',str(d))))));A.append((a,c));B.append((b,c));old.append((c,a,b))
 if extra:
  # complete representations of the last L+1 low sums, including any needed axes
  for d in range(1,L+2):
   a=dec(f'pa{d}','Int');b=dec(f'pb{d}','Int');ass(AND(f'(<= 0 {a})',f'(<= 0 {b})',eq(add(a,b),f'(- m {d})')));A.append((a,'true'));B.append((b,'true'))
 for T,active in [(A,False),(B,True)]:
  for (a,ca),(b,cb) in itertools.combinations(T,2):
   cond=AND(ca,cb,NOT(eq(a,b)));pr=f'(S (ad {a} {b}))';ass(imp(cond,pr if active else NOT(pr)))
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
    u=s-t;i=add(a,str(t));j=add(b,str(u));candidate(f'O{d}_{t}_{u}',i,j,d+s,AND(c,f'B{t}',f'A{u}',lt(i,'m'),lt(j,'m')))
 for i,j,s,c in tail:
  for a,b,ca in low:ass(imp(AND(c,ca),cp(i,j,a,b)))
 for (i,j,s,c),(k,l,t,d) in itertools.combinations(tail,2):ass(imp(AND(c,d),AND(OR(NOT(eq(i,k)),NOT(eq(j,l))),cp(i,j,k,l))))
 weight=lambda s:2**s*3**(L-s)
 target=sum(weight(s) for s in range(L+1));ass(f'(> (+ '+ ' '.join(f'(ite {c} {weight(s)} 0)' for i,j,s,c in tail)+f') {target})')
 prefix='\n'.join(txt)+'\n';file=f'abstract{L}'+('_extra' if extra else '')+'.smt2';Path(file).write_text(prefix+'(check-sat)\n');cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg);t0=time.time();out=z.Z3_eval_smtlib2_string(ctx,(prefix+'(check-sat)').encode()).decode();print('L',L,'extra',extra,'vars',len(tail),'assertions',len(txt),'result',out.strip(),'seconds',time.time()-t0,flush=True)
 if out.strip()=='sat':
  query='(get-value (m '+' '.join([c for _,c in A[:L+1]]+[c for _,c in B[:L+1]]+[v for triple in old for v in triple]+[c for i,j,s,c in tail])+'))';res=z.Z3_eval_smtlib2_string(ctx,query.encode()).decode();Path(file+'.model').write_text(res);print(res[:5000],flush=True)
 z.Z3_del_context(ctx)
if __name__=='__main__':
 for L in range(int(sys.argv[1]),int(sys.argv[2])+1):solve(L,int(sys.argv[3]),len(sys.argv)>4 and sys.argv[4]=='extra')
