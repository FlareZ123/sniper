from itertools import product
from collections import deque


def check(h, extra, b):
    n=len(h); cyc={(min(i,(i+1)%n),max(i,(i+1)%n)) for i in range(n)}; E=cyc|set(extra)
    adj=[[] for _ in h]
    for u,v in E: adj[u].append(v);adj[v].append(u)
    D=[]
    for s in range(n):
        d=[-1]*n;d[s]=0;Q=deque([s])
        while Q:
            u=Q.popleft()
            for v in adj[u]:
                if d[v]<0:d[v]=d[u]+1;Q.append(v)
        D.append(d)
    a=[h[(i+1)%n]-h[i] for i in range(n)]
    f=sum(x==0 for x in a);t=sum(a[i-1]*a[i]==-1 for i in range(1,n))
    M={0,b}|{(i+1)%n for i in range(n) if a[i]==0}|{i for i in range(1,n) if a[i-1]*a[i]==-1}
    def ties(M):
        M=sorted(M);seen={};pairs=[]
        for x in range(n):
            c=tuple(D[s][x]-D[M[0]][x] for s in M)
            if c in seen:pairs.append((seen[c],x))
            else:seen[c]=x
            lo=max(h[s]-D[s][x] for s in M);hi=min(h[s]+D[s][x] for s in M)
            assert lo<=h[x]<=hi and hi-lo<=1,(h,extra,b,M,x,lo,hi)
        return pairs
    T=ties(M)
    if T:
        if h[T[0][0]]==h[T[0][1]]:
            assert f==0 and len(M)==2 and all(h[x]==h[y] for x,y in T),(h,extra,b,M,T)
            M.add(next(i for i in range(n) if i not in M))
        else:
            assert f==2 and t==0 and all(abs(h[x]-h[y])==1 for x,y in T),(h,extra,b,M,T)
            peak=next(i for i in range(n) if a[i]==0 and h[i]==max(h))
            assert peak not in M
            M.add(peak)
    assert not ties(M),(h,extra,b,M,T)
    c=len(E)-n+1; parent=list(range(n))
    def root(x):
        while parent[x]!=x:x=parent[x]
        return x
    for u,v in extra:parent[root(u)]=root(v)
    q=n+1-len({root(i) for i in range(n)})
    if f+t<=q and c>=3:assert len(M)<=c+2,(h,extra,b,M,c,q)
    return bool(T)


if __name__=='__main__':
    count=ties=0
    for n in range(3,8):
        for inc in product((-1,0,1), repeat=n-1):
            if abs(sum(inc))>1:continue
            h=[0]
            for z in inc:h.append(h[-1]+z)
            edges=[(i,j) for i in range(n) for j in range(i+2,n) if (i,j)!=(0,n-1) and h[i]==h[j]]
            for mask in range(1<<len(edges)):
                extra=[e for i,e in enumerate(edges) if mask>>i&1]
                for b in range(1,n):
                    ties+=check(h,extra,b);count+=1
        print(n,count,ties,flush=True)
