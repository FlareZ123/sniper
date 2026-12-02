"""Explicit sharpness certificate for every k; no search or optimizer."""
from collections import deque

def branch(k):
    r=2*k-1;edges=[(i,i+1) for i in range(r-1)];n=r
    arms={};ports=[];portleaf=[]
    for i in range(r):
        num=3 if r==1 else 2 if i in (0,r-1) else 1
        arms[i]=[]
        for a in range(num):
            p,l=n,n+1;n+=2;edges.extend(((i,p),(p,l)));arms[i].append((p,l))
        if i%2==0:
            p,l=arms[i][0];ports.append(p);portleaf.append(l)
    assert n==6*k+1 and len(ports)==k
    return n,edges,arms,ports,portleaf

def cover(k,j):
    # j zero-based; unmatched spine vertex u=2*j. Delete k edges.
    n,edges,arms,ports,leaves=branch(k);u=2*j
    cuts={(i,i+1) for i in range(0,u,2)}|{(i,i+1) for i in range(u+1,2*k-1,2)}|{(u,ports[j])}
    assert len(cuts)==k
    adj=[[] for _ in range(n)]
    for a,b in edges:
        if (a,b) not in cuts:adj[a].append(b);adj[b].append(a)
    assert all(len(a)<=2 for a in adj)
    seen=set();paths=[]
    for a in range(n):
        if a in seen or len(adj[a])>1:continue
        path=[a];seen.add(a)
        while True:
            nxt=[v for v in adj[path[-1]] if v not in seen]
            if not nxt:break
            assert len(nxt)==1;path.append(nxt[0]);seen.add(nxt[0])
        paths.append(path)
    assert len(seen)==n and len(paths)==k+1
    return paths

class State:
    def __init__(self,n,edges,seeds):
        self.adj=[[] for _ in range(n)];self.blue=[False]*n
        for a,b in edges:self.adj[a].append(b);self.adj[b].append(a)
        for a in seeds:self.blue[a]=True
        self.white=[sum(not self.blue[b] for b in a) for a in self.adj]
        self.count=len(seeds);self.steps=0
    def force(self,a,b):
        assert self.blue[a] and not self.blue[b] and b in self.adj[a] and self.white[a]==1,(a,b,self.blue[a],self.blue[b],self.white[a])
        self.blue[b]=True;self.count+=1;self.steps+=1
        for c in self.adj[b]:self.white[c]-=1
    def safe(self,a,b):
        if not self.blue[b]:self.force(a,b)
    def finish(self):
        q=deque(a for a in range(len(self.adj)) if self.blue[a] and self.white[a]==1)
        while q:
            a=q.popleft()
            if not self.blue[a] or self.white[a]!=1:continue
            b=next(v for v in self.adj[a] if not self.blue[v]);self.force(a,b)
            if self.white[b]==1:q.append(b)
            for c in self.adj[b]:
                if self.blue[c] and self.white[c]==1:q.append(c)
        assert self.count==len(self.adj)

def check(k,extra):
    h,hedges,arms,ports,leaves=branch(k);m=2*k+extra;n=k+m*h
    edges=[];seed=set();providers=[];recipients=[]
    for i in range(m):
        o=k+i*h;edges.extend((o+a,o+b) for a,b in hedges);edges.extend((j,o+p) for j,p in enumerate(ports))
        j=i%k;paths=cover(k,j);u=2*j;det={ports[j],leaves[j]};central=None
        # First k copies providers; next k recipients; extras are silent providers.
        isprovider=i<k or i>=2*k
        for path in paths:
            if set(path)==det:
                if isprovider:seed.add(o+leaves[j])
                continue
            ps=[x for x in path if x in leaves]
            if u in path:
                assert not ps;central=path
                # Either endpoint is an unported leaf; choose leftmost in spine ordering.
                a=path[0];seed.add(o+a)
            elif isprovider:
                assert len(ps)==1;end=path[-1] if path[0]==ps[0] else path[0]
                assert ps[0] in (path[0],path[-1]);seed.add(o+end)
            else:
                assert len(ps)==1 and ps[0] in (path[0],path[-1]);seed.add(o+ps[0])
        assert central is not None
        if isprovider:providers.append((o,j,central))
        else:recipients.append((o,j))
    assert len(seed)==m*(k+1)-k
    st=State(n,edges,seed)
    r=2*k-1
    for o,j,central in providers:
        u=2*j
        st.safe(o+leaves[j],o+ports[j])
        # Unported arm seeds on noncentral paths color their branch vertices.
        for i in range(r):
            for p,l in arms[i]:
                if o+l in seed and p not in ports:
                    st.safe(o+l,o+p);st.safe(o+p,o+i)
        # Outer two-vertex segments toward the unmatched spine vertex.
        # Left segments are [1,2], [3,4], ...; right [r-2,r-3], ... (zero-based).
        for i in range(1,u-1,2):st.safe(o+i,o+i+1)
        for i in range(r-2,u+1,-2):st.safe(o+i,o+i-1)
        # Follow the central path from its seeded endpoint (its outer blockers are blue).
        if o+central[-1] in seed:central=list(reversed(central))
        assert o+central[0] in seed
        for a,b in zip(central,central[1:]):st.safe(o+a,o+b)
        assert all(st.blue[o+i] for i in range(r)),(k,j,[i for i in range(r) if not st.blue[o+i]])
        for i,p in enumerate(ports):st.safe(o+2*i,o+p)
    for o,j in recipients:
        for i,p in enumerate(ports):
            if i!=j:st.safe(o+leaves[i],o+p)
    for o,j,_ in providers[:k]:st.force(o+ports[j],j)
    for o,j in recipients:st.force(j,o+ports[j])
    st.finish();return n,st.steps

def main():
    nt=ns=0
    for k in range(1,41):
        for extra in (0,1,3):
            n,s=check(k,extra);nt+=n;ns+=s
    print('PASS k=1..40, 120 constructions, vertices=',nt,'forces=',ns)
if __name__=='__main__':main()
