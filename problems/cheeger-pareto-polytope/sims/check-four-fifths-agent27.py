#!/usr/bin/env python3
"""Independent full-column replay of the exact CheegerFourSharpDirector.lean."""
from pathlib import Path
from itertools import combinations
import hashlib, ast, sys, json
p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parents[1]/'formal'/'CheegerFourSharpDirector.lean'
raw=p.read_bytes(); s=raw.decode()
assert hashlib.sha256(raw).hexdigest()=='b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14'
D=ast.literal_eval(s.split('def cutDict : Array Nat := #')[1].splitlines()[0])
seq=ast.literal_eval(s.split('def preorder : List Int := ')[1].splitlines()[0])
packed=ast.literal_eval(s.split('def packedRows : List String := ')[1].split('\n\n')[0])
assert len(D)==len(set(D)) and len(seq)==97 and len(packed)==49
cells=tuple(frozenset(i for i in range(4) if j & (1<<i)) for j in range(1,16))
U=frozenset(range(15))
def cut(k): return frozenset(i for i in U if k & (1<<i))
S=[frozenset(j for j,A in enumerate(cells) if i in A) for i in range(4)]
known=S+[U-(A|B) for A,B in combinations(S,2)]+[A|(B&C) for i,A in enumerate(S) for j,k in combinations([j for j in range(4) if j!=i],2) for B,C in [(S[j],S[k])]]+[frozenset(j for j,A in enumerate(cells) if len(A)>=3)]
E=list(combinations(range(15),2))
def lin(A):
 return [int(j in A) for j in U],[int((a in A)!=(b in A)) for a,b in E]
def row(t,A):
 n,e=lin(A)
 if t==0:return [-2*v for v in n]+[0]*15+[2*v for v in e]
 if t==1:return [0]*15+[-2*v for v in n]+[2*v for v in e]
 if t==2:return [1-2*v for v in n]+[0]*120
 raise AssertionError(t)
def equality(A):
 n,e=lin(A);return [0]*15+[-v for v in n]+e
alpha='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
leaves={};splits=0;rows=0;checks=0
def visit(pos,path):
 global splits,rows,checks
 q=seq[pos]
 if q>0:
  assert 0<q<32767
  splits+=1; A=cut(q)
  r=visit(pos+1,path+[A]);return visit(r,path+[U-A])
 i=-q-1;assert 0<=i<49 and i not in leaves
 t=packed[i];assert len(t)%4==0 and set(t)<=set(alpha)
 v=[64*alpha.index(t[k])+alpha.index(t[k+1]) for k in range(0,len(t),2)]
 d,b,*z=v[:6];assert d>0 and 5*b>=4*d
 rhs=[0]*135
 def add(coef,vec):
  for j,x in enumerate(vec):rhs[j]+=coef*x
 for w,A in zip(z,S):add(-2*w,equality(A))
 for k,w in zip(v[6::2],v[7::2]):
  a,t=divmod(k,3); assert 0<=a<len(D) and 0<D[a]<32767 and w>0
  A=cut(D[a]); assert A in path or any(A<=B for B in known)
  add(w,row(t,A));rows+=1
 lhs=[-b]*15+[2*d]*15+[0]*105
 res=[l-r for l,r in zip(lhs,rhs)]
 assert min(res)>=0;checks+=len(res)
 leaves[i]={'strict':5*b>4*d,'sizeResidual':res[:15],'massResidual':res[15:30],'edgeResidual':res[30:]}
 return pos+1
assert visit(0,[])==len(seq) and sorted(leaves)==list(range(49))
assert (splits,len(leaves),rows,checks)==(48,49,1141,6615)
print(json.dumps({'splits':splits,'leaves':len(leaves),'rows':rows,'checks':checks,'strict':sum(l['strict'] for l in leaves.values()),'sharp':sum(not l['strict'] for l in leaves.values())},indent=2))
if len(sys.argv)>2:Path(sys.argv[2]).write_text(json.dumps(leaves,indent=2))
