#!/usr/bin/env python3
"""Exhaustive literal ordinary zero forcing / matroid equivalence test.
Only standard library, no randomness; all labelled matrices for four sizes.
"""
import itertools, collections, math

def check(R,C):
    opts=[()] + [(i,) for i in range(R)] + list(itertools.combinations(range(R),2))
    n=2*R+C
    full=(1<<n)-1
    stats=[0,0,0,0]
    for cols in itertools.product(opts,repeat=C):
        adj=[0]*n
        for j,inds in enumerate(cols):
            k=2*R+j
            for i in inds:
                for v in (2*i,2*i+1):
                    adj[k]|=1<<v;adj[v]|=1<<k
        def find(parent,x):
            while parent[x]!=x:x=parent[x]
            return x
        parent=list(range(R+1))
        edges=[(R,R) if not inds else (inds[0],R) if len(inds)==1 else inds for inds in cols]
        for u,v in edges:
            a,b=find(parent,u),find(parent,v);parent[a]=b
        comps=collections.defaultdict(list)
        for i in range(R):comps[find(parent,i)].append(i)
        root=find(parent,R)
        free=[inds for k,inds in comps.items() if k!=root]
        q=len(free)
        Z=C+2*q
        mins=[]
        for blue in range(1<<n):
            w=full^blue
            # Actual ordinary color closure, independent of matroid criteria.
            b=blue
            while True:
                nxt=b
                for v in range(n):
                    if (b>>v)&1:
                        a=adj[v]&~b
                        if a and not a&(a-1):nxt|=a
                if nxt==b:break
                b=nxt
            actual=b==full
            expect=all(((w>>(2*i))&3)!=3 for i in range(R))
            if expect:
                expect=all(sum(((w>>(2*i))&3)!=0 for i in inds)<len(inds) for inds in free)
            if expect:
                p=list(range(R+1))
                for j,(u,v) in enumerate(edges):
                    if w>>(2*R+j)&1:
                        a,b=find(p,u),find(p,v)
                        if a==b:expect=False;break
                        p[a]=b
            assert actual==expect,(R,C,cols,blue)
            if actual and blue.bit_count()==Z:mins.append(blue)
            if actual:assert blue.bit_count()>=Z
            stats[1]+=1
        assert mins
        # Independently enumerate graphic bases (maximal spanning forests).
        bases=0
        for js in itertools.combinations(range(C),R-q):
            p=list(range(R+1))
            for j in js:
                u,v=edges[j];a,b=find(p,u),find(p,v)
                if a==b:break
                p[a]=b
            else:bases+=1
        assert len(mins)==bases*2**(R-q)*math.prod(map(len,free))
        # BFS all minima, verify Johnson distance.
        ss=set(mins)
        for s in mins:
            d={s:0};queue=collections.deque([s])
            while queue:
                b=queue.popleft()
                for i in range(n):
                    if b>>i&1:
                        for j in range(n):
                            if not b>>j&1:
                                x=b^(1<<i)^(1<<j)
                                if x in ss and x not in d:
                                    d[x]=d[b]+1;queue.append(x)
            assert len(d)==len(mins)
            assert all(v==(s^t).bit_count()//2 for t,v in d.items())
            stats[3]+=len(d)
        stats[0]+=1;stats[2]+=len(mins)
    return stats

if __name__=="__main__":
    total=[0]*4
    for R,C in [(1,3),(2,3),(3,2),(3,3)]:
        row=check(R,C)
        print(R,C,row)
        total=[a+b for a,b in zip(total,row)]
    assert total==[464,196608,3820,45868]
    print("PASS",total)
