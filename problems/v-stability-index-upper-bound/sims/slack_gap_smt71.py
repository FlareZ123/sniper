import ctypes as C,sys,time,os
from ctypes.util import find_library
z3=C.CDLL(os.environ.get('Z3_LIBRARY',find_library('z3') or 'libz3.so.4'))
z3.Z3_mk_config.restype=C.c_void_p
z3.Z3_mk_context.argtypes=[C.c_void_p];z3.Z3_mk_context.restype=C.c_void_p
z3.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];z3.Z3_eval_smtlib2_string.restype=C.c_char_p
z3.Z3_del_context.argtypes=[C.c_void_p];z3.Z3_del_config.argtypes=[C.c_void_p]

def Z(n):return str(n) if n>=0 else f'(- {-n})'
lines=['(set-option :timeout 15000)','(set-option :produce-models true)','(set-option :produce-proofs true)','(set-logic QF_LIA)']
vars=[]
def var(x):vars.append(x);lines.append(f'(declare-const {x} Int)');return x
def ass(x):lines.append(f'(assert {x})')
def eq(a,b):ass(f'(= {a} {b})')
def bounds(x,lo,hi):ass(f'(and (<= {lo} {x}) (<= {x} {hi}))')
J=var('J');E=var('E');A=var('A');B=var('B');c=var('C');i=var('i');t=var('t')
ass('(>= J 125)');
if len(sys.argv)>3: eq(J,sys.argv[3])
# Bound E by target affine, default 49j+0. Also known all-power bound.
coef=int(sys.argv[1]) if len(sys.argv)>1 else 49;const=int(sys.argv[2]) if len(sys.argv)>2 else 15
ass(f'(<= E (+ (* {coef} J) {Z(const)}))')
ass('(>= E (+ (* 43 J) 3))')
lines.append('(define-fun m () Int (+ (* 80 J) 7))');lines.append('(define-fun d () Int (+ (* 160 J) 14))')
ass('(< (+ E 1) m)')
for x in [A,B]:bounds(x,1,'(div (+ E 1) 2)')
for x in [c,i,t]:bounds(x,0,'(- m 1)')
for l in range(6):
 a=var(f'a{l}');b=var(f'b{l}')
 if l==1:eq(a,0)
 else:bounds(a,1,'(div (+ E 1) 2)')
 if l==3:eq(b,0)
 else:bounds(b,1,'(div (+ E 1) 2)')
 if l==0:eq(a,A)
 if l==2:eq(b,B)
 w=[var(f'w{l}_{h}') for h in range(6)]
 for h,x in enumerate(w):
  if h==l:eq(x,'(- 1)')
  else:bounds(x,0,E)
 eq(w[1],f'(- (* 2 {a}) 1)');eq(w[3],f'(- (* 2 {b}) 1)')
 eq(f'(+ {" ".join(w)})','(- E 1)')
 for g,delta,den,lo,hi in [(1,f'(- (* 32 (- A {a})) 1)','d',-6,6),(3,f'(- (* 10 (- B {b})) 1)','d',-2,2),(5,f'(+ C {a} (* 7 {b}))','m',-5,0)]:
  z=var(f'z{g}_{l}');v=w[g-1]
  # fixed wrap value in every branch, no variable multiplication.
  ass('(or '+' '.join(f'(and (= {z} {Z(k)}) (= {v} (+ {delta} (* {Z(k)} {den}))))' for k in range(lo,hi+1))+')')
 if l in (1,4,5):ass(f'(or (<= {w[0]} 31) (= {a} i))')
 if l in (3,4,5):ass(f'(or (<= {w[2]} 9) (= {b} t))')
# V/source-shared quotient invariants cannot both be constant. Derived repair argument.
ass('(or '+' '.join(f'(not (= z3_{l} z3_0)) (not (= z5_{l} z5_0))' for l in range(1,6))+')')
# Symmetric U-source, shared6 invariants: z6=-2z1-2z3-z5.
ass('(or '+' '.join(f'(not (= z1_{l} z1_0)) (not (= (+ (* 2 z1_{l}) (* 2 z3_{l}) z5_{l}) (+ (* 2 z1_0) (* 2 z3_0) z5_0)))' for l in range(1,6))+')')
lines.append('(check-sat)')
# eval get-value separately to avoid model not available error
cfg=z3.Z3_mk_config();ctx=z3.Z3_mk_context(cfg);z3.Z3_del_config(cfg)
s='\n'.join(lines)+'\n';open('slack_check.smt2','w').write(s)
t0=time.time();out=z3.Z3_eval_smtlib2_string(ctx,s.encode()).decode();print('time',time.time()-t0,out,flush=True)
if out.strip()=='unsat':
 out=z3.Z3_eval_smtlib2_string(ctx,b'(get-proof)').decode();open('slack_unsat_proof.txt','w').write(out);print('proof length',len(out))
if out.strip()=='sat':
 out=z3.Z3_eval_smtlib2_string(ctx,('(get-value ('+' '.join(vars)+'))').encode()).decode();print(out)
z3.Z3_del_context(ctx)
