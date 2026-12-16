from collections import deque

def make(d,s):
    g=[[]]
    def path(u,k):
        seq=[]
        for _ in range(k):
            v=len(g);g.append([u]);g[u].append(v);u=v;seq.append(v)
        return seq
    hubs=[0,path(0,d)[-1]]
    legs=[[path(v,d) for _ in range(s)] for v in hubs]
    def dist(v):
        D=[-1]*len(g);D[v]=0;Q=deque([v])
        while Q:
            x=Q.popleft()
            for y in g[x]:
                if D[y]<0:D[y]=D[x]+1;Q.append(y)
        return D
    return g,hubs,legs,[dist(v) for v in range(len(g))]

def check(d,p,s,t):
    assert d<=p<2*d and 2*(p+1)<=3*d+1
    h=p+1-d
    T,U,L,D=make(d,s);H,V,M,E=make(d,t)
    A=[[leg[(h if k==0 else d)-1] for k,leg in enumerate(group)] for group in L]
    B=[[leg[(h if k==0 else d)-1] for k,leg in enumerate(group)] for group in M]
    S=[(U[0],y) for y in B[0]]+[(x,V[1]) for x in A[0]]+[(U[1],y) for y in B[1]]+[(x,V[0]) for x in A[1]]
    assert len(S)==2*(s+t)
    assert all(max(D[x][u],E[y][v])>p for i,(x,y) in enumerate(S) for u,v in S[i+1:])
    assert all(any(D[x][u]<=d and E[y][v]<=d for u,v in S) for x in range(len(T)) for y in range(len(H)))
    return len(S)
if __name__=='__main__':
    k=0
    for d in range(1,13):
        for p in range(d,(3*d-1)//2+1):
            for s in range(1,5):
                for t in range(1,5):check(d,p,s,t);k+=1
    print('Checks:',k)
