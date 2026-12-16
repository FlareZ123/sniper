"""Exact certificates of minimum positive output length for the 52 shell candidates.
No optimization, floating-point operation, or external data is needed.
"""
import collections, itertools as it
from pathlib import Path
import numpy as np
import sympy as sp
from mak_moments_agent14 import main as moment_data, null, features
from mak_macro_shells_agent14 import h0_matrix
from verify_shell_positive14 import parse, design

def main():
    p,N,Q,b,K,V,A=moment_data();_,pv,_=null(Q);J=N*K;L,pv1,_=null(J.T*sp.Matrix(A[4][np.ix_(p,p)]-A[3][np.ix_(p,p)])*J)
    Z=sp.Matrix.hstack(sp.eye(32)[:,list(pv)],K[:,list(pv1)],K*L);assert abs(Z.det())==1
    X=np.zeros((50,15),dtype=np.int64);X[p,:]=np.array(N*Z[:,:15],dtype=np.int64);H=h0_matrix()
    root=Path(__file__).parent;raw=[];qs=[]
    for line in (root/'shell_positive14.txt').read_text().splitlines():
        if not line or line.startswith('#'):continue
        q,s,_=line.split('|');u=np.array(list(map(int,s.split())),dtype=np.int64);assert len(u)==34
        raw.append(X@u[:15]+H@u[15:]);qs.append(int(q))
    assert len(raw)==52
    # Entire nonnegative real output cone of length at most three, including
    # all cubic terms, both endpoint flags, all adjacency masks, and short-only terms.
    cols=[(k,m,l,r,p) for k in range(1,4) for m in range(1<<(k-1)) for l,r in it.product(range(2),repeat=2) for p in it.permutations(range(k))]
    assert len(cols)==116
    words=[w for n in range(4,8) for w in it.permutations(range(n))];ix={w:i for i,w in enumerate(words)};ci={c:i for i,c in enumerate(cols)}
    W=np.array([features(w) for w in words]);F=W[:,50,None]+W[:,:50]@np.array(raw).T
    A=np.concatenate([design(n,cols,np.array(list(it.permutations(range(n))),dtype=np.int8)) for n in range(4,8)]).astype(np.int64)
    assert len(words)==5904;seen=set();count=collections.Counter();maxcoef=0
    for line in (root/'minimum3_certificates.txt').read_text().splitlines():
        if not line or line.startswith('#'):continue
        i,mode,*terms=line.split();i=int(i)-1;assert 0<=i<52 and i not in seen;seen.add(i)
        if mode=='P':
            v=np.zeros(len(cols),dtype=np.int64)
            for term in terms:
                co,c=parse(term);assert c in ci;v[ci[c]]+=co
            assert np.array_equal(A@v,F[:,i]);count[qs[i],3]+=1
        elif mode=='D':
            # Python integers avoid any overflow in checking inequalities.
            v=np.zeros(len(words),dtype=object)
            for term in terms:
                co,w=term.split(':');co=int(co);w=tuple(int(x)-1 for x in w);assert w in ix;v[ix[w]]+=co;maxcoef=max(maxcoef,abs(co))
            assert min(v@A)>=0 and v@F[:,i]<0;count[qs[i],4]+=1
        else:raise ValueError(mode)
    assert len(seen)==52 and dict(count)=={(48,3):10,(72,3):9,(72,4):9,(96,4):2,(120,3):5,(120,4):9,(144,4):8}
    print('PASS 52 candidates, 116 patterns, 5904 words; 24 positive triples and 28 exact separation certificates; max dual coefficient',maxcoef)
    print('Counts by (shell,minimum length):',sorted(count.items()))
if __name__=='__main__':main()
