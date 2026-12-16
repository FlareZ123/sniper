#!/usr/bin/env python3
"""Uniform exact Presburger certificates for six strict 3-sumfree sectors.
Python 3, system libisl (tested libisl.so.23)."""
import ctypes as C, ctypes.util, sys
from itertools import combinations_with_replacement
P=C.c_void_p
lib=C.CDLL(ctypes.util.find_library('isl'))
for n,ret,types in [('isl_ctx_alloc',P,[]),('isl_set_read_from_str',P,[P,C.c_char_p]),('isl_map_read_from_str',P,[P,C.c_char_p]),('isl_set_union',P,[P,P]),('isl_set_intersect',P,[P,P]),('isl_set_subtract',P,[P,P]),('isl_set_coalesce',P,[P]),('isl_set_is_empty',C.c_int,[P]),('isl_set_copy',P,[P]),('isl_set_to_str',P,[P]),('isl_set_free',P,[P]),('isl_ctx_free',None,[P]),('isl_set_n_basic_set',C.c_int,[P]),('isl_set_flat_product',P,[P,P]),('isl_set_apply',P,[P,P]),('isl_set_is_equal',C.c_int,[P])]:
 fn=getattr(lib,n);fn.restype=ret;fn.argtypes=types
ctx=lib.isl_ctx_alloc()
def need(p):
 if not p:raise RuntimeError('libisl returned NULL')
 return p
def AND(*v):return ' and '.join('('+x+')' for x in v)
def OR(*v):return ' or '.join('('+x+')' for x in v)
def read(clauses):return need(lib.isl_set_read_from_str(ctx,('[k,s,g,x] -> { '+'; '.join('[j,u,r] : '+z for z in clauses)+' }').encode()))
def mread(clauses):return need(lib.isl_map_read_from_str(ctx,('[k,s,g,x] -> { '+'; '.join(clauses)+' }').encode()))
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
 q=f'2*u+{p}';m=f'{Mq[0]}*k+{Mq[1]}'
 return AND('u>=0','0<=r<s',OR(f'{q}<{m}',AND(f'{q}={m}',f'r<({Mr})')))
def rows_to_set(rows,common,p):
 C0=[]
 for q,lo,hi,cond in rows:
  for t in range(-3,12):
   z=AND(f'2*u+{p}=({q})+{t}',f'({lo})<=r+{t}*s<=({hi})',cond)
   C0.append(AND(common,f'exists (i : {z})'))
 return co(read(C0))
def certify(name,domain,Mq,Mr,Hq,Hr,rows):
 assert Mq[0]%2==0
 common=[AND(domain,'j>=0',mod_dom(p,Mq,Mr)) for p in (0,1)]
 S=[rows_to_set(rows,common[p],p) for p in (0,1)]
 D=[]
 for p in (0,1):
  q=f'2*u+{p}';after=OR('j>=1',AND('j=0',OR(*[AND(f'0<=({Hr})-{a}*s<s',OR(f'{q}>({Hq})+{a}',AND(f'{q}=({Hq})+{a}',f'r>({Hr})-{a}*s'))) for a in range(0,4)])))
  D.append(read([AND(common[p],after)]))
  E=read([AND(common[p],'j=0',OR(AND(f'{q}=0',OR('r=g','r=s-g')),OR(*[AND(f'0<=({Hr})-{a}*s<s',f'{q}=({Hq})+{a}',f'r=({Hr})-{a}*s') for a in range(0,4)])))])
  before=need(lib.isl_set_subtract(copy(S[p]),copy(D[p])))
  if lib.isl_set_is_equal(before,E)!=1:raise AssertionError((name,p,'seeds'))
  free(before,E)
 T=[None,None]
 for p1,p2,p3 in combinations_with_replacement(range(2),3):
  product=need(lib.isl_set_flat_product(need(lib.isl_set_flat_product(copy(S[p1]),copy(S[p2]))),copy(S[p3])))
  def lt(a,b):return OR(f'j{a}<j{b}',AND(f'j{a}=j{b}',f'u{a}<u{b}'),AND(f'j{a}=j{b}',f'u{a}=u{b}',f'r{a}<r{b}'))
  distinct=AND(lt(1,2) if p1==p2 else '1=1',lt(2,3) if p2==p3 else '1=1')
  print(name,'prod',p1,p2,p3,lib.isl_set_n_basic_set(product),flush=True)
  for p in (0,1):
   maps=[]
   for c in (0,1,2):
    for t in range(-2,3):
     k0=p1+p2+p3-c*Mq[1]+t-p
     if k0%2:continue
     z=AND(distinct,f'j=j1+j2+j3+{c}',f'u=u1+u2+u3+{-c*Mq[0]//2}*k+{k0//2}',f'r=r1+r2+r3-{c}*({Mr})+{-t}*s',mod_dom(p,Mq,Mr))
     maps.append('[j1,u1,r1,j2,u2,r2,j3,u3,r3] -> [j,u,r] : '+z)
   Q=co(lib.isl_set_apply(copy(product),mread(maps)))
   T[p]=Q if T[p] is None else co(lib.isl_set_union(T[p],Q))
  free(product)
 counts=[lib.isl_set_n_basic_set(v) for v in S+T]
 for p in (0,1):
  overlap=need(lib.isl_set_intersect(copy(D[p]),lib.isl_set_intersect(copy(S[p]),copy(T[p]))))
  missing=need(lib.isl_set_subtract(D[p],lib.isl_set_union(S[p],T[p])))
  empty(overlap,(name,p,'overlap'));empty(missing,(name,p,'missing'));free(overlap,missing)
 print(name,'PASS',counts,flush=True)

