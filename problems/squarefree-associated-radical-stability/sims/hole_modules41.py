"""Exact six-coordinate hole modules and integer/rational certificates.
Usage: python hole_modules41.py seeds.txt > modules.jsonl
Requires libisl.so.23. Input: [optional n=6] Dhex degree demand_digits.
"""
import ctypes as C
import sys,json,time,collections
from fractions import Fraction
lib=C.CDLL('libisl.so.23'); P=C.c_void_p; I=C.c_int; S=C.c_char_p
def bind(n,rest,*args):
 f=getattr(lib,n); f.restype=rest;f.argtypes=args;return f
ctx=bind('isl_ctx_alloc',P)()
read=bind('isl_set_read_from_str',P,P,S);copy=bind('isl_set_copy',P,P);free=bind('isl_set_free',P,P)
inter=bind('isl_set_intersect',P,P,P);empty=bind('isl_set_is_empty',I,P)
sample=bind('isl_set_sample_point',P,P);pointfree=bind('isl_point_free',P,P)
pointcoord=bind('isl_point_get_coordinate_val',P,P,I,C.c_int)
valnum=bind('isl_val_get_num_si',C.c_long,P);valfree=bind('isl_val_free',P,P)
class Set:
 def __init__(self,x):
  self.p=read(ctx,x.encode()) if isinstance(x,str) else x
  if not self.p:raise RuntimeError('null isl_set')
 def __del__(self):
  if getattr(self,'p',None):free(self.p);self.p=None
 def __and__(self,o):return Set(inter(copy(self.p),copy(o.p)))
 def is_empty(self):
  r=empty(self.p);assert r>=0;return bool(r)
def getpoint(x,n):
 p=sample(copy(x.p));r=[]
 for i in range(n):
  v=pointcoord(p,3,i);r.append(valnum(v));valfree(v)
 pointfree(p);return r
def gens(d):return [m for m in range(1,64) if d>>m&1 and not any(d>>(m|1<<j)&1 for j in range(6) if not m>>j&1)]
def solve_module(g,s,b):
 n=len(g);names=[f'd{i}' for i in range(n)];tup='['+','.join(names)+']';cs=['+'.join(names)+f'={s}']
 for i in range(6):cs.append('+'.join(x for x,m in zip(names,g) if m>>i&1)+f'>={b[i]}')
 D=Set('{'+tup+': '+' and '.join(cs)+'}');N=0
 def bad(U,sample=False):
  nonlocal N
  N+=1;cons=[f'{x}>=-{u}' for x,u in zip(names,U) if u is not None];z=D if not cons else D&Set('{'+tup+': '+' and '.join(cons)+'}')
  if z.is_empty():return None
  if not sample:return True
  return [max(0,-v) for v in getpoint(z,n)]
 def le(x,y):return all(v is None or u is not None and u<=v for u,v in zip(x,y))
 def maximal(bs):
  bs=list(dict.fromkeys(bs));return [u for i,u in enumerate(bs) if not any(i!=j and le(u,v) for j,v in enumerate(bs))]
 boxes=[tuple([None]*n)];good=[];forbidden=[]
 while boxes:
  U=boxes.pop();q=bad(U,True)
  if q is None:good.append(U);continue
  for j in range(n):
   lo=-1;hi=q[j]
   while hi-lo>1:
    mid=(hi+lo)//2;q[j]=mid
    if bad(q):hi=mid
    else:lo=mid
   q[j]=hi
  assert any(q);forbidden.append(q)
  work=[]
  for V in boxes+[U]:
   if not le(q,V):work.append(V);continue
   for j,v in enumerate(q):
    if v:
     W=list(V);W[j]=v-1;work.append(tuple(W))
  boxes=maximal(work)
 good=maximal(good)
 return dict(g=g,s=s,b=b,forbidden=forbidden,boxes=good,calls=N)
