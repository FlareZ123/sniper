"""Exact all-stock five-letter maximum-weight-four certificate.
Compile weighted_orbitcert39.cpp and weighted_orbitverify39.cpp separately.
The latter decodes every literal code, adds all relabelings, checks every
labelled composition. Python independently checks the finite cylinder cover.
"""
import sys,json,subprocess
from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache
from check_ternary_four39 import allowed_parts,stock,canon,feasible_support
K=5
FINITE=((4,5,0,4),(5,4,0,5),(6,3,0,6),(4,2,1,1),(6,1,1,1),(8,0,1,1))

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
 if m in (4,5) and eq((0,0,1,0)) and eq((0,1,0,-1)):return 'parity'
 if m==4 and eq((0,1,0,0),4) and eq((0,0,1,0)):return 'swap12residue'
 if not free and s in FINITE:return 'finite'
 return None

def cover(generator,verifier,C=7):
 p=subprocess.Popen([generator,str(K)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
 q=subprocess.Popen([verifier],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
 @lru_cache(None)
 def proof(mat):
  M=[0]*16
  for a,b,c in mat:M[(a-1)*4+b-1]=c
  p.stdin.write(' '.join(map(str,M))+'\n');p.stdin.flush()
  ans=json.loads(p.stdout.readline())
  if ans is not None:
   assert all(isinstance(z,int) and 0<=z<K**sum(M) for z in ans)
   q.stdin.write(' '.join(map(str,M+[len(ans)]+ans))+'\n');q.stdin.flush()
   assert q.stdout.readline().strip()=='true',mat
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
      if proof(mat) is not None:
       seeds.append(s);positives.add(mat);stats['good']+=1;return
     assert i<len(es),(S,z,core,es,ns,s,free)
     for v in range(C+1):rec(i+1,ns[:i]+(v,)+ns[i+1:],core)
    for m in range(K-1,3*(K-1)):
     for core in combinations_with_replacement(uc,m):
      stats['cores']+=1;rec(0,(0,)*len(es),core)
  ordered=sorted(positives);cert=[(mat,proof(mat)) for mat in ordered]
  stats['distinct_pairs']=len(ordered);stats['orbit_edges']=sum(len(p) for _,p in cert)
  return stats,cert
 finally:
  p.terminate();p.wait();q.terminate();q.wait()

if __name__=='__main__':
 stats,cert=cover(sys.argv[1],sys.argv[2]);print(dict(stats))
 assert (stats['partitions'],stats['nodes'],stats['good'],stats['distinct_pairs'],stats['orbit_edges'])==(134,322510,315,207,484406)
 print('PASS: all cylinders covered; every literal orbit certificate and all labelled contents verified')
 if len(sys.argv)>3:json.dump(cert,open(sys.argv[3],'w'))
