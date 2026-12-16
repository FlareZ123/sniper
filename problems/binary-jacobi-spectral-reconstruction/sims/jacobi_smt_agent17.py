#!/usr/bin/env python3
"""Exact QF_LIA encoding of weight-four Jacobi collisions; solve via system libz3."""
from collections import Counter
from itertools import combinations, permutations
import ctypes as C, ctypes.util, argparse,time
N=11; ZERO=(0,)*N; SHIFT=lambda i:(0,)*10+(i,); V=list('abcdefghij')
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(p,q):
 c=Counter()
 for a,v in p.items():
  for b,w in q.items():c[add(a,b)]+=v*w
 return {a:v for a,v in c.items() if v}
def terms(off,j):
 out=Counter()
 for cuts in combinations(range(1,5),j):
  p={ZERO:1}
  for a,b in zip((0,)+cuts,cuts+(5,)):
   v=tuple(int(off+a<=i<off+b) for i in range(N));p=mul(p,{ZERO:1,v:-1})
  out.update(p)
 return {a:v for a,v in out.items() if v}
def pol(off,j):
 p=Counter(mul(terms(off,j),{SHIFT(0):1,SHIFT(1):-2,SHIFT(2):1}));p.update(mul(terms(off,j+2),{SHIFT(1):1}));return p
def normalize(a):
 t=a[9];return tuple(a[k]+t if k<5 else a[k]-t if k<10 else a[k] for k in range(N))
def difference(j):
 p=pol(0,j);p.subtract(pol(5,j));q=Counter()
 for a,v in p.items():q[normalize(a)]+=v
 return {a:v for a,v in q.items() if v}
def num(x):return str(x) if x>=0 else f'(- {-x})'
def expr(a):
 xs=[(v if c==1 else f'(* {num(c)} {v})') for c,v in zip(a,V) if c]
 if a[-1]:xs.append(num(a[-1]))
 return '0' if not xs else xs[0] if len(xs)==1 else '(+ '+' '.join(xs)+')'
def ands(xs):return '(and '+' '.join(xs)+')' if xs else 'true'
def ors(xs):return '(or '+' '.join(xs)+')' if xs else 'false'
def eq(a,b):return f'(= {a} {b})'
def lexlt(xs,ys):return ors([ands([eq(x,y) for x,y in zip(xs[:k],ys[:k])]+[f'(< {xs[k]} {ys[k]})']) for k in range(len(xs))])
def lexle(xs,ys):return f'(or {lexlt(xs,ys)} {ands([eq(x,y) for x,y in zip(xs,ys)])})'
def equal_mult(xs,ys):return ors([ands([eq(x,y) for x,y in zip(xs,pp)]) for pp in permutations(ys)])
def definitely_unequal(a,b):
 diff=tuple(x-y for x,y in zip(a,b));rel=(1,)*5+(-1,)*5+(0,)
 for t in range(-3,4):
  v=tuple(x+t*y for x,y in zip(diff,rel)); const=v[-1];co=v[:-1]
  if all(x>=0 for x in co) and const+sum(co)>0:return True
  if all(x<=0 for x in co) and const+sum(co)<0:return True
 return False
def gen(timeout,mode='counts',case='all',exclude_family=True):
 out=['(set-logic QF_LIA)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
 out.extend(f'(declare-const {x} Int)' for x in V);out.extend(f'(assert (>= {x} 1))' for x in V)
 out.append('(assert (= (+ a b c d e) (+ f g h i j)))');out.append('(assert '+lexle(V[:5],V[:5][::-1])+')');out.append('(assert '+lexle(V[5:],V[5:][::-1])+')');out.append('(assert '+lexlt(V[:5],V[5:])+')')
 same=ands([equal_mult(['a','e'],['f','j']),equal_mult(['b','c','d'],['g','h','i'])]);out.append('(assert (not '+same+'))')
 if exclude_family:
  fam=ands([eq('a','1'),eq('f','1'),eq('b','g'),eq('c','1'),eq('d','(+ (* 2 b) 1)'),eq('e','(+ b 2)'),eq('h','(+ b 1)'),eq('i','1'),eq('j','(+ (* 2 b) 2)')]);ex=ands([eq(x,str(v)) for x,v in zip(V,[1,1,2,2,4,1,3,3,1,2])]);out.append('(assert (not (or '+fam+' '+ex+')))')
 if case=='min2':out.extend(f'(assert (>= {x} 2))' for x in V)
 elif case=='min1':out.append('(assert '+ors([eq(x,'1') for x in V])+')')
 elif case.startswith('ones'):
  mask=int(case[4:]);out.extend(f'(assert {eq(x,"1") if mask>>k&1 else "(>= "+x+" 2)"})' for k,x in enumerate(V))
 for j in [1,2]:
  p=difference(j);forms=list(p);names=[f'p{j}_{k}' for k in range(len(forms))];print('parity',j,'forms',len(forms),flush=True)
  for n,a in zip(names,forms):out.append(f'(define-fun {n} () Int {expr(a)})')
  if mode=='counts':
   for k,a in enumerate(forms):
    cs=[f'(ite (= {names[k]} {names[l]}) {num(p[b])} 0)' for l,b in enumerate(forms) if l!=k and not definitely_unequal(a,b)]
    out.append(f'(assert (= (+ {num(p[a])} '+ ' '.join(cs)+') 0))' if cs else '(assert false)')
  elif mode=='energy':
   xs=[];constant=sum(v*v for v in p.values())
   for k,a in enumerate(forms):
    for l in range(k):
     b=forms[l]
     if not definitely_unequal(a,b):xs.append(f'(ite (= {names[k]} {names[l]}) {num(2*p[a]*p[b])} 0)')
   out.append(f'(assert (= (+ {constant} '+' '.join(xs)+') 0))')
  else:raise ValueError(mode)
 out+=['(check-sat)','(get-model)','(get-info :reason-unknown)'];return '\n'.join(out)+'\n'
def solve(s):
 lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4');lib.Z3_mk_config.restype=C.c_void_p;lib.Z3_mk_context.argtypes=[C.c_void_p];lib.Z3_mk_context.restype=C.c_void_p;lib.Z3_del_config.argtypes=[C.c_void_p];lib.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];lib.Z3_eval_smtlib2_string.restype=C.c_char_p;lib.Z3_del_context.argtypes=[C.c_void_p]
 Handler=C.CFUNCTYPE(None,C.c_void_p,C.c_int);handler=Handler(lambda ctx,err:None);lib.Z3_set_error_handler.argtypes=[C.c_void_p,Handler];cfg=lib.Z3_mk_config();ctx=lib.Z3_mk_context(cfg);lib.Z3_del_config(cfg);lib.Z3_set_error_handler(ctx,handler)
 try:return lib.Z3_eval_smtlib2_string(ctx,s.encode()).decode()
 finally:lib.Z3_del_context(ctx)
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--timeout',type=int,default=300000);ap.add_argument('--mode',choices=['counts','energy'],default='counts');ap.add_argument('--case',default='all');ap.add_argument('--out');ap.add_argument('--include-family',action='store_true');ap.add_argument('--generate-only',action='store_true');args=ap.parse_args();s=gen(args.timeout,args.mode,args.case,not args.include_family)
 if args.out:open(args.out,'w').write(s)
 print('SMT bytes',len(s),'case',args.case,flush=True)
 if not args.generate_only:
  t=time.monotonic();print(solve(s),flush=True);print('elapsed',time.monotonic()-t,flush=True)