def cases():
 seeds=[('0','s-g','s-g','i=0 and j=0'),('0','g','g','i=0 and j=0')]
 def B(q,v,l,cond):return (q,str(v),f'({v})+({l})-1',cond)
 def R(q,v,l,cond):return B(f'({q})+2*i',v,l,cond)
 hq='2*k';hr='g+x';iq='2*k';mcoef=(10,3);mdigit='2*g+2*x-3'
 rows=seeds+[R(iq,hr,'s','0<=i<=k and j=0'),R(iq,'g+x-2','s','0<=i<=k and j>=1')]
 yield 'even regular','s>=6 and 2*g>=s+2 and 1<=s-g and 2<=x<s and k>=1',mcoef,mdigit,hq,hr,rows
 rows=seeds+[R('2*k','g','s','0<=i<=k and j=0'),R('2*k','g-1','s','0<=i<=k and j=1'),R('2*k','g','s','0<=i<k and j>=2'),R('2*k','g','s-1','i=k and j>=2')]
 yield 'even zero','s>=6 and 2*g>=s+2 and 1<=s-g and x=0 and k>=1',(10,3),'2*g-4','2*k','g',rows
 rows=seeds+[R('2*k','g+1','s','0<=i<=k and j=0'),R('12*k+3','3*g-2','s','0<=i<=k and j=0'),R('2*k','g','s','0<=i<=k and j>=1'),R('12*k+3','3*g-1','s','0<=i<k and j>=1'),R('12*k+3','3*g-1','s-1','i=k and j>=1')]
 yield 'even one','s>=6 and 2*g>=s+2 and 1<=s-g and x=1 and k>=1',(20,6),'4*g-3','2*k','g+1',rows
 rows=seeds+[R('2*k+1','g','s','0<=i<=k and j=0'),R('2*k+1','g','1','i=k+1 and j=0'),R('2*k+1','g-1','s','0<=i<=k and j>=1')]
 yield 'odd zero','s>=6 and 2*g>=s+2 and 1<=s-g and x=0 and k>=1',(10,6),'2*g-1','2*k+1','g',rows
 rows=seeds+[R('2*k+1','g+x','s','0<=i<=k'),R('2*k+1','g+x','x+1','i=k+1 and j=0'),R('2*k+1','g+x','x','i=k+1 and j>=1'),R('12*k+9','3*g+6*x-2','s','0<=i<=k and j=0'),R('12*k+9','3*g+6*x-2','x','i=k+1 and j=0'),R('12*k+9','3*g+6*x-1','s','0<=i<=k and j>=1'),R('12*k+9','3*g+6*x-1','x-1','i=k+1 and j>=1')]
 yield 'odd right','s>=6 and 2*g>=s+2 and 1<=s-g and g<=x<s and k>=1 and (2*g>=s+4 or x>=g+1)',(20,16),'4*g+10*x-3','2*k+1','g+x',rows
 rows=seeds+[R('2*k+1','g+2','s','0<=i<k'),R('2*k+1','g+2','s','i=k and j<=2'),R('2*k+1','g+2','2*g-s-2','i=k and j>=3'),R('2*k+1','3*g-s+1','2*s-2*g+1','i=k and j>=3'),R('2*k+1','g+2','3','i=k+1 and j=0'),B('12*k+7','3*g+6','1','i=0 and j=0'),B('2*k','g','1','i=0 and j>=1'),R('12*k+8','3*g+9','s','0<=i<k'),R('12*k+8','3*g+9','s-1','i=k and j=0'),R('12*k+8','3*g+9','2*g-s-3','i=k and j>=1'),R('12*k+8','5*g-s+7','2*s-2*g+1','i=k and j>=1')]
 yield 'odd plus two','s>=6 and 2*g>=s+4 and 1<=s-g and x=2 and k>=1',(20,14),'4*g+13','2*k+1','g+2',rows

if __name__=='__main__':
 for name,dom,mq,mr,hq,hr,rows in cases():
  if len(sys.argv)>1 and sys.argv[1] not in name:continue
  for a in range(14):
   if len(sys.argv)>2 and a!=int(sys.argv[2]):continue
   d=AND(dom,f'0<=({mr})-{a}*s<s')
   q=read([d]);e=lib.isl_set_is_empty(q);free(q)
   if e==1:continue
   if e!=0:raise RuntimeError('parameter domain')
   certify(name+' carry '+str(a),d,(mq[0],mq[1]+a),f'({mr})-{a}*s',hq,hr,rows)
 lib.isl_ctx_free(ctx)
