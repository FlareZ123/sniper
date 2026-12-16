"""Exact direct tree/profile check. Requires networkx; all arithmetic integer."""
from collections import defaultdict
from functools import lru_cache
from itertools import product, combinations
import sys
import networkx as nx

def mul(A,B):
    C=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B): C[i+j]+=a*b
    return tuple(C)

@lru_cache(None)
def local(lengths):
    a=[0]*(sum(lengths)-len(lengths)+2)
    for white in product(*(range(l+1) for l in lengths)):
        if sum(w==l for w,l in zip(white,lengths))<=1:
            a[sum(white)]+=1
    return tuple(a)

def poly(T):
    leaves=[v for v in T if T.degree(v)==1]
    branch={v for v in T if T.degree(v)>=3}
    assert branch
    groups=defaultdict(list)
    for v in leaves:
        prev=None; w=v; L=0
        while w not in branch:
            nxt=next(u for u in T[w] if u!=prev)
            prev,w=w,nxt; L+=1
        groups[w].append(L)
    c=len(T)-sum(sum(ls) for ls in groups.values())
    Q=(1,); profile=[]
    for ls in groups.values():
        ls=tuple(sorted(ls)); Q=mul(Q,local(ls)); profile.append(ls)
    return Q,tuple(sorted(profile)),c

def direct(T):
    n=len(T); V=set(T); ans=[0]*(n+1)
    for k in range(1,n+1):
        for S in combinations(V,k):
            X=set(S)
            if not nx.is_connected(T.subgraph(X)): continue
            while True:
                R=set()
                for v in X:
                    W=set(T[v])-X
                    if len(W)==1:R.update(W)
                if not R:break
                X.update(R)
            if X==V:ans[n-k]+=1
    while ans and not ans[-1]:ans.pop()
    return tuple(ans)

def expected(p,s):
    d,r=divmod(p,3)
    L=lambda g:(1,)*g
    q=lambda g,e:tuple([1+e//g]*(g-e%g)+[2+e//g]*(e%g))
    def P(*groups):return tuple(sorted(groups))
    if s<=d:
        a,b=divmod(p,s)
        return {P(*([L(a)]*(s-b)+[L(a+1)]*b))}
    if s==d+1:
        if r==0:return {P(*([L(3)]*(d-1)+[q(3,1)]))}
        if r==1:return {P(*([L(3)]*(d-1)+[L(2)]*2)), P(*([L(3)]*(d-1)+[q(4,1)]))}
        return {P(*([L(3)]*d+[L(2)]))}
    if s==d+2:
        if r==0:return {P(*([L(3)]*(d-2)+[q(3,1)]*2))}
        if r==1:return {P(*([L(3)]*(d-1)+[q(4,2)]))}
        return {P(*([L(3)]*(d-1)+[L(2),q(3,1)]))}
    return set()

def unique(p,s):
    if p<=6:return s<=p//3+2
    if p==7:return s in (1,2,4)
    return s in (1,2) or s==3 and p%3==0

def run(nmax=17,brute=10):
    ntrees=ndirect=nclasses=0
    for n in range(6,nmax+1):
        classes=defaultdict(list)
        for T in nx.nonisomorphic_trees(n):
            p=sum(T.degree(v)==1 for v in T)
            if p<5:continue
            F,P,c=poly(T)
            if n<=brute:
                assert F==direct(T),(n,p,F,direct(T));ndirect+=1
            classes[p].append((F,P,c));ntrees+=1
        for p,records in sorted(classes.items()):
            s=n-p;nclasses+=1
            envelope=tuple(max(F[i] if i<len(F) else 0 for F,P,c in records) for i in range(s+1))
            greatest=[(P,c) for F,P,c in records if F==envelope]
            E=expected(p,s)
            assert {P for P,c in greatest}==E,(n,p,E,greatest,envelope)
            assert all(len(P)==c for P,c in greatest)
            assert (len(greatest)==1)==unique(p,s),(n,p,len(greatest))
        print(n,len(classes),sum(map(len,classes.values())),flush=True)
    print('PASS',ntrees,'unlabelled trees;',nclasses,'(n,p) classes;',ndirect,'direct connected forcing checks')
if __name__=='__main__':run(*(int(x) for x in sys.argv[1:]))
