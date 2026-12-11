"""Exact all-stock four-letter maximum-weight-four certificate.
Compile weighted_shortcert39.cpp and pass its executable path. The Python
program independently validates each positive literal path and all lower sets.
"""
import sys,json,subprocess
from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache
from check_ternary_four39 import allowed_parts,stock,canon,feasible_support

K=4
FINITE=((3,4,0,3),(4,1,1,1),(4,3,0,4),(5,2,0,5),(6,0,1,1))

def visible(s):
 p=0
 for i,c in enumerate(s):
  if c and p<(K-1)*i:return False
  p+=(i+1)*c
 return True

def bad(s,es,free):
 m,a,b,c=s
 def eq(co,rhs=0):return sum(x*y for x,y in zip(co,s))==rhs and all(sum(co[v-1] for v in es[i])==0 for i in free)
 if eq((0,0,0,1)):return 'B<=3'
 if not c:return None
 if m<K-1:return 'invisible'
 if m+2*a<2*(K-1) and b and all(not any(v in (1,2) for v in es[i]) for i in free):return 'invisible'
 if m+2*a+3*b<3*(K-1) and all(not any(v in (1,2,3) for v in es[i]) for i in free):return 'invisible'
 if eq((-1,1,0,-1)):return 'mod3'
 if eq((-1,0,1,0)):return 'mod4'
 if eq((-1,0,0,1)) and eq((0,1,-1,0)):return 'mod5'
 if eq((-1,1,0,0)) and eq((-1,0,0,1)) and eq((0,0,1,0)):return 'mod7'
 if m in (3,4) and eq((0,0,1,0)) and eq((0,1,0,-1)):return 'parity'
 if m==3 and eq((0,1,0,0),3) and eq((0,0,1,0)):return 'swap12residue'
 if not free and s in FINITE:return 'finite'
 return None

def comps(n,k):
 if k==1:
  yield (n,);return
 for i in range(n+1):
  for z in comps(n-i,k-1):yield (i,)+z

def sorted_comps(n,k,lo=0):
 if k==1:
  if n>=lo:yield (n,)
  return
 for x in range(lo,n//k+1):
  for t in sorted_comps(n-x,k-1,x):yield (x,)+t

def encode(x,B):return sum(z*B**i for i,z in enumerate(x[:-1]))

def check_path(mat,P):
 ws=[(a,b) for a,b,c in mat for _ in range(c)];N=sum(a for a,b in ws);B=N+1;W=B**(K-1)
 assert sum(b for a,b in ws)==N
 reps=list(sorted_comps(N,K));assert len(reps)==len(P)
 for x,path in zip(reps,P):
  u=encode(x,B);v=u
  for z in path:
   assert 0<=z<K**len(ws)
   l=r=0
   for a,b in ws:
    d=z%K;z//=K
    if d<K-1:l+=a*B**d;r+=b*B**d
   r+=W
   assert v==l or v==r
   v=r if v==l else l
  assert v==u+W
 return True

def grouped_edges(mat,k=K):
 N=sum(a*c for a,b,c in mat);B=N+1;E={(0,0)}
 for a,b,c in mat:
  A=[encode(q,B) for q in comps(c,k)]
  E={(x+a*v,y+b*v) for x,y in E for v in A}
 return N,E

def negative_check():
 # Infinite residue obstruction: core of 3 reciprocal 1/2 swaps.
 N,E=grouped_edges(((1,2,3),(2,1,3)));B=N+1
 for x,y in E:
  p=tuple(x//B**i%B%4 for i in range(3));q=tuple(y//B**i%B%4 for i in range(3))
  assert (p==(3,3,1))==(q==(3,3,2))
 # Five isolated shapes; closed sets give Boolean indicator counterexamples.
 data=[
 (((1,4,3),(2,2,4),(4,1,3)),[(3,6,7,7)],[(6,3,7,7)]),
 (((1,1,4),(2,2,1),(3,4,1),(4,3,1)),[(2,2,3,6),(2,2,5,4)],[(2,2,4,5),(2,2,6,3)]),
 (((1,4,4),(2,2,3),(4,1,4)),[(3,3,7,13),(9,3,7,7),(3,9,7,7),(3,3,13,7)],[(6,6,7,7)]),
 (((1,4,5),(2,2,2),(4,1,5)),[(3,6,7,13),(9,6,7,7),(3,12,7,7),(3,6,13,7)],[(6,3,7,13),(12,3,7,7),(6,9,7,7),(6,3,13,7)]),
 (((1,1,6),(3,4,1),(4,3,1)),[(2,2,3,6),(2,2,5,4)],[(2,2,4,5),(2,2,6,3)])]
 for mat,L,R in data:
  N,E=grouped_edges(mat);B=N+1
  assert all(sum(x)==N for x in L+R) and set(L)!=set(R)
  l={encode(x,B) for x in L};r={encode(x,B) for x in R}
  assert all((x in l)==(y in r) for x,y in E)

def cover(executable,C=6):
 p=subprocess.Popen([executable,str(K)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
 @lru_cache(None)
 def paths(mat):
  M=[0]*16
  for a,b,c in mat:M[(a-1)*4+b-1]=c
  p.stdin.write(' '.join(map(str,M))+'\n');p.stdin.flush()
  ans=json.loads(p.stdout.readline())
  if ans is not None:assert check_path(mat,ans)
  return ans
 stats=Counter();positives=set()
 try:
  for S in [(1,4),(1,2,4),(1,3,4),(1,2,3,4)]:
   for z,uc,es in allowed_parts(S):
    stats['partitions']+=1;seeds=[]
    def rec(i,ns,core):
     stats['nodes']+=1;s=stock(core,es,ns);free=tuple(j for j in range(len(es)) if j>=i or ns[j]==C)
     if not feasible_support(s,es,free,S):stats['support']+=1;return
     if any(all(a<=b for a,b in zip(g,s)) for g in seeds):stats['seed']+=1;return
     why=bad(s,es,free)
     if why:stats[why]+=1;return
     if all(s[i-1] for i in S) and visible(s) and not bad(s,es,()):
      mat=canon(s,z);mat=min(mat,tuple(sorted((b,a,c) for a,b,c in mat)));stats['test']+=1
      if paths(mat) is not None:
       seeds.append(s);positives.add(mat);stats['good']+=1;return
     assert i<len(es),(S,z,core,es,ns,s,free)
     for v in range(C+1):rec(i+1,ns[:i]+(v,)+ns[i+1:],core)
    for m in range(K-1,3*(K-1)):
     for core in combinations_with_replacement(uc,m):
      stats['cores']+=1;rec(0,(0,)*len(es),core)
  ordered=sorted(positives);cert=[(mat,paths(mat)) for mat in ordered]
  stats['distinct_pairs']=len(ordered);stats['paths']=sum(len(p) for _,p in cert);stats['path_edges']=sum(len(q) for _,p in cert for q in p)
  return stats,cert
 finally:
  p.terminate();p.wait()

if __name__=='__main__':
 negative_check();stats,cert=cover(sys.argv[1]);print(dict(stats))
 assert (stats['partitions'],stats['nodes'],stats['good'],stats['distinct_pairs'],stats['paths'],stats['path_edges'])==(134,138559,229,140,29520,106820)
 print('PASS: all cylinders covered, all literal paths and negative witnesses checked')
 if len(sys.argv)>2:json.dump(cert,open(sys.argv[2],'w'))
