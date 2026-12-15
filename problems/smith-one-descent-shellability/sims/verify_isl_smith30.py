#!/usr/bin/env python3
"""Independent exact Presburger emptiness backend for the Smith certificate."""
import ctypes as C,ctypes.util,re
from verify_smith30 import *
import verify_smith30 as V

def parse(s):
 roots=[];stack=[roots]
 for t in re.findall(r'\(|\)|[^\s()]+',s):
  if t=='(':a=[];stack[-1].append(a);stack.append(a)
  elif t==')':stack.pop()
  else:stack[-1].append(t)
 assert len(stack)==1
 return roots

def conv(x,env):
 if isinstance(x,str):
  if x=='true':return '1=1'
  if x=='false':return '1=0'
  return env.get(x,x)
 op,*ys=x;v=[conv(y,env) for y in ys]
 if op=='not':return 'not ('+v[0]+')'
 if op in ('and','or'):return '('+f' {op} '.join(v)+')'
 if op in ('=','>=','<=','>','<'):return '('+v[0]+op+v[1]+')'
 if op=='+':return '('+'+'.join(v)+')'
 if op=='-':return '(-'+v[0]+')' if len(v)==1 else '('+'-'.join(v)+')'
 raise ValueError(x)

def initisl():
 global L
 L=C.CDLL(ctypes.util.find_library('isl') or 'libisl.so.23')
 L.isl_ctx_alloc.restype=C.c_void_p
 L.isl_ctx_free.argtypes=[C.c_void_p]
 L.isl_set_read_from_str.argtypes=[C.c_void_p,C.c_char_p];L.isl_set_read_from_str.restype=C.c_void_p
 L.isl_set_is_empty.argtypes=[C.c_void_p];L.isl_set_is_empty.restype=C.c_int
 L.isl_set_free.argtypes=[C.c_void_p]

def islrun(s):
 ctx=L.isl_ctx_alloc();out=[];states=[([],[],{})]
 try:
  for x in parse(s):
   op,*ys=x;vs,forms,env=states[-1]
   if op in ('set-option','set-logic'):continue
   if op=='push':states.append((vs.copy(),forms.copy(),env.copy()))
   elif op=='pop':states.pop()
   elif op=='declare-const':vs.append(ys[0])
   elif op=='assert':forms.append(conv(ys[0],env))
   elif op=='define-fun':env[ys[0]]=conv(ys[-1],env)
   elif op=='check-sat':
    p='{ ['+','.join(vs)+'] : '+' and '.join('('+f+')' for f in forms)+' }'
    st=L.isl_set_read_from_str(ctx,p.encode());assert st,('parse failure',p)
    empty=L.isl_set_is_empty(st);L.isl_set_free(st);assert empty in (0,1)
    out.append('unsat' if empty else 'sat')
   else:raise ValueError(x)
 finally:L.isl_ctx_free(ctx)
 return '\n'.join(out)

if __name__=='__main__':
 initisl();V.z3run=islrun;V.initz3=lambda:None;V.main()
