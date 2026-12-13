"""Necessary and sufficient center-orbit SAT encoding for Q16/H with a unique singleton.
H consists of even numbers of four-block complements. Coordinate group K is a linear
subspace of XOR shifts (or subgroup of Z4 x Z4 when kind='add').
"""
import sys,itertools
from collections import Counter
mask=int(sys.argv[1]);kind=sys.argv[2] if len(sys.argv)>2 else 'xor'
G=[g for g in range(16) if mask>>g&1]
add=lambda g,h:g^h if kind=='xor' else ((g//4+h//4)%4)*4+(g%4+h%4)%4
assert G and 0 in G and all(add(g,h) in G for g in G for h in G)
H=[sum((15<<(4*a)) for a in range(4) if ((j>>1&a).bit_count()+(j&1))&1) for j in range(8)]
can=[min(x^h for h in H) for x in range(65536)]
perms=[]
for g in G:
 bit=[add(g,i) for i in range(16)];p=[0]*65536
 for x in range(1,65536):
  b=(x&-x).bit_length()-1;p[x]=p[x&(x-1)]|1<<bit[b]
 perms.append(p)
def orbitlist(parity):
 oid=[0]*65536;orbits=[[]]
 for x in range(65536):
  if x!=can[x] or x.bit_count()%2!=parity or oid[x]:continue
  o=sorted({can[p[x]] for p in perms});
  for y in o:oid[y]=len(orbits)
  orbits.append(o)
 return oid,orbits
cid,co=orbitlist(0);oid,oo=orbitlist(1)
N=len(co)-1;D=[(1<<i)^(1<<j) for i in range(16) for j in range(i+1,16)]
# a[i][j] counts all distance-two neighbors of a representative in orbit j.
a=[{}]+[Counter(cid[can[o[0]^d]] for d in D) for o in co[1:]]
for i in range(1,N+1):
 for j,n in a[i].items():assert len(co[i])*n==len(co[j])*a[j][i]
# Non-singleton selected orbits: internal paired (a_ii=1), or externally paired with
# another orbit (both internal degrees 0, both cross degrees 1).
possible=set(range(2,N+1))-{cid[can[d]] for d in D}
possible={i for i in possible if a[i].get(i,0)<=1}
internal={i for i in possible if a[i].get(i,0)==1}
mate=[set() for _ in range(N+1)]
for i in possible-internal:
 mate[i]={j for j,n in a[i].items() if j!=i and j in possible-internal and n==1 and a[j].get(i,0)==1}
# Every external orbit must have an admissible mate. This filter is logically implied
# by the unpruned clauses; the graph is symmetric, so removing mate-free nodes once suffices.
possible={i for i in possible if i in internal or mate[i]}
for i in possible:mate[i]&=possible
print('c centers',N,'odd orbits',len(oo)-1,'possible',len(possible),'internal',len(internal),'mask',mask,kind,file=sys.stderr)
clauses=set()
num_vars=N
def addc(*a):
 a=frozenset(a)
 if any(-x in a for x in a):return
 assert 0 not in a;clauses.add(tuple(sorted(a)))
addc(1)
for i in range(2,N+1):
 if i not in possible:addc(-i)
for i in possible:
 for j in a[i]:
  if j!=i and j in possible and j not in mate[i]:addc(-i,-j)
 if i not in internal:
  addc(-i,*mate[i])
  choices=sorted(mate[i]);bits=(len(choices)-1).bit_length()
  for code,j in enumerate(choices):
   for b in range(bits):addc(-i,-j,(num_vars+b+1) if code>>b&1 else -(num_vars+b+1))
  num_vars+=bits
for o in oo[1:]:
 cnt=Counter(cid[can[o[0]^(1<<j)]] for j in range(16))
 if 1 in cnt:continue # singleton covers this orbit, all competing centers forbidden
 addc(*(j for j in cnt if j in possible))
 # at-most-two is implied by matching, but strengthens propagation.
 keys=[j for j in cnt if j in possible]
 for i in keys:
  if cnt[i]>=3:addc(-i)
  elif cnt[i]==2:
   for j in keys:
    if i!=j:addc(-i,-j)
 for i,j,k in itertools.combinations(keys,3):addc(-i,-j,-k)
print('p cnf',num_vars,len(clauses))
for c in sorted(clauses,key=lambda c:(len(c),c)):print(*c,0)
if len(sys.argv)>3:
 model=[]
 for l in open(sys.argv[3]):
  if l.startswith('v '):model+=list(map(int,l.split()[1:]))
 C=sorted(y for i,o in enumerate(co[1:],1) if i in model for y in o);CS=set(C)
 assert len(C)==273 and 0 in CS
 assert all(sum(can[x^d] in CS for d in D)==(0 if x==0 else 1) for x in C)
 assert all(any(can[y^(1<<i)] in CS for i in range(16)) for o in oo[1:] for y in o)
 print('verified solution',C,file=sys.stderr)
