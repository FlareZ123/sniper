import numpy as np
import itertools
from scipy.linalg import eigh

def eval2(n, edges):
    I=np.eye(n)
    L=2*I-np.roll(I,1,axis=0)-np.roll(I,-1,axis=0)
    for i,j in edges:
        L[i,i]+=1;L[j,j]+=1;L[i,j]-=1;L[j,i]-=1
    return eigh(L,eigvals_only=True,subset_by_index=[1,1])[0]

def candidate(n):
    m,r=divmod(n,4)
    gaps=tuple(m+(i<r) for i in range(4))
    a,b,c=np.cumsum(gaps)[:3]
    return eval2(n,[(0,b),(a,c)]),gaps

def orbit(gaps):
    return {gaps[i:]+gaps[:i] for i in range(4)} | {gaps[::-1][i:]+gaps[::-1][:i] for i in range(4)}

def run(nmax=30):
    count=0
    for n in range(4,nmax+1):
        target,gaps=candidate(n)
        opt=set()
        for a,b,c in itertools.combinations(range(1,n),3):
            for ty,E in enumerate([[(0,b),(a,c)],[(0,a),(b,c)],[(0,c),(a,b)]]):
                if any((v-u)%n in [1,n-1] for u,v in E):continue
                val=eval2(n,E);count+=1
                assert val<=target+1e-8,(n,ty,E,val,target)
                if abs(val-target)<1e-8:opt.add((ty,(a,b-a,c-b,n-c)))
        for a,b in itertools.combinations(range(2,n-1),2):
            val=eval2(n,[(0,a),(0,b)]);count+=1
            assert val<target-1e-8,(n,a,b,val,target)
        assert opt=={(0,g) for g in orbit(gaps)},(n,opt,gaps)
    print("PASS all",count,"endpoint-order representatives, n=4..",nmax)
if __name__=="__main__":run()
