import check_golay16 as g
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching

def verify(name,n,gen,plus,minus):
    ds=np.array(g.distances(n,gen,plus),dtype=np.int8)
    gen=np.array(gen,dtype=np.int32)
    if n==729:
        ad=np.array([[plus(x,y) for y in range(n)] for x in range(n)],dtype=np.int16)
        sub=np.array([[minus(x,y) for y in range(n)] for x in range(n)],dtype=np.int16)
        plusv=lambda a,b:ad[a,b]
        subv=lambda a,b:sub[a,b]
    else:
        plusv=subv=np.bitwise_xor
    count=0
    for y in range(1,n):
        D=ds[y]; right=plusv(y,gen)
        for layer,wit in [(D,D-1),(D+1,D)]:
            L=gen[ds[subv(y,gen)]==layer]; R=right[ds[right]==layer]
            assert len(L)==len(R)
            if not len(L):continue
            M=csr_matrix(ds[subv(L[:,None],R[None,:])]==wit)
            perm=maximum_bipartite_matching(M,perm_type='column')
            assert len(perm)==len(L) and min(perm)>=0 and len(set(perm))==len(R),(name,y,layer)
            assert all(ds[subv(L,R[perm])]==wit)
            count+=len(L)
    print(name,n-1,'all differences verified;',count,'matching edges',flush=True)

h23,h22=g.binary_golay();tg,tp,tm=g.ternary_golay()
verify('ternary',729,tg,tp,tm)
xor=lambda a,b:a^b
for n,h in [(1024,h22),(2048,h23)]:
    verify(str(n)+' base',n,h,xor,xor)
    ds=g.distances(n,h,xor)
    verify(str(n)+' distance2',n,[i for i in range(n) if ds[i]==2],xor,xor)
