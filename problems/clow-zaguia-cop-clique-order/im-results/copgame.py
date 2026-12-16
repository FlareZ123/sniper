import itertools as it

def cop_win(adj,k,verbose=False):
 n=len(adj)
 N=[set(row)|{v} for v,row in enumerate(adj)]
 C=list(it.combinations_with_replacement(range(n),k));ix={p:i for i,p in enumerate(C)}
 M=[{ix[tuple(sorted(q))] for q in it.product(*(N[c] for c in p))} for p in C]
 safe=[set(range(n)).difference(*(N[c] for c in p)) for p in C]
 R=[s.copy() for s in safe];t=0
 while True:
  W=[{r for r in R[i] if all(N[r]&R[j] for j in M[i])} for i in range(len(C))]
  if W==R:break
  R=W;t+=1
 if verbose:print('iterations',t,'safe states',sum(map(len,safe)),'winning states',sum(map(len,R)))
 return any(not x for x in R),R
