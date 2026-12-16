"""Generate all loopless 2-connected degree>=3 multigraph kernels at a specified simple-cycle budget.
No graph library required. Pipe the output to the C++ rooted-block checker.
"""
import itertools

def degseqs(c,b):
    def rec(left,k,hi):
        if k==0:
            if left==0:yield ()
            return
        for x in range(min(hi,left),-1,-1):
            if left-x>(k-1)*x:continue
            for z in rec(left-x,k-1,x):yield (x+3,)+z
    yield from rec(2*c-2-b,b,2*c-2-b)

def matrices(ds):
    b=len(ds);rem=list(ds);edges=[]
    def row(i):
        if i==b-1:
            if rem[i]==0:yield tuple(edges)
            return
        need=rem[i]
        def cols(j,left):
            if j==b:
                if left==0:
                    old=rem[i];rem[i]=0;yield from row(i+1);rem[i]=old
                return
            if left<0 or left>sum(rem[j:]):return
            for m in range(min(left,rem[j])+1):
                rem[j]-=m
                if m:edges.append((i,j,m))
                yield from cols(j+1,left-m)
                if m:edges.pop()
                rem[j]+=m
        yield from cols(i+1,need)
    yield from row(0)

def biconnected(b,E):
    adj=[set() for _ in range(b)]
    for i,j,m in E:adj[i].add(j);adj[j].add(i)
    if b==2:return bool(E)
    for skip in range(b):
        s=next(i for i in range(b) if i!=skip)
        seen={s};todo=[s]
        while todo:
            u=todo.pop()
            for v in adj[u]-seen-{skip}:
                seen.add(v);todo.append(v)
        if len(seen)!=b-1:return False
    return True

def cyc(b,E):
    a=[[0]*b for _ in range(b)];d=0
    for i,j,m in E:a[i][j]=a[j][i]=m;d+=m*(m-1)//2
    def dfs(s,v,seen,w):
        z=w*a[v][s] if seen.bit_count()>=3 else 0
        for j in range(s+1,b):
            if a[v][j] and not seen>>j&1:z+=dfs(s,j,seen|1<<j,w*a[v][j])
        return z
    return d+sum(dfs(i,i,1<<i,1) for i in range(b))//2

def canonical(b,E):
    a=[[0]*b for _ in range(b)];deg=[0]*b
    for i,j,m in E:a[i][j]=a[j][i]=m;deg[i]+=m;deg[j]+=m
    groups=[[i for i in range(b) if deg[i]==x] for x in sorted(set(deg),reverse=True)]
    return min(tuple(a[i][j] for k,i in enumerate(p) for j in p[k+1:])
               for q in itertools.product(*(itertools.permutations(g) for g in groups))
               for p in [sum(q,())])

def kernels(D):
    c=2
    while c*(c+1)//2<=D:
        seen=set();raw=0;good=0
        for b in range(2,2*c-1):
            for ds in degseqs(c,b):
                for E in matrices(ds):
                    raw+=1
                    if not biconnected(b,E):continue
                    d=cyc(b,E)
                    if d>D:continue
                    key=(b,canonical(b,E))
                    if key in seen:continue
                    seen.add(key);good+=1
                    yield c,b,E,d
        print("rank",c,"raw",raw,"retained",good)
        c+=1

if __name__=="__main__":
    import sys
    for c,b,E,d in kernels(int(sys.argv[1]) if len(sys.argv)>1 else 10):
        print("K",d,b,len(E),*sum(([i,j,m] for i,j,m in E),[]))
