from itertools import combinations, permutations
N=13
EDGES='0,6 0,7 0,8 0,9 0,10 0,11 1,4 1,5 1,7 1,8 2,4 2,10 2,11 2,12 3,5 3,6 3,8 3,9 3,11 3,12 4,6 4,7 4,8 4,10 4,12 5,7 5,9 5,12 6,7 6,10 6,11 6,12 7,8 7,11 7,12 8,9 8,11'
E={tuple(map(int,e.split(','))) for e in EDGES.split()}
P=list(combinations(range(6),2)); idx={p:i for i,p in enumerate(P)}
def mask(es):
 return sum(1<<idx[tuple(sorted(e))] for e in es)
patterns={mask((p[i],p[3+j]) for i in range(3) for j in range(i,3)) for p in permutations(range(6))}
assert len(patterns)==360
pairs=list(combinations(range(N),2))
C=list(combinations(range(N),6)); sps=[list(combinations(s,2)) for s in C]
W={p:[] for p in pairs};bad=[]
for s,ps in zip(C,sps):
 code=sum((p in E)<<i for i,p in enumerate(ps))
 if code in patterns:bad.append(s)
 for i,p in enumerate(ps):
  if code^(1<<i) in patterns:W[p].append(s)
assert not bad and all(W.values())
print('PASS',N,len(E),len(patterns),len(C),len(W),min(map(len,W.values())),sum(map(len,W.values())))
print('ADJ',','.join(str(sum(1<<v for v in range(N) if tuple(sorted((u,v))) in E)) for u in range(N)))
# ordered labels for every pair
with open('half13_witnesses.txt','w') as f:
 for p,ss in W.items():
  H=E^{p}
  for v in permutations(ss[0]):
   if all((tuple(sorted((v[i],v[j]))) in H)==(i<3<=j and i<=j-3) for i,j in P):
    print(*p,*v,len(ss),file=f);break
  else:raise AssertionError(p)
