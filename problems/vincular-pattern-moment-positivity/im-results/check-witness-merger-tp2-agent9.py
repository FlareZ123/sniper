from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache

assert 1-F(3,2)/F(121,100)**2 >= -F(1,40)
assert 1-F(148,100)/F(123,100)**2 >= F(1,50)
assert F(274,100)+1+F(3,2)/F(121,100) <= 5
assert F(121,100)*F(124,100) >= F(3,2)
assert F(454,1000)**2/2-F(23,1000)**2/2-(F(454,1000)+F(23,1000))/20000 >= F(102,1000)
assert 3*(F(23,1000)+F(1,10000)) <= F(7,100)
assert F(957,1000)/(F(274,100)-F(1434,1000)+F(1,10000)) >= F(73,100)
assert F(102,70)*F(73,100) >= F(21,20)
assert F(21,20)**31-1 > F(5,2)
print('exact constant inequalities PASS')

@lru_cache(None)
def f(e,d,t):
    return factorial(t)*comb(t-e,d) if t>=e+d else 0
num=0
for ea in range(8):
  for da in range(12):
    ma=ea+da
    for eb in range(8):
      for db in range(da+1):
        mb=eb+db
        if ma>=mb:continue
        for t in range(mb,mb+12):
          x0,x1,x2=[f(ea,da,t+i) for i in range(3)]
          y0,y1,y2=[f(eb,db,t+i) for i in range(3)]
          assert x2*y0*y1+x0*y1*y2>=2*x1*y0*y2
          num+=1
print('new convex-ratio comparisons:',num)

from itertools import combinations
from collections import defaultdict
@lru_cache(None)
def prob(v,marks,cls):
    pred=[0]*v
    for p,h in marks:
        a,b=h,h+1
        pred[a]|=1<<p;pred[b]|=1<<p
        if cls==1:pred[b]|=1<<a
        else:pred[a]|=1<<b
    dp=[0]*(1<<v);dp[0]=1
    for s,x in enumerate(dp):
        if not x:continue
        for i in range(v):
            if not (s>>i&1) and not (pred[i]&~s):dp[s|1<<i]+=x
    return F(dp[-1],factorial(v))
num=0;groupchecks=0
for j in range(1,4):
  for cls in (1,2):
    C=defaultdict(F)
    for v in range(3,3*j+1):
      allmarks=[(p,h) for h in range(1,v-1) for p in range(h)]
      for marks in combinations(allmarks,j):
        active={x for p,h in marks for x in (p,h,h+1)}
        if len(active)!=v:continue
        edges={h for p,h in marks}; e=len(edges);d=v-e
        p0=prob(v,marks,cls)
        if not p0:continue
        C[e,d]+=p0
        endpoints={x for h in edges for x in (h,h+1)}
        stand={p:[h for pp,h in marks if pp==p] for p in active-endpoints}
        singles=[p for p,hs in stand.items() if len(hs)==1]
        for p,q in combinations(sorted(singles),2):
            if stand[p]==stand[q]:continue
            def ix(x):return x-(x>q)
            mm=tuple(sorted((ix(p if a==q else a),ix(h)) for a,h in marks))
            assert len(set(mm))==j
            assert prob(v-1,mm,cls)>=p0
            num+=1
    for (e,d),value in C.items():
        delta=2*j-d
        if j-2*delta<2:continue
        safe=comb(j-2*delta,2)-comb(delta+1,2)
        if safe<=0:continue
        assert 2*(e+d)*(delta+1)*C[e,d-1]>=safe*value
        groupchecks+=1
print('weighted witness merges:',num,'group inequalities:',groupchecks)
