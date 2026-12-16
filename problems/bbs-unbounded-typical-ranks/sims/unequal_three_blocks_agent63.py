# Diagnostic only: generic normal-space ranks over F_1009.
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
        k=r+nz[0];M[[r,k]]=M[[k,r]]
        M[r]=M[r]*pow(int(M[r,j]),-1,p)%p
        M[r+1:]=(M[r+1:]-M[r+1:,j:j+1]*M[r:r+1])%p
        r+=1
        if r==len(M):break
    return r
count=0
for c in range(1,5):
    for b in range(c,6):
        for a in range(b,7):
            T=a+b+c
            for q in range(1,T+2):
                ds=0 if q<=max(a,T//2) else (2*q-T)**2-sum(max(0,q-T+d)**2 for d in [a,b,c])
                rows=[]
                for d in [a,b,c]:
                    U=rng.integers(0,p,(d,q));V=rng.integers(0,p,(d,q))
                    rows.extend(np.einsum('ij,kl->ikjl',U,V).reshape(-1,q*q))
                actual=rank(rows)
                assert actual==q*q-ds,(a,b,c,q,actual,q*q-ds)
                count+=1
print('PASS',count,'independent finite-field rank diagnostics; not a proof')