def rank(g):
 A=[[Fraction(1)]+[Fraction(m>>i&1)for i in range(6)]for m in g];r=0
 for j in range(7):
  p=next((k for k in range(r,len(A))if A[k][j]),None)
  if p is None:continue
  A[r],A[p]=A[p],A[r];A[r]=[x/A[r][j]for x in A[r]]
  for k in range(r+1,len(A)):A[k]=[x-A[k][j]*y for x,y in zip(A[k],A[r])]
  r+=1
 return r
def cert(r,B):
 gs=[g for g,v in zip(r['g'],B)if v is None];s=r['s'];b=r['b'];n=len(gs)
 if not gs:
  assert s==2 and b==[1]*6 and all(g.bit_count()==3 for g in r['g']) and rank(r['g'])==6
  return dict(free=gs,normal=None,seed=None,separation=[-1]+[0]*6)
 names=['d']+[f'x{i}'for i in range(n)];c=['d>=1']+[f'{x}>=0'for x in names[1:]]+['+'.join(names[1:])+f'={s}d']
 for i in range(6):c.append(('+'.join(x for x,g in zip(names[1:],gs)if g>>i&1)or'0')+f'={b[i]}d')
 S=Set('{['+','.join(names)+']: '+' and '.join(c)+'}');seed=None;sep=None
 if not S.is_empty():
  seed=getpoint(S,n+1);d,*x=seed;assert d>=1 and min(x)>=0 and sum(x)==s*d and all(sum(v for v,g in zip(x,gs)if g>>i&1)==b[i]*d for i in range(6))
 else:
  names=['w0']+[f'w{i+1}'for i in range(6)];c=[f'{s}w0+'+'+'.join(f'{v}w{i+1}'for i,v in enumerate(b))+'<=-1']
  for g in gs:c.append('w0'+''.join(f'+w{i+1}'for i in range(6)if g>>i&1)+'>=0')
  S=Set('{['+','.join(names)+']: '+' and '.join(c)+'}');assert not S.is_empty();sep=getpoint(S,7);assert s*sep[0]+sum(v*w for v,w in zip(b,sep[1:]))<0 and all(sep[0]+sum(sep[i+1]for i in range(6)if g>>i&1)>=0 for g in gs)
  assert s==2 and b==[1]*6 and all(g.bit_count()==3 for g in r['g']) and rank(r['g'])==6
 names=['B']+[f'c{i}'for i in range(6)];c=['B>=1']+[f'{x}>=1'for x in names[1:]]
 for g in r['g']:c.append('+'.join(f'c{i}'for i in range(6)if g>>i&1)+('=B'if g in gs else '<=B'))
 S=Set('{['+','.join(names)+']: '+' and '.join(c)+'}');assert not S.is_empty();normal=getpoint(S,7);v,*w=normal;assert min(w)>=1 and v>=1 and all(sum(w[i]for i in range(6)if g>>i&1)<=v for g in r['g'])and all(sum(w[i]for i in range(6)if g>>i&1)==v for g in gs)
 return dict(free=gs,normal=normal,seed=seed,separation=sep)
if __name__=='__main__':
 C=collections.Counter();t=time.monotonic();families=set()
 for line in open(sys.argv[1]):
  d,s,b=line.split()[-3:];s=int(s);b=list(map(int,b));g=gens(int(d,16));r=solve_module(g,s,b);r['D']=d
  families.add(d);C['seeds']+=1;C['calls']+=r['calls'];assert all(all(x in (0,1) for x in q) for q in r['forbidden'])
  for q in r['forbidden']:C['bad_support_'+str(sum(q))]+=1
  assert all(all(x in (None,0) for x in B) for B in r['boxes'])
  r['certs']=[cert(r,B)for B in r['boxes']]
  for v in r['certs']:C['seed_containing'if v['seed']else 'nontrivial_exception'if v['free']else'isolated']+=1
  print(json.dumps(r))
 C['families']=len(families)
 print(C,'seconds',time.monotonic()-t,file=sys.stderr)
 assert C['families']==98 and C['seeds']==99 and C['bad_support_1']==188 and C['bad_support_2']==35 and C['bad_support_3']==1
 assert C['seed_containing']==116 and C['nontrivial_exception']==10 and C['isolated']==1
