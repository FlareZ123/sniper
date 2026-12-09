"""Exact regression for skew profile packing and central-label obstruction."""
from collections import Counter
from itertools import combinations, product
from math import comb
import heapq

def profiles_to_code(profiles):
    req=Counter(profiles); code=[]; frontier=['']
    maxd=max((a+c for a,c in req),default=0)
    for d in range(maxd+1):
        nxt=[]
        for w in frontier:
            p=(w.count('1'),w.count('0'))
            if req[p]: req[p]-=1;code.append(w)
            elif d<maxd:nxt.extend([w+'1',w+'0'])
        frontier=nxt
    assert not any(req.values())
    assert Counter((w.count('1'),w.count('0')) for w in code)==Counter(profiles)
    return code

def inequalities(profiles):
    for r in range(max((a for a,c in profiles),default=0)+1):
        for s in range(max((c for a,c in profiles),default=0)+1):
            assert sum(comb(r+s-a-c,r-a) for a,c in profiles if a<=r and c<=s)<=comb(r+s,r)

def unique_rectangles(n):
    m=n-1;U=[0]*m;V=[0]*m;full=(1<<m)-1
    # U V = triangular all-ones matrix. Build bottom to top:
    # each row of U selects disjoint later rows of V.
    def rec(i):
        if i<0:
            yield [(U[k].bit_count() if k<m else 1,
                    sum((V[j]>>(k-1))&1 for j in range(m)) if k else 0)
                   for k in range(n)]
            return
        opts=list(range(i+1,m))
        def choose(k,used,sel):
            if k==len(opts):
                U[i]=(1<<i)|sel;V[i]=(full^((1<<i)-1))^used
                yield from rec(i-1);return
            j=opts[k]
            yield from choose(k+1,used,sel)
            if not (used&V[j]):yield from choose(k+1,used|V[j],sel|(1<<j))
        yield from choose(0,0,0)
    yield from rec(m-1)

def tree_cost(n):
    h=[(1,0,0)];s=0
    for _ in range(n):
        w,a,c=heapq.heappop(h);s+=w
        for x,y in [(a+1,c),(a,c+1)]:heapq.heappush(h,((x+1)*(y+2)-1,x,y))
    return s

def test_profiles():
    for n in range(1,9):
        cnt=0;best=10**9
        for prof in unique_rectangles(n):
            inequalities(prof);profiles_to_code(prof)
            cost=sum(a*(c+1) for a,c in prof)
            assert cost>=tree_cost(n)
            cnt+=1;best=min(best,cost)
        assert best==tree_cost(n)
        print(n,cnt,best,flush=True)

def prefix5():
    E=set()
    def rect(i,B,A):E.update((p,i,q) for p in B for q in A)
    rect(1,[0],[1]);rect(2,[0],[2,3]);rect(2,[1],[2,4])
    rect(3,range(3),[3,4]);rect(4,range(4),[4,5]);rect(5,range(5),[5])
    return E

def build_obstruction():
    i=6;n=12;E=prefix5()
    rev={(0,1,1)}|{(p+1,j+1,q+1) for p,j,q in prefix5()}
    E|={(n-q,n+1-j,n-p) for p,j,q in rev}
    E|={(p,j,q) for j in range(i+1,n+1) for p in range(i) for q in range(j,n+(j==n))}
    fs={0,1,5};ft={2,3,4};gs={6,10,11};gt={7,8,9}
    central={(p,i,q) for p,q in product(fs,gs)}
    central|={(p,i,q) for p,q in product(fs,{7,8})}
    central|={(p,i,q) for p,q in product({2,3},gs)}
    central|={(p,i,q) for p,q in zip(sorted(ft),sorted(gt))}
    assert len(central)==24
    return n,i,E|central

def reachable(E,w,start):
    F={start}
    for j in w:F={q for p,k,q in E if k==j and p in F}
    return F

def coreach(E,w,end):
    G={end}
    for j in reversed(w):G={p for p,k,q in E if k==j and q in G}
    return G

def words(ls):
    ls=list(ls)
    for mask in range(1<<len(ls)):yield [x for j,x in enumerate(ls) if mask>>j&1]

def minimal(F):
    F=set(map(frozenset,F));return {f for f in F if not any(g<f for g in F)}

def tau(F):
    U=sorted(set().union(*F))
    for r in range(len(U)+1):
        for X in combinations(U,r):
            if all(set(X)&f for f in F):return r

def obstruction():
    n,i,E=build_obstruction()
    for w in words(range(1,n+1)):
        if w:assert w[-1] in reachable(E,w,0),w
    F=minimal(reachable(E,w,0)&set(range(i)) for w in words(range(1,i)))
    G=minimal(coreach(E,w+[n],n)&set(range(i,n)) for w in words(range(i+1,n)))
    assert F==set(map(frozenset,[{0},{1},{5},{2,3},{2,4},{3,4}]))
    assert G==set(map(frozenset,[{6},{10},{11},{7,8},{7,9},{8,9}]))
    assert tau(F)==tau(G)==5
    central={(p,j,q) for p,j,q in E if j==i}
    assert all(any(p in f and q in g for p,j,q in central) for f,g in product(F,G))
    assert all(any(not any(p in f and q in g for p,j,q in central-{e}) for f,g in product(F,G)) for e in central)
    print('actual local rectangularization obstruction',n,i,len(E),len(central),tau(F)*tau(G),flush=True)

if __name__=='__main__':
    obstruction();test_profiles()
