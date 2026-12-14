"""Exact necessary (and squarefree-full-size sufficient) real-root test.

Uses the real-root Hermite matrix on reciprocal roots, scaled to integral
Newton sums. Any negative principal determinant certifies non-real roots.
"""
def hermite_violation(g,cap=12):
    n=len(g)-1;N=min(n,cap)
    if N<2:return None
    a=g[0]
    b=[1]+[g[j]*a**(j-1) for j in range(1,len(g))]
    P=[n]
    for k in range(1,2*N-1):
        if k<=n:P.append(-sum(b[j]*P[k-j] for j in range(1,k))-k*b[k])
        else:P.append(-sum(b[j]*P[k-j] for j in range(1,n+1)))
    # Bareiss elimination simultaneously obtains all leading principal minors.
    A=[[P[i+j] for j in range(N)] for i in range(N)]
    prev=1
    for k in range(N):
        pivot=A[k][k]
        if pivot<0:return {'order':k+1,'determinant':pivot}
        if pivot==0:return None # repeated roots need semidefinite handling
        if k==N-1:break
        for i in range(k+1,N):
            for j in range(i,N):
                x=(A[i][j]*pivot-A[i][k]*A[k][j])//prev
                A[i][j]=x;A[j][i]=x
        prev=pivot
    return None

if __name__=='__main__':
 import sys,time,random,json
 from weighted_tree_search import gamma_tree,newton_violation,lc_violation
 seed,count,maxr,maxm,maxd,cap=map(int,sys.argv[1:]); rng=random.Random(seed);started=time.time()
 for n in range(count):
  r=rng.randint(2,maxr)
  if n%4==0:pairs=[(0,v) for v in range(1,r)]
  elif n%4==1:pairs=[(v-1,v) for v in range(1,r)]
  else:pairs=[(rng.randrange(v),v) for v in range(1,r)]
  edges=[(u,v,rng.randint(1,maxm)) for u,v in pairs]
  d=[rng.randint(0,maxd) for _ in range(r)]
  g=gamma_tree(edges,d)
  viol=newton_violation(g) or hermite_violation(g,cap)
  if viol:
   print(json.dumps({'edges':edges,'d':d,'gamma':g,'violation':viol}),flush=True);break
  if n%100==99:print(json.dumps({'completed':n+1,'elapsed':time.time()-started}),flush=True)
 else:print(json.dumps({'completed':count,'seed':seed,'maxr':maxr,'maxm':maxm,'maxd':maxd,'cap':cap,'elapsed':time.time()-started}),flush=True)
