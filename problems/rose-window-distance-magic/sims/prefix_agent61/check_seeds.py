"""Exact replay of the prefix-syzygy sparse seed theorem."""
from collections import Counter
from math import gcd

# Match the repository's linked-frame convention, not a separately permuted Hadamard basis.
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'residue_agent61'))
from residue_complete import frames,labels

def seed(u,v,odd=False):
    a,b,c,d=u; A,B,C,D=v
    g,h=c-a,d-b; j,k=C-A,D-B
    assert min(g,h,j,k)>0 and c<b and C<B
    assert a%2==b%2==0 and A%2==B%2==1 and (g+h)%2==(j+k)%2==1
    F=frames(u)+frames(v)
    assert all(all(f) and len(set(map(abs,f)))==4 for f in F)
    assert gcd(*u,*v)==1
    T=[(0,2*z+2*i+1) for z,e in ((A,j),(B,k)) for i in range(e)]
    T += [(3,-2*z-2*i-1) for z,e in ((a,g),(b,h)) for i in range(e)]
    L=[x for t,z in T for x in labels(F[t],z)]
    M=[]
    for z,e in ((a,g),(b,h)):
        for w,f in ((A,j),(B,k)):
            for p in (z+w,-z-w-e-f,w-z-e,z-w-f):
                M.extend(2*i+1 for i in range(p,p+e+f))
    assert Counter(M)==Counter(L)
    if odd:T += [(t,0) for t in (1,2,4,5)]
    S=[(x,i) for i,(t,z) in enumerate(T) for x in labels(F[t],z)]
    P=dict(S)
    assert len(S)==len(P) and set(P)==set(-x for x in P)
    counts=Counter(t for t,z in T)
    if odd:assert all(counts[t]%2 for t in range(6))
    adj=[set() for _ in T]
    for x,i in S:adj[i].add(P[-x])
    seen=set();sizes=[]
    for i in range(len(T)):
        if i in seen:continue
        Q=[i];seen.add(i)
        for k in Q:
            for j in adj[k]-seen:seen.add(j);Q.append(j)
        sizes.append(len(Q))
    print(u,v,'counts',tuple(counts[t] for t in range(6)),'labels',len(P),'max',max(map(abs,P)),'components',sizes)
if __name__=='__main__':
    seed((4,22,6,23),(3,17,4,19))
    seed((48,128,49,132),(57,145,58,149))
    seed((8,22,9,24),(35,73,36,79),True)
