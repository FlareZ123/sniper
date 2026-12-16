"""Exact one-coordinate enumeration and tensor-power neighbourhood counts.
This does not enumerate the enormous synchronised tuple poset directly."""
from itertools import product
from collections import Counter, defaultdict

def kernel(f):
    first={}
    return tuple(first.setdefault(a,i) for i,a in enumerate(f,1))
def minima(p):return tuple(sorted(set(p)))
def counts(n):
    groups=defaultdict(Counter)
    for f in product(*(range(1,i+1) for i in range(1,n+1))):
        p=kernel(f);groups[minima(p)][p]+=1
    return groups
def refines(p,q):
    return all(p[i-1]==p[q[i-1]-1] for i in range(1,len(p)+1))
def event(p,j):
    return all(p[i-1]!=p[j-1] for i in range(j+1,len(p)+1))
def certificate(n,j,ell):
    groups=counts(n);source=[(1,2),(1,3)]
    A=[];R2=[];R3=[];G=[]
    for M,P in sorted(groups.items()):
        w=sum(P.values())
        if len(M)==2:R2.append(w)
        if M in source:
            a=sum(c for p,c in P.items() if event(p,j));A.append((w,a))
        if len(M)==3:
            R3.append(w)
            good=0
            for q,c in P.items():
                if any(set(M0)<=set(M) and any(event(p,j) and refines(p,q) for p in groups[M0]) for M0 in source):
                    good+=c
            G.append((M,w,good))
    a=sum(w**ell-(w-v)**ell for w,v in A)
    N=sum(w**ell-(w-g)**ell for M,w,g in G)
    r2=sum(w**ell for w in R2);r3=sum(w**ell for w in R3)
    print(n,j,ell,"source",a,"R2",r2,"neighbors",N,"R3",r3,"deficit",a*r3-N*r2)
    assert a*r3>N*r2
    if (n,j,ell)==(8,5,15):
        assert A==[(64,8),(64,8)]
        assert R2==[64,64,48,32,20,12,7]
        assert R3==[243,324,324,288,240,192,324,324,288,240,192,243,216,180,144,144,120,96,75,60,36]
        assert N<=r3-2*300**ell
        assert a*r3>(r3-2*300**ell)*r2
if __name__=="__main__":
    for parameters in [(6,4,26),(7,4,15),(8,5,14),(8,5,15)]:
        certificate(*parameters)
