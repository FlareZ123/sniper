from collections import Counter
from itertools import combinations
from math import prod

def subsets(mask):
    s = mask
    while True:
        yield s
        if not s: break
        s = (s-1)&mask

def check(n):
    E = list(combinations(range(n),2)); N=len(E); full=(1<<N)-1
    arc=lambda u,v: 1<<(u*n+v)
    deg=[]; doubles=[]
    for mask in range(1<<N):
        d=[0]*n; a=0
        for i,(u,v) in enumerate(E):
            if mask>>i&1: d[u]+=1; d[v]+=1; a|=arc(u,v)|arc(v,u)
        deg.append(tuple(d)); doubles.append(a)
    G=Counter(deg); D=Counter(); De=Counter(); pre=Counter(); graphs=bad=0; ratio=1
    def comps(A):
        adj=[set() for _ in range(n)]
        for u,v in E:
            if bool(A&arc(u,v)) != bool(A&arc(v,u)):
                adj[u].add(v); adj[v].add(u)
        todo=set(range(n)); out=[]
        while todo:
            v=todo.pop(); S={v}; queue=[v]
            for u in queue:
                for w in adj[u]&todo: todo.remove(w); S.add(w); queue.append(w)
            out.append((S,sum(len(adj[u]) for u in S)//2))
        return out
    for H,k2 in enumerate(deg):
        if any(x%2 for x in k2) or H.bit_count()%2: continue
        graphs+=1; k=tuple(x//2 for x in k2); orientations=[]; B=0
        for red in subsets(H):
            if deg[red]==k: B+=1
            out=[0]*n; A=0
            for i,(u,v) in enumerate(E):
                if H>>i&1:
                    if not red>>i&1: u,v=v,u
                    out[u]+=1; A|=arc(u,v)
            if tuple(out)==k: orientations.append(A)
        O=len(orientations); assert O
        good=all(m%2==0 for _,m in comps(orientations[0]))
        if good: assert O <= B*prod(max(1,x) for x in k)
        else: assert B==0
        for R in subsets(full^H):
            d=tuple(x+y for x,y in zip(k,deg[R])); D[d]+=O
            if good: De[d]+=O; continue
            for o in orientations:
                A=o|doubles[R]; orig=A
                odd=[S for S,m in comps(A) if m%2]
                assert len(odd)%2==0
                for S,T in zip(odd[::2],odd[1::2]):
                    opts=[(a,b,c,e) for a in sorted(S) for b in sorted(S) if a!=b and o&arc(a,b)
                          for c in sorted(T) for e in sorted(T) if c!=e and o&arc(c,e)
                          and bool(A&arc(a,e))==bool(A&arc(b,c))]
                    assert opts
                    a,b,c,e=min(opts)
                    if A&arc(a,e): A^=arc(b,c)|arc(e,a)|arc(b,a)|arc(e,c)
                    else: A^=arc(a,b)|arc(c,e)|arc(a,e)|arc(c,b)
                assert all(m%2==0 for _,m in comps(A))
                assert all(sum(bool(A&arc(u,v)) for v in range(n) if v!=u)==d[u] for u in range(n))
                assert all(sum(bool(A&arc(v,u)) for v in range(n) if v!=u)==d[u] for u in range(n))
                pre[A]+=1; bad+=1
    for d,q in D.items():
        assert G[d]>0
        assert De[d] <= G[d]**2*prod(max(1,x) for x in d)
        assert q<=4**n*De[d]
        assert q<=4**n*G[d]**2*prod(max(1,x) for x in d)
    for A,p in pre.items():
        assert 1+p<=prod(1+m*(m-1) for _,m in comps(A))
    print(n, 'even-degree even-edge H=',graphs,'balanced D with even sum=',sum(D.values()),'degree vectors=',len(D),'bad D=',bad,'max bad preimages=',max(pre.values(),default=0))
if __name__=='__main__':
    for n in range(1,7): check(n)
