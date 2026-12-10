"""Exact r=11 mixed concurrent obstruction over F_17 (one heavy slope).
Every fit permits one arbitrary exceptional slope. Missing directions 0,1,infinity
can be chosen by a projective base change before the test.
"""
from itertools import combinations
P=17
inv=[0]+[pow(i,-1,P) for i in range(1,P)]
def prod(a):
 r=1
 for z in a:r=r*z%P
 return r
def lagrange(x,y,t):
 return sum(y[i]*prod((t-x[j])*inv[(x[i]-x[j])%P]%P for j in range(len(x)) if j!=i) for i in range(len(x)))%P
def fit(x,y,k,m):
 # Among the first k+1+m points, at least k+1 must agree.
 for I in combinations(range(k+1+m),k+1):
  a=[x[i] for i in I];b=[y[i] for i in I]
  if sum(lagrange(a,b,t)==z for t,z in zip(x,y))>=len(x)-m:return True
 return False
im=[set((pow(s,-1,P)-b*s)%P for s in range(1,P)) for b in range(P)]
cover=max(sum(set(H)<=I for I in im) for H in combinations(range(P),5))
assert cover==3
print('hyperbola: 6188 missing-height sets, max cover',cover)
mid=cub=0
for ts in combinations(range(2,17),11):
 ws=[inv[prod((t-u)%P for u in ts if t!=u)] for t in ts]
 for a,b in [(1,b) for b in range(P)]+[(0,1)]:
  ls=[(a+b*t)%P for t in ts];x=[t for t,l in zip(ts,ls) if l];y=[w*w*l**4%P for w,l in zip(ws,ls) if l]
  mid+=1
  assert not fit(x,y,2,1),(ts,a,b)
 vals=[pow(w,5,P) for w in ws]
 cub+=1
 assert not fit(ts,vals,3,1),ts
assert (mid,cub)==(24570,1365)
print('middle',mid,'cubic',cub,'survivors 0')
