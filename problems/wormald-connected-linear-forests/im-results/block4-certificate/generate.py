from itertools import combinations,permutations

# Enumerate labeled graphs with vertex 0 distinguished and ports first.
def labeled(degrees):
    n=len(degrees)
    def go(i,rem,E):
        if i==n:
            if not any(rem):yield tuple(E)
            return
        k=rem[i]
        if k<0:return
        available=[j for j in range(i+1,n) if rem[j]>0]
        for S in combinations(available,k):
            r=list(rem);r[i]=0
            for j in S:r[j]-=1
            if max(r,default=0)>n-i-2 and i<n-1:continue
            yield from go(i+1,r,E+[(i,j) for j in S])
    yield from go(0,list(degrees),[])

def connected(n,E,omit=None):
    adj=[[] for _ in range(n)]
    for u,v in E:
        if (u,v)==omit:continue
        adj[u].append(v);adj[v].append(u)
    seen={0};todo=[0]
    while todo:
        for v in adj[todo.pop()]:
            if v not in seen:seen.add(v);todo.append(v)
    return len(seen)==n

def relabel(E,P):return tuple(sorted((min(P[u],P[v]),max(P[u],P[v])) for u,v in E))

def rooted_blocks(n,k):
    seen=set();reps=[]
    for E in labeled([2]*k+[3]*(n-k)):
        if E in seen:continue
        for a in permutations(range(1,k)):
            for b in permutations(range(k,n)):
                seen.add(relabel(E,(0,)+a+b))
        if connected(n,E) and all(connected(n,E,e) for e in E):
            ports=tuple(range(1,k));sym=False
            if k==n: # arrange children around the cycle for reflection symmetry
                adj=[[] for _ in range(n)]
                for u,v in E:adj[u].append(v);adj[v].append(u)
                prev=0;v=min(adj[0]);p=[]
                while v:
                    p.append(v);u=next(w for w in adj[v] if w!=prev);prev,v=v,u
                ports=tuple(p);sym=True
            reps.append((n,E,0,ports,sym))
    return reps

if __name__=='__main__':
    import sys
    from pathlib import Path
    rows=[line.split() for line in (Path(__file__).parent/'profiles.txt').read_text().splitlines()]
    print(len(rows))
    for r,*A in rows:
        print(r,len(A))
        for a in A:print(a.replace(',', ' '))
    blocks=[(1,(),0,(0,0),False)]
    for n in range(3,8):
        for k in range(1,n+1):
            if (n-k)%2==0:blocks.extend(rooted_blocks(n,k))
    # Optional index/range selects blocks, useful for independent sharding.
    selected=list(enumerate(blocks))
    if len(sys.argv)>1:
        lo=int(sys.argv[1]);hi=int(sys.argv[2]) if len(sys.argv)>2 else lo+1
        selected=selected[lo:hi]
    print(len(selected))
    for i,(n,E,p,ports,sym) in selected:
        print(i,n,p,len(ports),len(E),int(sym))
        print(*(x for e in E for x in e));print(*ports)
