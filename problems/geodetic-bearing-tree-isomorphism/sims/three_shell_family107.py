"""Literal graph and shell-deck regression for the analytic 3-leaf family."""
from collections import deque,Counter

def make(h,d,s,t,l,second):
    p=2*h+1
    E=[]
    n=p+5
    def edge(u,v): E.append((u,v))
    def path(u,k,v=None):
        nonlocal n
        for i in range(k):
            if i==k-1 and v is not None: w=v
            else: w=n;n+=1
            edge(u,w);u=w
        return u
    for i in range(p): edge(i,(i+1)%p)
    for i in range(5): edge(p+i,p+(i+1)%5)
    V=p; M=p+2
    if not second:
        path(0,d,V);F=path(M,s);path(F,1);G=path(F,t);path(G,l);path(G,l)
    else:
        W=path(0,d+1);path(W,s,V);path(W,1);G=path(M,t-1);path(G,l);path(G,l)
    adj=[[] for _ in range(n)]
    for u,v in E: adj[u].append(v);adj[v].append(u)
    assert len(E)==n+1 and sorted(map(len,adj)).count(1)==3 and max(map(len,adj))==3
    return adj

def shell(G):
    out=Counter()
    for r in range(len(G)):
        D=[-1]*len(G);D[r]=0;Q=deque([r])
        while Q:
            u=Q.popleft()
            for v in G[u]:
                if D[v]<0:D[v]=D[u]+1;Q.append(v)
        assert min(D)>=0 and all(sum(D[u]+1==D[v] for u in G[v])==1 for v in range(len(G)) if v!=r)
        if len(G[r])==2:
            out[tuple(sorted(D[v] for v in range(len(G)) if v!=r and not any(D[u]==D[v]+1 for u in G[v])))]+=1
    return out

def check():
    count=0
    for h in range(1,7):
        for d in range(1,7):
            for s in range(1,5):
                for l in range(1,h+d):
                    t=h+d+1-l
                    assert t>=2
                    A=make(h,d,s,t,l,False);B=make(h,d,s,t,l,True)
                    assert len(A)==len(B)==3*h+2*d+s+l+7
                    assert shell(A)==shell(B),(h,d,s,t,l)
                    count+=1
    print('PASS',count,'literal parameter pairs')
    print('Order 14:',sorted(shell(make(1,1,1,2,1,False)).items()))
if __name__=='__main__':check()
