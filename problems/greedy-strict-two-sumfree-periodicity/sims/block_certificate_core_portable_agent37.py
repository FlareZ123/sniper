#!/usr/bin/env python3
"""Exact Presburger proof of explicit greedy strict 2-sumfree families.
Requires Python 3 and system libisl (tested libisl.so.23)."""
import ctypes as C, ctypes.util, sys
P=C.c_void_p
lib=C.CDLL(ctypes.util.find_library('isl'))
for n,ret,types in [('isl_ctx_alloc',P,[]),('isl_set_read_from_str',P,[P,C.c_char_p]),('isl_map_read_from_str',P,[P,C.c_char_p]),('isl_set_union',P,[P,P]),('isl_set_intersect',P,[P,P]),('isl_set_subtract',P,[P,P]),('isl_set_coalesce',P,[P]),('isl_set_is_empty',C.c_int,[P]),('isl_set_copy',P,[P]),('isl_set_to_str',P,[P]),('isl_set_free',P,[P]),('isl_ctx_free',None,[P]),('isl_set_n_basic_set',C.c_int,[P]),('isl_set_flat_product',P,[P,P]),('isl_set_apply',P,[P,P]),('isl_set_is_equal',C.c_int,[P,P])]:
 fn=getattr(lib,n);fn.restype=ret;fn.argtypes=types
ctx=lib.isl_ctx_alloc()
def need(p):
 if not p:raise RuntimeError('libisl returned NULL')
 return p
def AND(*v):return ' and '.join('('+x+')' for x in v)
def OR(*v):return ' or '.join('('+x+')' for x in v)
def read(clauses):return need(lib.isl_set_read_from_str(ctx,('[h,f,x] -> { '+'; '.join('[j,u,r] : '+z for z in clauses)+' }').encode()))
def mread(clauses):return need(lib.isl_map_read_from_str(ctx,('[h,f,x] -> { '+'; '.join(clauses)+' }').encode()))
def co(p):return need(lib.isl_set_coalesce(need(p)))
def copy(p):return need(lib.isl_set_copy(p))
def free(*ps):
 for p in ps:lib.isl_set_free(p)
def empty(p,label):
 e=lib.isl_set_is_empty(p)
 if e!=1:
  if e==0:print(C.string_at(lib.isl_set_to_str(p)).decode()[:2000],flush=True)
  raise AssertionError((label,e))
def mod_dom(p,Mq,Mr):
 q=f'2*u+{p}';m=f'{Mq[0]}*h+{Mq[1]}'
 return AND('u>=0','0<=r<f',OR(f'{q}<{m}',AND(f'{q}={m}',f'r<({Mr})')))
def rows_to_set(rows,common,p):
 # Every declared raw column lies strictly between -4f and 5f.
 # Thus carry t in [-4,4] is complete. i is an existential row index.
 C0=[]
 for q,lo,hi,cond in rows:
  for t in range(-4,5):
   z=AND(f'2*u+{p}=({q})+{t}',f'({lo})<=v<=({hi})',f'r=v+{-t}*f',cond)
   C0.append(AND(common,f'exists (i,v : {z})'))
 return co(read(C0))
def certify(name,domain,Mq,Mr,gq,gr,rows):
 assert Mq[0]%2==0
 # Mq*f+Mr is normalized, with positive Mq and 0<=Mr<f.
 # Domain strings must imply f>0 and normalized modulus and seed digits.
 common=[AND(domain,'j>=0',mod_dom(p,Mq,Mr)) for p in (0,1)]
 S=[rows_to_set(rows,common[p],p) for p in (0,1)]
 D=[]
 for p in (0,1):
  q=f'2*u+{p}';after=OR('j>=1',AND('j=0',OR(f'{q}>({gq})',AND(f'{q}=({gq})',f'r>({gr})'))))
  D.append(read([AND(common[p],after)]))
  E=read([AND(common[p],'j=0',OR(AND(f'{q}=1','r=0'),AND(f'{q}=({gq})',f'r=({gr})')))])
  before=need(lib.isl_set_subtract(copy(S[p]),copy(D[p])))
  if lib.isl_set_is_equal(before,E)!=1:raise AssertionError((name,p,'seeds'))
  free(before,E)
 T=[None,None]
 for p1 in (0,1):
  for p2 in range(p1,2):
   product=need(lib.isl_set_flat_product(copy(S[p1]),copy(S[p2])))
   distinct='1=1' if p1!=p2 else OR('j1<j2',AND('j1=j2','u1<u2'),AND('j1=j2','u1=u2','r1<r2'))
   for p in (0,1):
    maps=[]
    for c in (0,1):
     for t in range(-1,2):
      k=p1+p2-c*Mq[1]+t-p
      if k%2:continue
      z=AND(distinct,f'j=j1+j2+{c}',f'u=u1+u2+{-c*Mq[0]//2}*h+{k//2}',f'r=r1+r2-{c}*({Mr})+{-t}*f',mod_dom(p,Mq,Mr))
      maps.append('[j1,u1,r1,j2,u2,r2] -> [j,u,r] : '+z)
    Q=co(lib.isl_set_apply(copy(product),mread(maps)))
    T[p]=Q if T[p] is None else co(lib.isl_set_union(T[p],Q))
   free(product)
 counts=[lib.isl_set_n_basic_set(v) for v in S+T]
 for p in (0,1):
  overlap=need(lib.isl_set_intersect(copy(D[p]),lib.isl_set_intersect(copy(S[p]),copy(T[p]))))
  missing=need(lib.isl_set_subtract(D[p],lib.isl_set_union(S[p],T[p])))
  empty(overlap,(name,p,'overlap'));empty(missing,(name,p,'missing'));free(overlap,missing)
 print(name,'PASS',counts,flush=True)
