#!/usr/bin/env python3
"""Translate the exact Boolean SMT-LIB certificate into a Lean bv_decide theorem.
No solver result is imported: Lean reifies the proposition and checks its own LRAT proof.
"""
import re,sys,itertools,argparse,pathlib

def parse(text):
 tok=re.findall(r'\(|\)|[^\s()]+',text);it=iter(tok)
 def one(t):
  if t!='(':return t
  xs=[]
  for x in it:
   if x==')':return xs
   xs.append(one(x))
  raise ValueError('unbalanced')
 return [one(t) for t in it]
def bal(xs,op,unit):
 xs=list(xs)
 if not xs:return unit
 if len(xs)==1:return xs[0]
 k=len(xs)//2
 return '('+bal(xs[:k],op,unit)+' '+op+' '+bal(xs[k:],op,unit)+')'
def lterm(x):
 if isinstance(x,str):return x
 h,*xs=x
 if h=='and':return bal(map(lterm,xs),'&&','true')
 if h=='or':return bal(map(lterm,xs),'||','false')
 if h=='not':return '(!'+lterm(xs[0])+')'
 if h=='=>':return '((!'+lterm(xs[0])+') || '+lterm(xs[1])+')'
 if h=='=':return '('+lterm(xs[0])+' == '+lterm(xs[1])+')'
 if isinstance(h,list) and h[:2]==['_','at-most']:
  k=int(h[2]);ys=[lterm(y) for y in xs];n=len(ys)
  if k<0:return 'false'
  if k>=n:return 'true'
  if k==0:return bal(['(!'+y+')' for y in ys],'&&','true')
  if k==1:return bal(['((!'+u+') || (!'+v+'))' for u,v in itertools.combinations(ys,2)],'&&','true')
  if k==n-1:return bal(['(!'+y+')' for y in ys],'||','false')
  width=n.bit_length();z=f'0#{width}';o=f'1#{width}'
  total=bal([f'(if {y} then {o} else {z})' for y in ys],'+',z)
  return f'(BitVec.ule {total} {k}#{width})'
 raise ValueError(x)
def theorem(text,name='case49',timeout=120):
 decl=[];ass=[]
 for x in parse(text):
  if x[0]=='declare-const':assert x[2]=='Bool';decl.append(x[1])
  elif x[0]=='assert':ass.append(lterm(x[1]))
  elif x[0] in ('check-sat','set-option'):continue
  else:raise ValueError(x)
 return ('theorem '+name+' ('+' '.join(decl)+' : Bool) :\n  '+bal(ass,'&&','true')+' = false := by\n  bv_decide (config := { timeout := '+str(timeout)+' })\n#print axioms '+name+'\n')
def header():return 'import Std.Tactic.BVDecide\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('smt');p.add_argument('output');p.add_argument('--name',default='case49');p.add_argument('--timeout',type=int,default=120);a=p.parse_args();pathlib.Path(a.output).write_text(header()+theorem(pathlib.Path(a.smt).read_text(),a.name,a.timeout))
