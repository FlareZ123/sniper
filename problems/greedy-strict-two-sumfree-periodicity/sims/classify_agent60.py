"""Exact least periods and onsets, no search for repeating prefixes."""
from minimal_periods_agent60 import *
for n,ret,types in [('isl_set_count_val',P,[P]),('isl_val_to_str',P,[P]),('isl_val_free',P,[P])]:
 fn=getattr(lib,n);fn.restype=ret;fn.argtypes=types

def count(S):
 val=need(lib.isl_set_count_val(S));v=int(C.string_at(need(lib.isl_val_to_str(val))).decode());lib.isl_val_free(val);free(S);return v

def nonempty(z):
 s=read([z]);e=lib.isl_set_is_empty(s);free(s)
 if e not in (0,1):raise RuntimeError('set emptiness failure')
 return e==0

def variable_case(f,g):
 h,y=divmod(g,2*f)
 for name,domain,Mq,Mr,rows in cases():
  if name=='close':
   if h!=0:continue
   x=g-f
  elif name in ('odd center','odd center -1','3f-1','near center'):x=f-y
  elif name in ('even multiple','even+1','far negative','odd midpoint','f3 midpoint'):x=y
  elif name.startswith('positive '):x=y-f
  else:raise ValueError(name)
  if name=='odd center' and x!=0 or name in ('odd center -1','3f-1') and x!=1:continue
  dom=AND(domain,f'h={h}',f'f={f}',f'x={x}')
  if nonempty(dom):return name,dom,Mq,Mr,rows,h,x
 return None

def gap_formula(name,h,f,x):
 if name=='close':return f
 if name=='3f-1':return 2*f+2
 if name=='odd center':return (h+1)*f+2*h
 if name=='odd center -1':return (h+1)*f+2*h-1
 if name=='even multiple':return h*(f+1)
 if name=='even+1':return h*(f+2)
 if name=='far negative':return h*(f+x+1)
 if 'midpoint' in name:return x
 if name=='near center':return (h+1)*f+(h-1)*x+2*h
 if name.startswith('positive h1 '):return 2*f+2
 if name.startswith('positive broad '):return (h+1)*f+2-h
 if name.startswith('positive '):return (h+1)*f-(h-1)*x+2*h
 raise ValueError(name)

def classify(f,g):
 """Returns (least numeric period, first characteristic index, least gap period, number of discarded initial gaps)."""
 if not 0<f<g:raise ValueError('positive seeds f<g required')
 if f==1 and g%2:return (2,0 if g==3 else g-1,1,0 if g==3 else 1)
 for F,G,p,t in EXCEPTIONS:
  if (f,g)==(F,G):
   S=greedy(f,g,t+p);return p,t,sum(S[t:t+p]),sum(S[:t])
 for args,target in zip(CASES,FIXED):
  name,F,G,D,A,B,H,J=args
  if f!=F or (g-D)%G:continue
  h=(g-D)//G
  if h<H:continue
  j,a,b,ka,kb,qa,qb=target;m=A*h+B
  return m,j*m+a*h+b+1,ka*h+kb,qa*h+qb
 v=variable_case(f,g)
 if v is None:raise AssertionError(('uncovered',f,g))
 name,dom,Mq,Mr,rows,h,x=v
 env={'h':h,'f':f,'x':x};E=lambda s:int(eval(s,{'__builtins__':{}},env)) # all strings are fixed internal affine expressions
 m=(Mq[0]*h+Mq[1])*f+E(Mr)
 ls=[(E(j),E(q),E(r)) for cond,j,q,r in last_rows(name) if nonempty(AND(dom,cond))]
 assert len(ls)==1,(name,f,g,ls)
 j,q,r=ls[0];L=j*m+q*f+r;carry,r=divmod(r,f);q+=carry
 p0=2*f if 'midpoint' in name else m
 Q=0
 for p in (0,1):
  z=OR(f'j<{j}',AND(f'j={j}',OR(f'2*u+{p}<{q}',AND(f'2*u+{p}={q}',f'r<={r}'))))
  Q+=count(rows_to_set(rows,AND(dom,'j>=0',mod_dom(p,Mq,Mr),z),p))
 return p0,L+1,gap_formula(name,h,f,x),Q

if __name__=='__main__':
 import sys
 if len(sys.argv)!=3:raise SystemExit('usage: classify_agent60.py f g')
 print(classify(*map(int,sys.argv[1:])))
 lib.isl_ctx_free(ctx)
