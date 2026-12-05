# Diagnostic only; theorem is analytic.
import itertools, math
import numpy as np
p=1009
rng=np.random.default_rng(6320261205)
def rank(M):
    M=np.array(M,dtype=np.int64)%p
    if not M.size:return 0
    r=0
    for j in range(M.shape[1]):
        nz=np.flatnonzero(M[r:,j])
        if not len(nz):continue
        k=r+nz[0];M[[r,k]]=M[[k,r]];M[r]=M[r]*pow(int(M[r,j]),-1,p)%p
        M[r+1:]=(M[r+1:]-M[r+1:,j:j+1]*M[r:r+1])%p
        r+=1
        if r==len(M):break
    return r
def feasible(sizes,q):
    a,b,c=sorted([*sizes,0,0],reverse=True)[:3]
    if q<=a:return True
    if q<=b+c:return sum(k*k for k in sorted(sizes,reverse=True)[3:])>=max(0,2*q-a-b-c)**2
    h=q-a
    return sum(k*k-max(0,k-h)**2 for k in sorted(sizes,reverse=True)[1:])>=q*q-a*a
def normal(sizes,q):
    rows=[]
    for d in sizes:
        U=rng.integers(0,p,(d,q));V=rng.integers(0,p,(d,q))
        rows.extend(np.einsum('ij,kl->ikjl',U,V).reshape(-1,q*q))
    return rank(rows)
cases=tests=retry=0
for m in range(1,9):
    for sizes in itertools.combinations_with_replacement(range(1,6),m):
        vals=[feasible(sizes,q) for q in range(sum(sizes)+1)]
        Q=max(i for i,v in enumerate(vals) if v)
        assert vals==[i<=Q for i in range(len(vals))],(sizes,vals)
        for q in [Q,Q+1]:
            if q>sum(sizes):continue
            got=normal(sizes,q)==q*q
            if feasible(sizes,q) and not got:
                retry+=1;got=any(normal(sizes,q)==q*q for _ in range(3))
            assert got==feasible(sizes,q),(sizes,q,got)
            tests+=1
        cases+=1
    print('m',m,'cases',cases,'tests',tests,'finite-field retries',retry,flush=True)
print('PASS',cases,'patterns',tests,'rank diagnostics; theorem analytic')
