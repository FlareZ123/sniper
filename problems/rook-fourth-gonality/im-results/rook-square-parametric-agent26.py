#!/usr/bin/env python3
"""Rank-bounded QF_LIA obstruction for all square widths n>=nlo.

Requires libz3 (local replay: Z3 4.13.3.0). Run:
  python3 rook-square-parametric-agent26.py R P 18 - 120000
where R is target rank, P active row count, '-' means no upper width bound.
Output includes the exact generated SMT-LIB filename. UNSAT is a certificate
of the rank bound; SAT is only a relaxed obstruction, never a counterexample.
"""
from math import comb,isqrt
import sys,time,itertools,ctypes as C,ctypes.util
lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
def sig(name,ret,*args):
 f=getattr(lib,name);f.restype=ret;f.argtypes=args;return f
cfg=sig('Z3_mk_config',C.c_void_p)
ctx=sig('Z3_mk_context',C.c_void_p,C.c_void_p)
dcfg=sig('Z3_del_config',None,C.c_void_p)
dctx=sig('Z3_del_context',None,C.c_void_p)
run=sig('Z3_eval_smtlib2_string',C.c_char_p,C.c_void_p,C.c_char_p)
def solve(s):
 a=cfg();b=ctx(a);dcfg(a)
 try:return run(b,s.encode()).decode()
 finally:dctx(b)

def tri(t):return t*(t+1)//2
def target(r):
 k=0
 while comb(k+3,3)-1<r:k+=1
 R,s=min((comb(k+3,3)-s*(k+2)+tri(s)-1,s) for s in range(k+2) if comb(k+3,3)-s*(k+2)+tri(s)-1>=r)
 return k,s,R-r+1

def plus(*x):return '(+ '+ ' '.join(map(str,x))+')' if len(x)>1 else str(x[0]) if x else '0'
def prod(a,b):return f'(* {a} {b})'
def minus(a,b):return f'(- {a} {b})'
def eq(a,b):return f'(= {a} {b})'
def ge(a,b):return f'(>= {a} {b})'
def le(a,b):return f'(<= {a} {b})'
def conj(*x):return '(and '+' '.join(x)+')' if x else 'true'
def disj(*x):return '(or '+' '.join(x)+')' if x else 'false'
def ite(c,a,b):return f'(ite {c} {a} {b})'
def neg(x):return f'(not {x})'
def max0(x):return ite(ge(x,0),x,0)
def Bthresh(c):
 t=(isqrt(8*c+1)-1)//2;h=c-tri(t)
 return prod(t-1,'n') if h==0 else plus(prod(t,'n'),h-t-1)

