"""Exact witnesses for two universal bounded Wormald lifts, standard library only."""
from collections import Counter
from random import Random

# Edge IDs distinguish parallel base edges.
def incidence(n, edges):
    inc=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        assert 0<=u<n and 0<=v<n and u!=v
        inc[u].append(i);inc[v].append(i)
    return inc

def balanced(n, edges):
    assert n%4==0 and all(len(a)==3 for a in incidence(n,edges))
    m=len(edges); es=edges+[(u,n) for u in range(n)]; adj=incidence(n+1,es)
    used=set(); vs=[n]; entering=[]; reverse=[]
    while vs:
        u=vs[-1]
        while adj[u] and adj[u][-1] in used:adj[u].pop()
        if adj[u]:
            i=adj[u].pop();used.add(i);a,b=es[i]
            vs.append(b if a==u else a);entering.append(i)
        else:
            vs.pop()
            if entering:reverse.append(entering.pop())
    assert len(reverse)==len(es)
    trails=[]; current=[]
    for i in reversed(reverse):
        if i>=m:
            if current:trails.append(current);current=[]
        else:current.append(i)
    assert not current and sum(map(len,trails))==m
    odd=sum(len(t)%2 for t in trails);assert odd%2==0
    col=[None]*m
    for t in trails:
        first=0
        if len(t)%2:
            odd-=1;first=odd%2
        for k,i in enumerate(t):col[i]=(first+k)%2
    assert Counter(col)=={0:m//2,1:m//2}
    for a in incidence(n,edges):assert {col[i] for i in a}=={0,1}
    return col

def oriented_weights(n,edges,col):
    inc=incidence(n,edges);w={}
    for c in (0,1):
        adj=[[i for i in a if col[i]==c] for a in inc]
        seen=set()
        def walk(v,i):
            while i not in seen:
                seen.add(i);u,z=edges[i];u=z if u==v else u
                w[v,i]=3 if len(adj[v])==1 else 2
                w[u,i]=3 if len(adj[u])==1 else 1
                nxt=[j for j in adj[u] if j!=i]
                if not nxt:break
                v,i=u,nxt[0]
        for v,a in enumerate(adj):
            if len(a)==1:walk(v,a[0])
        for i,(u,v) in enumerate(edges):
            if col[i]==c and i not in seen:walk(u,i)
        assert len(seen)==sum(x==c for x in col)
    return w

def triangle(n,edges,col):
    inc=incidence(n,edges); w=oriented_weights(n,edges,col)
    idx={(u,i):3*u+k for u,a in enumerate(inc) for k,i in enumerate(a)}
    out=[(idx[u,i],idx[v,i]) for i,(u,v) in enumerate(edges)];colors=list(col)
    for u,a in enumerate(inc):
        d={w[u,i]:idx[u,i] for i in a}; assert set(d)=={1,2,3}
        majority=next(col[i] for i in a if w[u,i]==2)
        out.extend([(d[2],d[3]),(d[1],d[2]),(d[1],d[3])]);colors.extend([majority,1-majority,1-majority])
    return 3*n,out,colors

GADGET=[(0,7),(0,5),(0,2),(1,3),(1,6),(1,2),(2,4),(3,8),(3,5),(4,7),(5,7),(6,8)]
PORTS=[6,8,4]
# bit=1 means minority color; the dictionary is indexed by the minority port.
MASKS={4:2858,6:3401,8:2606}

def nine(n,edges,col):
    inc=incidence(n,edges)
    idx={(u,i):9*u+PORTS[k] for u,a in enumerate(inc) for k,i in enumerate(a)}
    out=[(idx[u,i],idx[v,i]) for i,(u,v) in enumerate(edges)];colors=list(col)
    for u,a in enumerate(inc):
        minority=next(c for c in (0,1) if sum(col[i]==c for i in a)==1)
        i=next(i for i in a if col[i]==minority); mask=MASKS[idx[u,i]-9*u]
        out.extend([(9*u+x,9*u+y) for x,y in GADGET]);colors.extend([minority if mask>>k&1 else 1-minority for k in range(len(GADGET))])
    return 9*n,out,colors

def histogram(n,edges,col):
    assert len(set(tuple(sorted(e)) for e in edges))==len(edges)
    inc=incidence(n,edges);assert all(len(a)==3 for a in inc)
    result=[]
    for c in (0,1):
        adj=[[i for i in a if col[i]==c] for a in inc];assert all(1<=len(a)<=2 for a in adj)
        unseen=set(range(n)); h=Counter()
        while unseen:
            u=unseen.pop();q=[u];degree=0
            for u in q:
                degree+=len(adj[u])
                for i in adj[u]:
                    a,b=edges[i];v=b if a==u else a
                    if v in unseen:unseen.remove(v);q.append(v)
            assert degree==2*(len(q)-1)
            h[len(q)-1]+=1
        result.append(h)
    return result

def check(n,edges):
    col=balanced(n,edges)
    n1,e1,c1=triangle(n,edges,col); h=histogram(n1,e1,c1)
    assert all(min(a)>=2 and max(a)<=5 for a in h)
    n2,e2,c2=triangle(n1,e1,c1)
    assert histogram(n2,e2,c2)==[Counter({2:3*n//4,3:3*n//4,4:3*n//4})]*2
    ng,eg,cg=nine(n,edges,col)
    assert histogram(ng,eg,cg)==[Counter({1:n//2,3:3*n//4,4:n})]*2

def main():
    k4=[(i,j) for i in range(4) for j in range(i+1,4)]
    check(4,k4);check(4,[(0,1)]*3+[(2,3)]*3);check(8,k4+[(u+4,v+4) for u,v in k4])
    # Bridge example: 5-vertex K4 subdivision attached to 7-vertex prism subdivision.
    a=[e for e in k4 if e!=(0,1)]+[(0,4),(1,4)]
    b=[(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3),(1,4),(2,5)]
    b=[e for e in b if e!=(0,1)]+[(0,6),(1,6)]
    check(12,a+[(u+5,v+5) for u,v in b]+[(4,11)])
    rng=Random(123475); trials=0
    for n in range(4,81,4):
        for _ in range(50):
            while True:
                s=list(range(n))*3;rng.shuffle(s);e=list(zip(s[::2],s[1::2]))
                if all(u!=v for u,v in e):break
            check(n,e);trials+=1
    print('passed',trials+4,'base graphs, including disconnected, bridged, and parallel-edge cases')
if __name__=='__main__':main()
