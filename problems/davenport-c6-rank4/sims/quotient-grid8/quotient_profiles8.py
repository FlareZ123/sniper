"""Enumerate all bounded multiplicity profiles and their exact symmetry orbits."""
from itertools import product, permutations
import sys
SHAPES=[(1,1,5,5,25,25,31,31,26,26,30,30),(1,1,5,5,25,25,31,31,26,26,120,120),(1,1,5,20,25,25,34,121,29,101,30,30),(1,1,5,22,25,27,106,109,101,26,105,47)]
def digits(a):return tuple((a//5**i)%5 for i in range(3))
def halfprofiles(cap,n=6,total=13):
 if n==0:
  yield ()
 else:
  for x in range(min(total,cap)+1):
   for tail in halfprofiles(cap,n-1,total-x):
    yield (x,)+tail

def profiles(shape,cap=3):
 u=list(map(digits,shape))
 halves={}
 for a in halfprofiles(cap):
  if sum(a)>13:continue
  k=(sum(a),)+tuple(sum((2*a[i]+1)*u[i][j] for i in range(6))%5 for j in range(3));halves.setdefault(k,[]).append(a)
 for b in halfprofiles(cap):
  if sum(b)>13:continue
  k=(13-sum(b),)+tuple(-sum((2*b[i]+1)*u[i+6][j] for i in range(6))%5 for j in range(3))
  for a in halves.get(k,[]):yield a+b

def normalize(shape):
 u=list(map(digits,shape)); span={(0,0,0):()}
 for v in u:
  if v in span:continue
  span={tuple((w[i]+a*v[i])%5 for i in range(3)):c+(a,) for w,c in span.items() for a in range(5)}
  if len(span)==125:break
 assert len(span)==125
 return tuple(sum(a*5**i for i,a in enumerate(span[v])) for v in u)

def permutations12():
 for r in permutations(range(3)):
  for l in permutations((1,2,3)):
   lm=(0,)+l
   for a,b in product(range(4),repeat=2):
    shifts=(a,b,a^b)
    yield tuple(4*r[i]+(lm[j]^shifts[i]) for i in range(3) for j in range(4))

def stabilizer(shape):
 n=normalize(shape)
 ans=tuple(p for p in permutations12() if normalize(tuple(shape[i] for i in p))==n)
 assert len(set(ans))==len(ans)
 return ans

if __name__=='__main__':
 cap=int(sys.argv[1]) if len(sys.argv)>1 else 3
 for i,s in enumerate(SHAPES):
  ps=set(profiles(s,cap));ss=stabilizer(s)
  if cap>3:ps={p for p in ps if max(p)>3}
  reps=[];remaining=ps.copy()
  while remaining:
   p=min(remaining);orbit={tuple(p[i] for i in q) for q in ss}
   assert orbit<=remaining and orbit<=ps
   reps.append(p);remaining-=orbit
  print(i,len(ps),len(ss),len(reps))
  open(f'profiles{i}'+('large' if cap>3 else '')+'.txt','w').write('\n'.join(' '.join(map(str,p)) for p in reps)+'\n')
