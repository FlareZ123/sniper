#!/usr/bin/env python3
"""Independent finite diagnostic for the induced-cycle slack theorem.
No external modules. Exact Boolean row-assignment and completion search.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter
from random import Random

def bits(x):
    while x:
        b=x&-x; yield b.bit_length()-1; x^=b

def core_cycles(edges):
    vs=sorted(set(sum((list(e) for e in edges), [])))
    out=[]
    for k in range(3,len(vs)+1):
        for S in combinations(vs,k):
            S=set(S); es=[i for i,(u,v) in enumerate(edges) if u in S and v in S]
            if len(es)!=k: continue
            adj={v:[] for v in S}
            for i in es:
                u,v=edges[i];adj[u].append(v);adj[v].append(u)
            if any(len(x)!=2 for x in adj.values()):continue
            stack=[next(iter(S))]; seen=set(stack)
            while stack:
                for v in adj[stack.pop()]:
                    if v not in seen:seen.add(v);stack.append(v)
            if seen==S:out.append(sum(1<<i for i in es))
    return out

def solve(edges, counts, forbid=()):
    m=len(edges); C=core_cycles(edges); c=len(C); s=m-c
    if s<0:return None
    endpoints=list(edges);owner=list(range(m));D=C[:]
    for e,p in enumerate(counts):
        for _ in range(p):
            x=len(endpoints); endpoints.append(edges[e]); owner.append(e)
            D.append((1<<e)|(1<<x))
    n=len(endpoints); allbits=(1<<n)-1
    inc=[sum((d>>u)&1 for d in D) for u in range(n)]
    @lru_cache(None)
    def cyclic_part(R):
        es=list(bits(R));good=0
        for i in es:
            u,v=endpoints[i];seen={u}; stack=[u]
            while stack and v not in seen:
                w=stack.pop()
                for j in es:
                    if j==i:continue
                    a,b=endpoints[j]
                    z=b if a==w else a if b==w else None
                    if z is not None and z not in seen:seen.add(z);stack.append(z)
            if v in seen:good|=1<<i
        return good
    # Every selected row has exactly inc[u] selected neighbors and at most s free ones.
    candidates=[sum(1<<u for u in range(n) if u not in forbid and inc[u]<=d.bit_count()<=inc[u]+s) for d in D]
    def completion(A):
        rows=[None]*n; used=0
        for i,u in A.items():rows[u]=D[i];used|=1<<u
        free=allbits^used
        for u in bits(free):rows[u]=free|sum(1<<v for v in bits(used) if (rows[v]>>u)&1)
        changed=True
        while changed:
            changed=False
            for u in range(n):
                bad=rows[u]^cyclic_part(rows[u])
                for v in bits(bad):
                    if (used>>u)&1 or (used>>v)&1:return None
                    rows[u]&=~(1<<v);rows[v]&=~(1<<u);changed=True
        return rows
    def dfs(A, cand, used):
        if len(A)==len(D):
            R=completion(A)
            return (R,A.copy()) if R is not None else None
        i=min((i for i in range(len(D)) if i not in A),key=lambda i:(cand[i]&~used).bit_count())
        for u in bits(cand[i]&~used):
            nxt=cand[:];ok=True
            for j in range(len(D)):
                if j==i or j in A:continue
                # v in D_i iff u in D_j
                nxt[j]&=D[i] if (D[j]>>u)&1 else allbits^D[i]
                if not(nxt[j]&~(used|(1<<u))):ok=False;break
            if ok:
                A[i]=u;ans=dfs(A,nxt,used|(1<<u));del A[i]
                if ans is not None:return ans
        return None
    ans=dfs({},candidates,0)
    if ans:
        R,A=ans
        assert all(cyclic_part(r)==r for r in R)
        assert all(((R[u]>>v)&1)==((R[v]>>u)&1) for u in range(n) for v in range(n))
        assert all(R[A[i]]==d for i,d in enumerate(D))
        a=sum(u>=m for i,u in A.items() if i<c)
        b=sum(u<m for i,u in A.items() if i>=c)
        f=m-sum(u<m for u in A.values())
        assert f==s+a-b and 0<=f<=s
        assert a<=f*(f-1)//2
        assert b<=s+f*(f-3)//2
        assert sum(p>0 for p in counts)<=f+2*b
        if s==0:assert not sum(counts)
        if s==1 and sum(counts):assert sum(p>0 for p in counts)==1
        if s>=2:
            T=s*(s+1)//2
            assert all(p<T or e not in A.values() for e,p in enumerate(counts))
    return ans

def main():
    rng=Random(34441202);report=Counter()
    K4=list(combinations(range(4),2));K5=list(combinations(range(5),2))
    K24=[(i,j) for i in range(2) for j in range(2,6)]
    K25=[(i,j) for i in range(2) for j in range(2,7)]
    graphs=[K4,K5,K24,K25,K5+[(0,5)],K25+[(0,7)]]
    for gi,edges in enumerate(graphs):
        m=len(edges);s=m-len(core_cycles(edges));T=max(2,s*(s+1)//2)
        profiles={(0,)*m}
        for e in range(m):
            for v in (1,2,3,4,8):profiles.add(tuple(v if i==e else 0 for i in range(m)))
        for _ in range(60):
            a=[0]*m
            for i in rng.sample(range(m),rng.randrange(1,min(4,m)+1)):a[i]=rng.choice((1,2,3,4))
            profiles.add(tuple(a))
        cache={}
        def test(p):
            if p not in cache:cache[p]=solve(edges,p) is not None
            return cache[p]
        for p in sorted(profiles):
            v=test(p); q=tuple(min(t,T) for t in p)
            assert v==test(q),(gi,p,q)
            if s==1 and sum(p):
                # Test exact one-slack classification, including the free owner condition
                # by imposing one added page, whose existence is equivalent by proof.
                nonzero=[i for i,t in enumerate(p) if t]
                assert not v or len(nonzero)==1
                if len(nonzero)==1:
                    assert v==test(tuple(int(i==nonzero[0]) for i in range(m)))
                    assert v==(solve(edges,(0,)*m,forbid=(nonzero[0],)) is not None)
            report['profiles']+=1;report['positive']+=v;report['above_cap']+=p!=q
        print('core',gi,'m',m,'slack',s,'profiles',len(profiles),'positive',sum(test(p) for p in profiles),'cached searches',len(cache),flush=True)
    print('PASS',dict(report))
if __name__=='__main__':main()
