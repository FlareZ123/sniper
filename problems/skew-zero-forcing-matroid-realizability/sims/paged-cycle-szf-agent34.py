"""Exact row diagnostics for paged cycles, no external dependencies."""
from itertools import product
from collections import Counter


def model(ts):
    n=len(ts)
    pages=[]; owner=list(range(n)); m=n
    for i,t in enumerate(ts):
        L=list(range(m,m+t)); pages.append(L); owner += [i]*t; m+=t
    return pages,owner


def construct(ts):
    l=len(ts); C=set(range(l)); pages,owner=model(ts)
    R=[set() for _ in owner]
    small=next((i for i,t in enumerate(ts) if t==0),None)
    if small is not None:
        for i,L in enumerate(pages):
            R[i]=C|set(L)
            for x in L:R[x]={i,x}
    else:
        i=next((i for i,t in enumerate(ts) if t==1),None)
        if i is None:return None
        x=pages[i][0];R[i]={i,x};R[x]=C
        for j,L in enumerate(pages):
            if j==i:continue
            R[j]=(C-{i})|{x}|set(L)
            for y in L:R[y]={j,y}
    return R


def cyclic(row,owner,l):
    counts=Counter(owner[v] for v in row)
    # In a parallel extension of the l-cycle, circuits are pairs
    # in a class and transversals of all l classes.
    return len(counts)==l or all(c>=2 for c in counts.values())


def check_rows(ts):
    l=len(ts); pages,owner=model(ts); R=construct(ts)
    mandatory=[set(range(l))]+[{i,x} for i,L in enumerate(pages) for x in L]
    if R is None:
        assert min(ts)>=2
        # All core labels have >2 mandatory memberships, so every pair
        # must be represented by a leaf label. All leaf labels are used.
        assert all(sum(i in C for C in mandatory)>2 for i in range(l))
        assert len(mandatory)-1==len(owner)-l
        return False
    assert all((j in row)==(i in R[j]) for i,row in enumerate(R) for j in range(len(R)))
    assert all(cyclic(row,owner,l) for row in R)
    assert all(C in R for C in mandatory)
    return True


def literal(ts, lengths):
    l=len(ts); pages,owner=model(ts); R=construct(ts)
    E=[(i,(i+1)%l) for i in range(l)]; expansion=[[i] for i in range(l)];v=l
    for x in range(l,len(owner)):
        i=owner[x]; length=lengths[x-l]
        P=[i]+list(range(v,v+length-1))+[(i+1)%l];v+=length-1
        expansion.append(list(range(len(E),len(E)+length)))
        E+=list(zip(P,P[1:]))
    mask=[sum(1<<j for x in row for j in expansion[x]) for row in R]
    # One row per class suffices for literal closure because expanded
    # rows of every member of that series class are identical.
    for S in range(1<<len(E)):
        T=S
        while True:
            old=T
            for row in mask:
                W=row&~T
                if W and not W&(W-1):T|=W
            if T==old:break
        p=list(range(v))
        def root(i):
            while p[i]!=i:i=p[i]
            return i
        for j,(a,b) in enumerate(E):
            if S>>j&1:p[root(a)]=root(b)
        expected=sum(1<<j for j,(a,b) in enumerate(E) if root(a)==root(b))
        assert T==expected,(ts,lengths,S,T,expected)
    return 1<<len(E)


def main():
    profiles=positive=negative=literal_cases=closures=0
    for l in range(3,8):
        for ts in product(range(4),repeat=l):
            ok=check_rows(ts);profiles+=1;positive+=ok;negative+=not ok
            if ok and l<=5 and l+2*sum(ts)<=13:
                closures+=literal(ts,[2]*sum(ts));literal_cases+=1
    for ts,lengths in [((0,2,1),[3,2,4]),((1,2,2),[2,3,2,2,2]),((1,0,1,1),[3,4,2]),((1,1,1,1),[2,2,3,3])]:
        closures+=literal(ts,lengths);literal_cases+=1
    print('PASS profiles',profiles,'realizable',positive,'excluded',negative,'literal graphs',literal_cases,'closures',closures)


if __name__=='__main__':main()
