"""Rank-8 projection cuts for rank 9: extend by the largest of three
omitted vertices. The 25-element induced LP obeys rank-8 stability.
All rows average over literal (extension vertex, omitted pair) choices.
"""
import numpy as np
from scipy.sparse import coo_matrix,vstack
from math import comb,prod
from itertools import combinations_with_replacement
def linkrows(L,A,W,s,x,top=10,delta=(229,2560000)):
    assert sum(L)==28 and L[:2]==[1,1]
    L=np.asarray(L,dtype=np.int64);AA=np.asarray(A,dtype=np.int64);N=len(A)
    p,d=delta; target=591261
    candidates=[]
    for e in range(3,len(L)):
        for i,j in combinations_with_replacement(range(2,e),2):
            v=np.zeros(len(L),np.int64);v[i]+=1;v[j]+=1;v[e]+=1
            if np.any(v>L):continue
            den=int(L[e])*prod(comb(int(L[k]-(k==e)),int(v[k]-(k==e))) for k in range(len(L)))
            if not den:continue
            coef=W.copy()*AA[:,e]
            for k in set((i,j)):
                kk=(i==k)+(j==k);avail=L[k]-AA[:,k]
                if kk==1:coef*=avail
                else:coef*=avail*(avail-1)//2
            assert int(coef[:s].sum())==den*target
            c=coef.copy()*(d+p);c[:s]=coef[:s]*(d-p);rhs=(d-p)*den*target
            g=np.gcd.reduce(np.append(c,rhs));c//=g;rhs//=g
            vio=float(c@x-rhs)/max(1,rhs)
            if vio>1e-10:candidates.append((vio,c,rhs,(e,i,j)))
    candidates.sort(key=lambda t:-t[0]);candidates=candidates[:top]
    print('rank8 link cuts',len(candidates),'best',[(t[0],t[3]) for t in candidates[:3]],flush=True)
    rr=[];cc=[];vv=[];bb=[]
    for _,c,rhs,_ in candidates:
        j=len(bb);nz=np.flatnonzero(c);rr.extend([j]*len(nz));cc.extend(nz.tolist());vv.extend(c[nz].tolist());bb.append(rhs)
    M=coo_matrix((np.array(vv,dtype=np.int64),(rr,cc)),shape=(len(bb),N)).tocsr()
    return M,np.array(bb,dtype=np.int64)
def add_linkcuts(M,b,L,A,W,s,x,top=10):
    C,d=linkrows(L,A,W,s,x,top)
    return vstack([M,C],format='csr'),np.concatenate([b,d])
