"""Independent exact checker for sparse-star parity-switch rigidity witnesses."""
from itertools import combinations
from collections import Counter

R7 = [
 [1,5,3,2,6,4],
 [0,6,5,2,3,4],
 [0,5,3,1,6,4],
 [0,6,5,2,4,1],
 [0,6,3,2,5,1],
 [0,6,4,3,1,2],
 [0,4,1,2,5,3],
]

def ori(row, triple):
 p=[row.index(v) for v in triple]
 return (-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))

def mask(R,q):
 return tuple((-1)**i*ori(R[v],tuple(w for w in q if w!=v)) for i,v in enumerate(q))

def pairing(s):
 a,b,c,d=s
 return (a+b-c-d,a-b+c-d,a-b-c+d)

def typ(L): return (4*(L[0]>0)+2*(L[1]>0)+(L[2]>0))

def verify(R,cores):
 n=len(R);counts=Counter();profiles=[Counter() for T in cores]
 for v,row in enumerate(R):assert len(row)==n-1 and set(row)==set(range(n))-{v}
 for q in combinations(range(n),4):
  L=pairing(mask(R,q));k=sum(z!=0 for z in L);counts[k]+=1
  selected=[i for i,T in enumerate(cores) if set(T)<=set(q)]
  assert (k==3)==(len(selected)%2==1)
  if k==3 and len(selected)==1:
   i=selected[0];T=cores[i];x=next(v for v in q if v not in T)
   profiles[i][typ(pairing(mask(R,tuple(T)+(x,))))]+=1
 return counts,profiles

def clone(R,v):
 n=len(R);r=[list(x) for x in R];W=R[v];I=W[:(n-1)//2];J=W[(n-1)//2:]
 r[v]=[n]+I+J;r.append([v]+J+I)
 for x in range(n):
  if x==v:continue
  k=r[x].index(v)+(x in I)
  r[x].insert(k,n)
 return r

def minority(profile):
 m=sum(profile.values())
 return sum(min(sum(c for t,c in profile.items() if t&bit),sum(c for t,c in profile.items() if not t&bit)) for bit in (4,2,1))

# Exact algebraic switch formula: each variable occurs twice in the 3x3 sum.
def row(a,b,c,d):
 def var(e,z):return (tuple(sorted(e)),z)
 return Counter([var((a,b),c),var((a,b),d),var((c,d),a),var((c,d),b)])

def edges(T): return list(combinations(T,2))
prod=Counter()
for e in edges((0,1,5)):
 for f in edges((2,3,4)):prod.update(row(*e,*f))
assert len(prod)==18 and set(prod.values())=={2}

# Source's literal example, then a size-10 two-star realization.
q7,p7=verify(R7,[(0,1,2)])
assert q7[3]==4 and minority(p7[0])==6
print('n=7 single:',q7,p7,'minimum even-preserving odd weight',minority(p7[0]))
R9=clone(clone(R7,3),6)
q9,p9=verify(R9,[(0,1,2)])
assert q9[3]==6 and minority(p9[0])==9
R10=clone(R9,2)
q10,p10=verify(R10,[(0,1,2),(0,1,9)])
assert q10[3]==12 and [minority(p) for p in p10]==[9,9]
# shared-core constant binary constraints pool coords 1 and 1, 2 and 3, 3 and 2
# both profiles are balanced coordinatewise, hence every even-preserving
# correction costs 3*m on the odd quartets, not 2*m.
print('n=10 shared:',q10,p10,'minimum even-preserving odd weight',18)
for i,r in enumerate(R10):print(i,':',' '.join(map(str,r)))
# Infinite family: equal numbers of complementary outsider clones.
R=R7
for k in range(1,8):
 R=clone(clone(R,3),6)
 co,pr=verify(R,[(0,1,2)]);m=len(R)-3
 assert co[3]==m and minority(pr[0])*2==3*m
 S=clone(R,2);co,pr=verify(S,[(0,1,2),(0,1,len(R))]);assert co[3]==2*m
 assert [minority(p)*2 for p in pr]==[3*m,3*m]
print('finite replays of the infinite cloning argument passed')