def signatures(T,p,nlo,detailed=False):
 # A terminal selected prefix of j positive cells, discrepancy W, and a
 # containing suffix of length s<2(j-e_j). For coarse loss bounds, minimize
 # the concave capped weight sum by concentrating the negative residuals.
 for j in range(2,2*T+2):
  vmax=min(j-2,T-1)
  if detailed:
   hist=itertools.combinations_with_replacement(range(vmax+1),j)
  else:
   hist=[]
   for W in range(1,(j*nlo+j*j)//(2*nlo)+1):
    V=tri(j-1)-W
    if not 0<=V<=j*vmax:continue
    if vmax:
     q,rem=divmod(V,vmax);vs=[vmax]*q+([rem] if rem else [])+[0]*(j-q-bool(rem))
    else:vs=[0]*j
    assert len(vs)==j and sum(vs)==V
    hist.append(vs)
  for vs in hist:
   W=tri(j-1)-sum(vs)
   if not 1<=W<=(j*nlo+j*j)//(2*nlo):continue
   caps=tuple(tri(l-1)-sum(vs[:l]) for l in range(1,j+1)) if detailed else ()
   if any(Wl>(l*nlo+l*l)//(2*nlo) and Wl>l-1 for l,Wl in enumerate(caps,1)):continue
   for s in range(j,2*j):
    loss=[sum(min(T-v,m) for v in vs)+(s-j)*min(max(T-s+2,0),m) for m in range(1,p)]
    yield j,s,W,loss,caps

def make(r,p,nlo,nhi=None,timeout=120000,sharp=False):
 k,s0,h=target(r);Q=tri(k+4)+2*k+8;lines=['(set-option :timeout %d)'%timeout,'(set-logic QF_LIA)','(declare-const n Int)'];vars=['n']
 def declare(x,ty='Int'):lines.append(f'(declare-const {x} {ty})');vars.append(x);return x
 def assertion(e):lines.append(f'(assert {e})')
 def define(x,e):lines.append(f'(define-fun {x} () Int {e})');return x
 def fun(x,args,e,ty='Int'):lines.append(f'(define-fun {x} ({" ".join(f"({a} Int)" for a in args)}) {ty} {e})');return x
 def rng(x,a,b):assertion(conj(ge(x,a),le(x,b)))
 assertion(ge('n',nlo))
 if nhi is not None:assertion(le('n',nhi))
 assert nlo>=2*p and nlo>=k+7 and h<nlo and Q<=tri(nlo-1)
 assertion(le(prod(p-1-k,'n'),p*(p-1)//2-s0-1))
 # mN(v)=n*v on its bounded integer domain 0<=v<=Q.
 fun('mN',['v'],plus(*(ite(ge('v',j),'n',0) for j in range(1,Q+1))))
 # Inverse thresholds of the exact balanced row score.
 fun('bal',['x'],plus(*(ite(ge('x',Bthresh(j)),1,0) for j in range(1,Q+1))))
 fun('balN',['x'],plus(*(ite(ge('x',Bthresh(j)),'n',0) for j in range(1,Q+1))))
 # F<=unrestricted-slack upper envelope, expressed without division.
 if not sharp:
  fun('Uge',['x','E','f'],disj(le(prod(2,minus('(mN f)','(balN x)')),'E'),*(le(prod(2,'(mN f)'),plus(prod(2*l,plus('x','n')),prod(-l*l,minus('n',1)),'E')) for l in range(0,k+7))), 'Bool')
 else:
  # Stronger upper envelope retaining the exact sum of the complete row.
  # c1 term, plus the endpoint n-1 term when its deficit a<=T+1.
  extra=[]
  for t in range(1,k+3):
   a=minus(prod(t,'n'),'x')
   near=[conj(eq(a,aa),le(prod(2,minus('(mN f)',prod(tri(t+1)-aa,'n'))),plus(prod(-1,'n'),1+2*aa,'E'))) for aa in range(1,t+2)]
   c1=le(prod(2,minus('(mN f)',prod(tri(t),'n'))),plus('n',1,prod(-2,a),'E'))
   extra.append(conj(ge(a,1),le(a,'n'),disj(c1,*near)))
  fun('Uge',['x','E','f'],disj(le(prod(2,minus('(mN f)','(balN x)')),0),*(le(prod(2,'(mN f)'),plus(prod(2*l,plus('x','n')),prod(-l*l,minus('n',1)),'E')) for l in range(0,k+7)),*extra), 'Bool')
 w=[declare('w%d'%i) for i in range(p)];F=[declare('F%d'%i) for i in range(p)];T=[declare('T%d'%i) for i in range(p)];b=[declare('b%d'%i) for i in range(p)];B=[define('B%d'%i,f'(bal {w[i]})') for i in range(p)];br=[declare('br%d'%i,'Bool') for i in range(p-1)]
 for i in range(p):
  rng(w[i],0,plus(prod(k,'n'),-s0-1));rng(F[i],0,tri(k+2)+k+4);rng(T[i],1,k);rng(b[i],0,minus('n',1));assertion(eq(w[i],plus(f'(mN (- {T[i]} 1))',b[i])));assertion(f'(Uge {w[i]} 0 {F[i]})')
  if i<p-1:assertion(disj(conj(br[i],le(w[i],minus('n',1))),conj(neg(br[i]),ge(w[i+1],minus(w[i],'n')))))
 assertion(le(w[-1],minus('n',1)))
 total=define('total',plus(*F));need=define('need',minus(total,r));assertion(ge(need,1))
 dp=[declare(f'dp{i}') for i in range(p+1)];assertion(eq(dp[0],0));assertion(le(dp[-1],minus(need,1)))
 for i in range(p):assertion(ge(dp[i+1],dp[i]))
 # Sort active residuals, keeping the actual cyclic run order separate.
 xs=[]
 for i in range(p):
  x=w[i];new=[]
  for j,y in enumerate(xs):
   new.append(define(f'sort{i}_{j}hi',ite(ge(x,y),x,y)))
   x=define(f'sort{i}_{j}lo',ite(ge(x,y),y,x))
  xs=new+[x]
 zs=[define(f'z{i}',plus(x,prod(i,'n'))) for i,x in enumerate(xs)]
 for i in range(p-1):assertion(le(zs[i],zs[i+1]))
 t=define('tp',minus(prod(k,'n'),zs[-1]));C=2*k*(p-1);assertion(ge(t,-C))
 savings=plus(*(minus(zs[-1],z) for z in zs[:-1]))
 # If tp>=s0+1, the relaxed degree constraint is automatic. Otherwise
 # tp has a finite integer domain, and the degree inequality is linear.
 assertion(disj(ge(t,s0+1),*(conj(eq(t,q),ge(savings,plus(prod(s0-q,'n'),h))) for q in range(-C,s0+1))))
 # Choose one necessary short suffix witness for each actual anomaly.
 for i in range(p):
  if i==p-1:
   assertion(le(F[i],B[i]));continue
  j=declare(f'j{i}');sz=declare(f'sz{i}');W=declare(f'W{i}');S=declare(f'S{i}')
  L=[declare(f'L{i}_{m}') for m in range(1,p-i)]
  inc=[declare(f'I{i}_{u}') for u in range(i+1,p)]
  active=ge(F[i],plus(B[i],1));e=max0(plus(b[i],minus(j,'n')))
  cond=[ge(W,plus(minus(F[i],B[i]),e)),le(sz,minus(prod(2,minus(j,e)),1)),le(sz,'n'),ge(S,0)]
  opts=[]
  for tt in range(2,k+1):
   for jj,ss,ww,ll,caps in signatures(tt,p-i,nlo,sharp or r==20):
    prefix=jj*tt-tri(jj-1)+ww;maxF=prefix+(tri(tt-jj) if jj<=tt else 0)
    capconds=[disj(ge(plus(b[i],l),plus('n',Wl)),ge(plus(prod(2*l,b[i]),prod(-l,'n'),l*l),prod(2*Wl,'n'))) for l,Wl in enumerate(caps,1) if Wl>0]
    # Smax=2n(j-s-W)+2sb-s(n-s).
    opts.append(conj(eq(T[i],tt),eq(j,jj),eq(sz,ss),eq(W,ww),ge(F[i],prefix),le(F[i],maxF),eq(S,plus(prod(2*jj-3*ss-2*ww,'n'),prod(2*ss,b[i]),ss*ss)),*(eq(v,c) for v,c in zip(L,ll)),*capconds))
  cond.append(disj(*opts))
  for a,u in enumerate(range(i+1,p)):
   cross=conj(*(neg(br[v]) for v in range(i,u)))
   ff=plus(F[u],inc[a]);receiver=[ge(inc[a],0),le(inc[a],sz),le(ff,Q),f'(Uge (+ {w[u]} {sz}) {S} {ff})',f'(Uge (+ {w[u]} n) 0 {ff})',ge(plus(*inc[:a+1]),plus(minus(L[a],need),1)),ge(dp[u+1],plus(dp[i],minus(L[a],plus(*inc[:a+1]))))]
   # A zero-remainder receiver reaching its balanced maximum with
   # additive slack < n-1 is constant after modification.
   for tt in range(1,k+3):
    receiver.append(disj(neg(conj(eq(plus(w[u],sz),prod(tt-1,'n')),le(S,minus('n',2)),ge(ff,tri(tt)))),eq(F[u],B[u])))
   cond.append(disj(neg(cross),conj(*receiver)))
  assertion(disj(neg(active),conj(*cond)))
 lines+=['(check-sat)']
 return '\n'.join(lines)+'\n',vars

if __name__=='__main__':
 r=int(sys.argv[1]);p=int(sys.argv[2]);nlo=int(sys.argv[3]) if len(sys.argv)>3 else 18;hi=int(sys.argv[4]) if len(sys.argv)>4 and sys.argv[4]!='-' else None;to=int(sys.argv[5]) if len(sys.argv)>5 else 120000
 sharp=len(sys.argv)>6 and sys.argv[6]=='sharp'
 s,v=make(r,p,nlo,hi,to,sharp)
 filename=f'rook-smt-{r}-{p}-{nlo}'+('-sharp' if sharp else '')+'.smt2'
 open(filename,'w').write(s);t=time.monotonic();a=solve(s)
 print(r,p,nlo,hi,filename,len(s),a.strip(),time.monotonic()-t,flush=True)
 if a.strip()=='sat':
  print(solve(s+'(get-value ('+' '.join(v)+'))\n'),flush=True)
