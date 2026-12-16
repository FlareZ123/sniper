import ctypes as C,sys,time,itertools,os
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
def tilings(L):
 def rec(A,B,s):
  if s>L:
   da={abs(a-b) for a,b in itertools.combinations(A,2)};db={abs(a-b) for a,b in itertools.combinations(B,2)}
   if not da&db:yield A,B
   return
  c=sum(a+b==s for a in A for b in B)
  if c==1:yield from rec(A,B,s+1)
  elif c==0:
   yield from rec(A+[s],B,s+1);yield from rec(A,B+[s],s+1)
 yield from rec([0,1],[0],2)

def solve(L,LA,LB,case,timeout,extra=False,split=-1):
 # case 0 = m unrepresented, case 1 = m=1+(m-1) with 1 in A, case 2 = unrestricted.
 txt=['(set-option :timeout %d)'%timeout,'(set-option :produce-models true)','(declare-const m Int)','(assert (>= m 15))','(declare-fun S (Int) Bool)','(assert (not (S 0)))','(define-fun ad ((x Int)(y Int)) Int (ite (>= x y) (- x y) (- y x)))','(define-fun compat ((i Int)(j Int)(k Int)(l Int)) Bool (or (and (not (= i k)) (not (S (ad i k)))) (and (not (= j l)) (S (ad j l)))))']
 def dec(n,t):txt.append(f'(declare-const {n} {t})');return n
 def ass(s):txt.append(f'(assert {s})')
 A=[(str(i),'true') for i in LA];B=[(str(i),'true') for i in LB]
 if case==1:B.append(('(- m 1)','true'))
 tail=[]; weights=[]; at1=[]
 w=lambda s:2**s*3**(L-s)
 for s in range(1,L+1):
  for x in range(s+1):
   y=s-x
   for c,i,j in [(f'X{x}_{y}',add('m',str(x)),str(y)),(f'Y{x}_{y}',str(y),add('m',str(x)))]:
    dec(c,'Bool');tail.append((i,j,c));weights.append(f'(ite {c} {w(s)} 0)');
    if s==1:at1.append(c)
 for d in range(L+1):
  if case==0 and d==0:continue
  poss=[(b,a,w(d+a+b)) for a in LA for b in LB if 1<=d+a+b<=L]
  if not poss:continue
  c=dec(f'c{d}','Bool');a=dec(f'a{d}','Int');b=dec(f'b{d}','Int');i=dec(f'i{d}','Int');j=dec(f'j{d}','Int');weight=dec(f'w{d}','Int');ass(imp(c,AND(lt('0',a),lt(a,'m'),lt('0',b),lt(b,'m'),eq(add(a,b),add('m',str(d))),lt(i,'m'),lt(j,'m'),OR(*[AND(eq(i,add(a,str(x))),eq(j,add(b,str(y))),eq(weight,str(v))) for x,y,v in poss]))));A.append((a,c));B.append((b,c));tail.append((i,j,c));weights.append(f'(ite {c} {weight} 0)');
  if d<=1 and any(v==w(1) for x,y,v in poss):at1.append(AND(c,eq(weight,str(w(1)))))
 if extra:
  for d in range(1,L+2):
   a=dec(f'pa{d}','Int');b=dec(f'pb{d}','Int');ass(AND(f'(<= 0 {a})',f'(<= 0 {b})',eq(add(a,b),f'(- m {d})')));A.append((a,'true'));B.append((b,'true'))
 if case in (0,1):
  # For L>=6, lack of a first tail word gives stronger forbidden pattern mass.
  if split>=0:ass(at1[split])
  else:ass(OR(*at1))
 if case==0:
  for a,ca in A:
   for b,cb in B:ass(imp(AND(ca,cb),NOT(eq(add(a,b),'m'))))
 for T,active in [(A,False),(B,True)]:
  for (a,ca),(b,cb) in itertools.combinations(T,2):
   cond=AND(ca,cb,NOT(eq(a,b)));pr=f'(S (ad {a} {b}))';ass(imp(cond,pr if active else NOT(pr)))
 low=[(a,b,AND(ca,cb,lt(add(a,b),'m'))) for a,ca in A for b,cb in B]
 for i,j,c in tail:
  for a,b,ca in low:ass(imp(AND(c,ca),cp(i,j,a,b)))
 for (i,j,c),(k,l,d) in itertools.combinations(tail,2):ass(imp(AND(c,d),AND(OR(NOT(eq(i,k)),NOT(eq(j,l))),cp(i,j,k,l))))
 target=sum(w(s) for s in range(L+1));ass(f'(> (+ '+ ' '.join(weights)+f') {target})')
 prefix='\n'.join(txt)+'\n';name=f'compact{L}_{case}_{sum(1<<a for a in LA)}_{split}'+('_extra' if extra else '')
 Path(name+'.smt2').write_text(prefix+'(check-sat)\n');cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg);t0=time.time();out=z.Z3_eval_smtlib2_string(ctx,(prefix+'(check-sat)').encode()).decode();print('L',L,'A',LA,'B',LB,'case',case,'extra',extra,'split',split,'vars',len(tail),'assertions',len(txt),'result',out.strip(),'seconds',time.time()-t0,flush=True)
 if out.strip()=='sat':
  res=z.Z3_eval_smtlib2_string(ctx,b'(get-model)').decode();Path(name+'.model').write_text(res);print(res[:3000],flush=True)
 z.Z3_del_context(ctx);return out.strip()
if __name__=='__main__':
 L=int(sys.argv[1]);case=int(sys.argv[2]);timeout=int(sys.argv[3]);a=int(sys.argv[4]) if len(sys.argv)>4 else 0;b=int(sys.argv[5]) if len(sys.argv)>5 else 100;extra=len(sys.argv)>6 and sys.argv[6]=='extra';split=int(sys.argv[7]) if len(sys.argv)>7 else -1
 for LA,LB in list(tilings(L))[a:b]:solve(L,LA,LB,case,timeout,extra,split)
