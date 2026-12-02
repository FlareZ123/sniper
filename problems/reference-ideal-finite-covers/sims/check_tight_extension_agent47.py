"""Exhaustive diagnostics for the synchronized-threshold tight extension theorem."""
from itertools import product, combinations


def meet(a,b): return tuple(map(min, zip(a,b)))
def join(a,b): return tuple(map(max, zip(a,b)))
def dist(a,b): return sum(abs(x-y) for x,y in zip(a,b))


def extension(T, k):
    T=sorted(T)
    lo=tuple(min(x[j] for x in T) for j in range(k))
    hi=tuple(max(x[j] for x in T) for j in range(k))
    E=[(j,s) for j in range(k) for s in range(lo[j]+1,hi[j]+1)]
    S=[sum(1<<i for i,x in enumerate(T) if x[j]>=s) for j,s in E]
    D=[sum(1<<i for i,a in enumerate(S) if (a|b)==a and (a!=b or i<r))
       for r,b in enumerate(S)]
    U=set()
    for mask in range(1<<len(E)):
        if any((mask>>i)&1 and D[i]&~mask for i in range(len(E))):
            continue
        x=list(lo)
        for i,(j,_) in enumerate(E):
            if mask>>i&1: x[j]+=1
        U.add(tuple(x))
    return U


def verify(T,k):
    if not T: return None
    if any(meet(a,b) not in T or join(a,b) not in T for a,b in combinations(T,2)):
        return None
    for j in range(k):
        a={x[j] for x in T}
        if len(a)!=max(a)-min(a)+1: return None
    U=extension(T,k)
    assert T<=U
    assert all(meet(a,b) in U and join(a,b) in U for a,b in combinations(U,2))
    err=max(min(dist(u,t) for t in T) for u in U)
    assert err<=k//2
    for a,b in combinations(sorted(U),2):
        if any(x>y for x,y in zip(a,b)): continue
        x=a
        while x!=b:
            cand=[tuple(v+(i==j) for i,v in enumerate(x)) for j in range(k) if x[j]<b[j]]
            x=next((v for v in cand if v in U),None)
            assert x is not None
    add=sorted(U-T)
    if len(add)<=10:
        lo=tuple(min(x[j] for x in T) for j in range(k))
        hi=tuple(max(x[j] for x in T) for j in range(k))
        E=[(j,s) for j in range(k) for s in range(lo[j]+1,hi[j]+1)]
        for mask in range((1<<len(add))-1):
            A=T|{x for i,x in enumerate(add) if mask>>i&1}
            if any(meet(a,b) not in A or join(a,b) not in A for a,b in combinations(A,2)): continue
            supports=[frozenset(x for x in A if x[j]>=s) for j,s in E]
            assert len(supports)!=len(set(supports))
    return err, len(U)


def main():
    total=0
    for dims in [(3,3),(2,2,2),(2,2,2,2),(3,3,2)]:
        grid=list(product(*(range(d) for d in dims)))
        k=len(dims); count=mx=0; ideal_counts=0
        for m in range(1,1<<len(grid)):
            T={x for i,x in enumerate(grid) if m>>i&1}
            res=verify(T,k)
            if res is not None:
                count+=1; mx=max(mx,res[0]); ideal_counts+=res[1]
        total+=count
        print(dims, 'valid sublattices',count, 'extension vertices',ideal_counts,'max Hausdorff error',mx,flush=True)
    print('PASS',total,'sublattices',flush=True)
    for k in range(1,10):
        T={(0,)*k,(1,)*k}
        U=extension(T,k)
        assert max(min(dist(u,t) for t in T) for u in U)==k//2
    print('Sharp diagonal examples through k=9: PASS')

if __name__=='__main__':main()
