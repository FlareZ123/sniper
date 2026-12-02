from itertools import permutations
from random import Random

def cycles(n,edges):
    out=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges): out[u].append((v,i))
    ans=[]
    for s in range(n):
        def dfs(u,seen,es):
            for v,i in out[u]:
                if v==s: ans.append(tuple(es+[i]))
                elif v>s and v not in seen: dfs(v,seen|{v},es+[i])
        dfs(s,{s},[])
    return ans

def strong(n,E):
    for rev in (0,1):
        seen={0}
        for _ in range(n):
            for a,b in E:
                u,v=(b,a) if rev else (a,b)
                if u in seen: seen.add(v)
        if len(seen)!=n:return False
    return True

def exact(m,C,L,K):
    if any(sum(L[i] for i in c)>K for c in C):return None
    incidence=[[] for _ in range(m)]
    for j,c in enumerate(C):
        for i in c: incidence[i].append(j)
    order=sorted(range(m),key=lambda i:-len(incidence[i]))
    rem=[sum(L[i] for i in c) for c in C]
    sums=[0]*len(C);cnt=list(map(len,C));x=[0]*m
    def dfs(k):
        if k==m:return tuple(x) if all(s==K for s in sums) else None
        i=order[k];js=incidence[i]
        hi=min(K-sums[j]-rem[j]+L[i] for j in js)
        lo=max([L[i]]+[K-sums[j] for j in js if cnt[j]==1])
        for j in js:rem[j]-=L[i];cnt[j]-=1
        for t in range(lo,hi+1):
            x[i]=t
            for j in js:sums[j]+=t
            ans=dfs(k+1)
            if ans is not None:return ans
            for j in js:sums[j]-=t
        for j in js:rem[j]+=L[i];cnt[j]+=1
        return None
    return dfs(0)

def potential(n,E,w,L,K):
    p=[0]*n
    for _ in range(n):
        change=False
        for i,(u,v) in enumerate(E):
            a=p[u]+L[i]-K*w[i]
            if a>p[v]:p[v]=a;change=True
        if not change:break
    else:return None
    return tuple(K*w[i]+p[v]-p[u] for i,(u,v) in enumerate(E))

def run():
    rng=Random(11);sc=wt=tests=0;graphs=[]
    for n in range(2,5):
        A=list(permutations(range(n),2))
        for mask in range(1<<len(A)):
            E=[e for i,e in enumerate(A) if mask>>i&1]
            if strong(n,E):graphs.append((n,E))
    graphs.extend([(1,[(0,0)]),(1,[(0,0),(0,0)]),(2,[(0,1),(0,1),(1,0)]),(3,[(0,1),(1,2),(2,0),(2,0)]),(2,[(0,0),(0,1),(1,0)])])
    for n,E in graphs:
        sc+=1; C=cycles(n,E);m=len(E);w=exact(m,C,[0]*m,1)
        if w is None:
            assert all(exact(m,C,[1]*m,k) is None for k in range(2,7))
            tests+=5;continue
        wt+=1
        assert all(t in (0,1) for t in w)
        for L in ([1]*m,[rng.randint(1,3) for _ in E]):
            B=max(sum(L[i] for i in c) for c in C)
            for K in range(max(1,B-1),B+3):
                a=exact(m,C,L,K);b=potential(n,E,w,L,K)
                assert (a is not None)==(b is not None)==(K>=B),(n,E,L,K,a,b)
                if b is not None:assert all(b[i]>=L[i] for i in range(m)) and all(sum(b[i] for i in c)==K for c in C)
                tests+=1
    print(f'PASS {sc} strongly connected digraphs (including 5 multigraphs), {wt} weightable, {tests} exact feasibility comparisons')
if __name__=='__main__':run()
