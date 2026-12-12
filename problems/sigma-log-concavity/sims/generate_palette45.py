from pathlib import Path
import sys
from functools import lru_cache
from math import factorial
from itertools import combinations
E={(0,4),(0,5),(0,6),(1,3),(1,5),(1,6),(2,3),(2,4),(2,6),(3,4),(3,5),(4,5),(4,6),(5,6)}
sizes=(1,9,12,16,14,12,1)
@lru_cache(None)
def stir(n,k):return int(k==0) if n==0 else (0 if k==0 else k*stir(n-1,k)+stir(n-1,k-1))
def ways(m,a,d):return stir(m,a+d)*factorial(a+d)//factorial(d)
# exact order matches Lean subsets: skip head first, then include head
@lru_cache(None)
def subsets(a):
 if not a:return [()]
 tail=subsets(a[1:]);return tail+[(a[0],)+t for t in tail]
@lru_cache(None)
def choices(k,r,prev):
 i=len(prev);a=tuple(c for c in range(r) if all((j,i) not in E or c not in p for j,p in enumerate(prev)))
 return [(old,d) for old in subsets(a) for d in range(k-r+1) if 0<len(old)+d<=sizes[i]]
@lru_cache(None)
def children(k,r,prev):
 if len(prev)==len(sizes):return []
 return [(old,d,prev+(old+tuple(range(r,r+d)),)) for old,d in choices(k,r,prev)]
@lru_cache(None)
def val(k,r,prev):
 if len(prev)==len(sizes):return int(r==k)
 return sum(ways(sizes[len(prev)],len(o),d)*val(k,r+d,p) for o,d,p in children(k,r,prev))
@lru_cache(None)
def cost(k,r,prev):return 1+sum(cost(k,r+d,p) for o,d,p in children(k,r,prev))
def l(x):return '['+','.join(l(v) if isinstance(v,(list,tuple)) else str(v) for v in x)+']'
def expr(k,r,prev):
 return f'countCached E65 {k} 6 [{",".join(f"({m},T{m})" for m in sizes[len(prev):])}] {r} {l(prev)}'
code=[];names={}
def emit(k,r,prev):
 key=(k,r,prev)
 if key in names:return names[key]
 ch=children(k,r,prev);small=cost(k,r,prev)<=45 or not ch
 cn=[] if small else [emit(k,r+d,p) for o,d,p in ch]
 name=f'node{k}_{len(names)}';names[key]=name
 code.append(f'theorem {name} : {expr(k,r,prev)} = {val(k,r,prev)} := by')
 if small:code.append('  decide')
 else:
  m=sizes[len(prev)]
  cs='['+','.join(f'({l(o)},{d})' for o,d,p in ch)+']'
  code.append(f'  have hc : choices E65 {k} {m} {r} {l(prev)} = {cs} := by decide')
  code.append('  rw [countCached,hc]')
  terms=[f'cachedWays 6 {m} T{m} {len(o)} {d} * {expr(k,r+d,p)}' for o,d,p in ch]
  target='0'
  for term in reversed(terms):target=f'({term} + {target})'
  code.append(f'  change {target} = {val(k,r,prev)}')
  # rewrite each child in order; some duplicates can be rewritten all at once, use repeated `try rw`
  for n in dict.fromkeys(cn):code.append(f'  rw [{n}]')
  code.append('  decide')
 code.append('')
 return name
for k in (4,5,6):
 print(k,val(k,0,()),cost(k,0,()))
 n=emit(k,0,())
 code.append(f'theorem count{k} : count E65 {k} sizes65 0 [] = {val(k,0,())} := by\n  rw [← count_cached_correct E65 {k} 6,table65_eq]\n  exact {n}\n')
if len(sys.argv)!=3: raise SystemExit("usage: python generate_palette45.py TEMPLATE OUTPUT")
s=Path(sys.argv[1]).read_text();marker='-- GENERATED_NODES_HERE\n'
assert s.count(marker)==1
s=s.replace(marker,'\n'.join(code)+'\n');Path(sys.argv[2]).write_text(s)
print('lemmas',len(names),'bytes',len(s.encode()))
