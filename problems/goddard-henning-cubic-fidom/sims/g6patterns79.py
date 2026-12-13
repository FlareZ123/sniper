import itertools
from collections import Counter
# 6 depth-two vertices, branch pairs (0,1),(2,3),(4,5).
# Each incidence block has <=1 parent per branch, multiplicity allowed only singleton.
blocks=sorted([m for m in range(1,64) if all((m>>(2*j)&3).bit_count()<=1 for j in range(3))])
pairs={m:[(i,j) for i in range(6) for j in range(i+1,6) if m>>i&1 and m>>j&1] for m in blocks}
bp={m:sum(1<<(6*i+j) for i,j in pairs[m]) for m in blocks}
verts={m:[i for i in range(6) if m>>i&1] for m in blocks}
perms=[]
for p in itertools.permutations(range(3)):
 for s in itertools.product(range(2),repeat=3):
  pm=[2*p[i//2]+((i%2)^s[i//2]) for i in range(6)]
  perms.append([sum(1<<pm[i] for i in range(6) if m>>i&1) for m in range(64)])

def gen():
 def rec(rem, used, prev, out):
  if not any(rem):yield tuple(out);return
  i=next(i for i,d in enumerate(rem) if d)
  # choose a block containing first remaining parent; nondecreasing among blocks with same min parent
  for m in blocks:
   if (m&-m).bit_length()-1!=i or m<prev or bp[m]&used or any(rem[j]==0 for j in verts[m]):continue
   rr=rem[:]
   for j in verts[m]:rr[j]-=1
   yield from rec(rr,used|bp[m],m if rr[i] else 0,out+[m])
 yield from rec([2]*6,0,0,[])

def canonical(out):return min(tuple(sorted(p[m] for m in out)) for p in perms)
if __name__=='__main__':
 total=0;seen=set();dist=Counter()
 for a in gen():
  total+=1
  c=canonical(a)
  if c in seen:continue
  seen.add(c);dist[len(c)]+=1
 assert total==2038 and len(seen)==78
 import sys
 print('labelled',total,'unlabelled',len(seen),'distribution',sorted(dist.items()),file=sys.stderr)
 for a in sorted(seen,key=lambda a:(len(a),a)):print(' '.join(map(str,a)))
