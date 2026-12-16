from itertools import combinations

def make(r, t=1):
    # t=1 domination; t=2 isolation. Each of A,B,U is a clique of order t.
    k=2*r-3
    adj=[0]*k
    def vert():
        adj.append(0); return len(adj)-1
    def edge(a,b):
        adj[a]|=1<<b;adj[b]|=1<<a
    def clique(n):
        v=[vert() for _ in range(n)]
        for a,b in combinations(v,2):edge(a,b)
        return v
    for i in range(k-1):edge(i,i+1)
    for i in range(k):
        for a in clique(t):edge(i,a)
    ds=list(range(k))
    for s in [0,k-1]:
        a,b=vert(),vert();edge(a,s);edge(b,s);ds.extend([a,b])
        A,B,U=clique(t),clique(t),clique(t)
        for x in A:edge(a,x)
        for x in B:edge(b,x)
        for x in U:edge(a,x);edge(b,x)
        for x in A:
            for y in B:edge(x,y)
    return adj, ds

def components(adj, allowed):
    n=len(adj); c=[-1]*n;cid=0
    while allowed:
        S=allowed&-allowed; allowed^=S
        while S:
            x=S&-S;S^=x;v=x.bit_length()-1;c[v]=cid
            Q=adj[v]&allowed;allowed^=Q;S|=Q
        cid+=1
    return c

def check_at(adj):
    n=len(adj);allv=(1<<n)-1
    cc=[components(adj,allv&~(adj[v]|(1<<v))) for v in range(n)]
    count=0
    for a,b,c in combinations(range(n),3):
        if (adj[a]>>b&1) or (adj[a]>>c&1) or (adj[b]>>c&1):continue
        count+=1
        assert not(cc[a][b]==cc[a][c] and cc[b][a]==cc[b][c] and cc[c][a]==cc[c][b]),(a,b,c)
    return count

def nbhd(adj,S):
    N=0
    for x in S:N|=adj[x]|(1<<x)
    return N

def covers(adj,S,iso=False):
    n=len(adj);left=((1<<n)-1)&~nbhd(adj,S)
    return (not left) if not iso else all(not(adj[i]&left) for i in range(n) if left>>i&1)

def radius(adj,z):
    n=len(adj);allv=(1<<n)-1; S=1<<z;d=0
    while S!=allv:
        T=nbhd(adj,[i for i in range(n) if S>>i&1]); assert T!=S;S=T;d+=1
    return d

if __name__=='__main__':
 for r in range(2,10):
    for t in (1,2):
      a,d=make(r,t);n=len(a);at=check_at(a);assert len(d)==2*r+1 and covers(a,d) and radius(a,r-2)==r
      if r==2:
        for k in range(2*r+1):
          assert not any(covers(a,S,t==2) for S in combinations(range(n),k))
      print(r,t,n,sum(x.bit_count() for x in a)//2,at,'pass')

def original(r,t):
    k=2*r-3;adj=[0]*k
    def vert():adj.append(0);return len(adj)-1
    def edge(a,b):adj[a]|=1<<b;adj[b]|=1<<a
    def clique():
        v=[vert() for _ in range(t)]
        for a,b in combinations(v,2):edge(a,b)
        return v
    for i in range(k-1):edge(i,i+1)
    for i in range(k):
        for a in clique():edge(i,a)
    ds=list(range(k))
    for s in [0,k-1]:
        a,b=vert(),vert();edge(a,s);edge(b,s);ds.extend([a,b])
        A=clique()+clique();B=clique()+clique()
        for x in A:edge(a,x)
        for x in B:edge(b,x)
        for x in A:
            for y in B:edge(x,y)
    return adj,ds

if __name__=='__main__':
    for t in (1,2):
        a,d=original(2,t);n=len(a);at=check_at(a)
        assert len(d)==5 and covers(a,d) and radius(a,0)==2
        assert all(not covers(a,S,t==2) for k in range(5) for S in combinations(range(n),k))
        print('original',t,n,sum(x.bit_count() for x in a)//2,at,'pass')
