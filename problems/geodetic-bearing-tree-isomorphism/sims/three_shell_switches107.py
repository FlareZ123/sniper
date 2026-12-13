"""Independent literal BFS checks of the three analytic shell-deck switch mechanisms."""
from collections import Counter,deque

def graph(h,k,d,at):
    p,q=2*h+1,2*k+1
    adj=[[] for _ in range(p+q)]
    def edge(u,v):adj[u].append(v);adj[v].append(u)
    def path(u,L,v=None):
        for z in range(L):
            if z==L-1 and v is not None:w=v
            else:w=len(adj);adj.append([])
            edge(u,w);u=w
        return u
    for i in range(p):edge(i,(i+1)%p)
    for i in range(q):edge(p+i,p+(i+1)%q)
    path(0,d,p)
    for loc,u,ls in at:
        v=u if loc==0 else p+u if loc==1 else p+q+u-1
        if len(ls)==1:path(v,ls[0])
        elif len(ls)==3:
            s,a,b=ls;f=path(v,s);path(f,a);path(f,b)
        else:
            s,a,t,b,c=ls;f=path(v,s);path(f,a);g=path(f,t);path(g,b);path(g,c)
    assert max(map(len,adj))<=3 and sum(map(len,adj))==2*(len(adj)+1)
    return adj

def shell(G):
    rows=Counter()
    for r in range(len(G)):
        D=[-1]*len(G);D[r]=0;Q=deque([r])
        while Q:
            u=Q.popleft()
            for v in G[u]:
                if D[v]<0:D[v]=D[u]+1;Q.append(v)
        assert min(D)>=0 and all(sum(D[u]+1==D[v] for u in G[v])==1 for v in range(len(G)) if v!=r)
        if len(G[r])==2:rows[tuple(sorted(D[v] for v in range(len(G)) if v!=r and not any(D[u]==D[v]+1 for u in G[v])))]+=1
    return rows

def fork(h,d,s,a,l):
    t=h+d+a-l
    assert t>a
    return graph(h,2*a,d,[(1,2*a,(s,a,t,l,l))]),graph(h,2*a,d+s+a,[(1,2*a,(t-a,l,l)),(2,d+a,(a,))])

def slide(h,k,d,delta,l):
    L=k+k%2;a=k-L//2;j=L//2+delta;jp=L//2-delta;s=h+d+delta-l
    assert 1<=delta<a and s>delta
    return graph(h,k,d,[(1,j,(a,)),(1,L,(s,l,l))]),graph(h,k,d+delta,[(1,jp,(a,)),(1,L,(s-delta,l,l))])

def reflect(h,k,d,at):
    D=k-h;L=d+D
    assert D>=1 and all(loc==2 and D<u<d for loc,u,ls in at)
    return graph(h,k,d,at),graph(h,k,d,[(loc,L-u,ls) for loc,u,ls in at])

def check():
    c1=c2=c3=c4=0
    for h in range(1,5):
        for d in range(1,5):
            for s in range(1,4):
                for a in range(1,5):
                    for l in range(1,h+d):
                        A,B=fork(h,d,s,a,l);assert len(A)==len(B) and shell(A)==shell(B),(h,d,s,a,l);c1+=1
            for k in range(4,11):
                for delta in range(1,k//2):
                    for l in range(1,h+d):
                        A,B=slide(h,k,d,delta,l);assert len(A)==len(B) and shell(A)==shell(B),(h,k,d,delta,l);c2+=1
    for h in range(1,4):
        for Delta in range(1,4):
            k=h+Delta
            for r in range(1,3):
                m=Delta+2*r+1;d=2*m-Delta
                for s in range(1,4):
                    a=1;at=[(2,m-r,(s,a,a+2*r)),(2,m+2*r,(s+a+r,))]
                    A,B=reflect(h,k,d,at);assert shell(A)==shell(B);c3+=1
            for x in range(-4,-1):
                for y in range(1,4):
                    z=-x-y
                    if len({x,y,z})<3:continue
                    m=Delta+1+max(abs(x),abs(y),abs(z));d=2*m-Delta;e=1+max(0,-z,y)
                    at=[(2,m+x,(e,)),(2,m+y,(e+z,)),(2,m+z,(e-y,))]
                    A,B=reflect(h,k,d,at);assert shell(A)==shell(B);c4+=1
    print('PASS',c1,c2,c3,c4,'literal pairs')
if __name__=='__main__':check()
