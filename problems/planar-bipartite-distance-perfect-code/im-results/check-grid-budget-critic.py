"""Literal bounded pack-dom enumeration for the Critic long-wire budget.
No use of the phase theorem in the enumeration; formula counts compared separately.
Abstract metric graphs, not orthogonal grid drawing tests. Python 3 standard library.
"""
import itertools
import math
import time

def build(d,clauses,ks):
    L=2*d+1
    n=max(v for c in clauses for v,s in c)+1
    ports=[[] for _ in range(n)]
    for ci,c in enumerate(clauses):
        for j,(v,s) in enumerate(c):
            ports[v].append((ci,j,s))
    adj=[]
    def vertex():
        adj.append(set())
        return len(adj)-1
    def edge(a,b):
        adj[a].add(b)
        adj[b].add(a)
    P={}
    K=0
    for ps in ports:
        pos=[]
        for ci,j,s in ps:
            x=0 if not pos else pos[-1]+L
            x+=(s-x)%L
            pos.append(x)
        N=((pos[-1]+L+2*L-1)//(2*L))*(2*L)
        cy=[vertex() for _ in range(N)]
        K+=N//L
        for i,v in enumerate(cy):
            edge(v,cy[(i+1)%N])
        for (ci,j,s),x in zip(ps,pos):
            P[ci,j]=cy[x]
    for ci,c in enumerate(clauses):
        end=vertex()
        for j,_ in enumerate(c):
            t=P[ci,j]
            k=ks[ci][j]
            K+=k
            for _ in range(d+k*L-1):
                u=vertex()
                edge(t,u)
                t=u
            edge(t,end)
    return adj,K

def ball(adj,v,r):
    s={v}
    front={v}
    for _ in range(r):
        front={w for u in front for w in adj[u]}-s
        s|=front
    return sum(1<<u for u in s)

def count(adj,d,p,K):
    n=len(adj)
    full=(1<<n)-1
    B=[ball(adj,v,d) for v in range(n)]
    X=[ball(adj,v,p) for v in range(n)]
    def bits(x):
        while x:
            b=x&-x
            yield b.bit_length()-1
            x-=b
    visits=0
    def go(uncovered,avail,left):
        nonlocal visits
        visits+=1
        if not uncovered:
            assert left==0, ('cover below K',left)
            return 1
        if not left or not avail:
            return 0
        best=min((B[u]&avail for u in bits(uncovered)),key=int.bit_count)
        if not best:
            return 0
        mx=max((B[v]&uncovered).bit_count() for v in bits(avail))
        if mx*left<uncovered.bit_count():
            return 0
        ans=0
        # Branch on the first selected covering center in this order;
        # remove earlier choices from later branches, preventing duplicates.
        for v in sorted(bits(best),key=lambda v:-(B[v]&uncovered).bit_count()):
            ans+=go(uncovered&~B[v],avail&~X[v],left-1)
            avail&=~(1<<v)
        return ans
    return go(full,full,K),visits

def expected(clauses,ks,p,d):
    n=max(v for c in clauses for v,s in c)+1
    total=0
    for a in itertools.product(range(2),repeat=n):
        z=1
        for c,k in zip(clauses,ks):
            ts=[k0 for (v,s),k0 in zip(c,k) if a[v]==s]
            if not ts or p==2*d and len(ts)!=1:
                z=0
                break
            if p<2*d:
                z*=math.prod(x+1 for x in ts)-math.prod(ts)
        total+=z
    return total

def main():
    cases=[
        (1,[[(0,0),(0,1)]],[[1,1]]),
        (1,[[(0,0),(0,1)],[(0,0),(0,0)]],[[1,1],[1,1]]),
        (1,[[(0,0),(0,1)],[(0,0),(0,0)]],[[1,2],[2,1]]),
        (2,[[(0,0),(0,1)]],[[1,1]]),
        (3,[[(0,0),(0,1)]],[[1,1]]),
        (1,[[(0,0),(0,1)],[(0,0),(0,0),(0,0)]],[[1,1],[1,1,1]]),
        (1,[[(0,0),(0,1)],[(1,0),(1,1)],[(0,0),(1,0)]],[[1,1],[1,1],[1,1]]),
        (1,[[(0,0),(0,1)],[(0,0),(0,0)],[(0,1),(0,1)]],[[1,1],[1,1],[1,1]]),
        (2,[[(0,0),(0,1)],[(0,0),(0,0)]],[[1,1],[1,1]]),
    ]
    nchecks=0
    for d,c,k in cases:
        adj,K=build(d,c,k)
        for p in range(2*d+1):
            t=time.monotonic()
            z,visits=count(adj,d,p,K)
            want=expected(c,k,p,d)
            assert z==want,(d,c,k,p,z,want)
            nchecks+=1
            print(d,p,len(adj),K,z,visits,round(time.monotonic()-t,3),flush=True)
    assert nchecks==35
    print("All 35 literal counts agreed.")

if __name__=="__main__":
    main()
