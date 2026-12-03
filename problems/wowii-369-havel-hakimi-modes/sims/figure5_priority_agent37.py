"""Exact reconstruction of the 2009 Figure 5 witness and odd-order adaptation."""
from collections import Counter

def build(extra=False):
    edges=[(i,i+1) for i in range(3)]
    nxt=4
    supports=[]
    for b in range(4):
        v,u=nxt,nxt+1
        nxt+=2
        supports += [v,u]
        edges += [(b,v),(v,u)]
        for s,leaves in [(v,5),(u,6)]:
            for _ in range(leaves):
                edges.append((s,nxt)); nxt+=1
    if extra:
        edges.append((supports[0],nxt)); nxt+=1
    adj=[set() for _ in range(nxt)]
    for i,j in edges:
        adj[i].add(j);adj[j].add(i)
    assert len(edges)==nxt-1
    seen={0}; stack=[0]
    while stack:
        for v in adj[stack.pop()]:
            if v not in seen:seen.add(v);stack.append(v)
    assert len(seen)==nxt
    S={next(iter(N)) for N in adj if len(N)==1}
    assert S==set(supports) and len(S)==8
    assert all(N&S for N in adj)
    ds=sorted(map(len,adj),reverse=True)
    freq=Counter(ds); modes=[d for d,f in freq.items() if f==max(freq.values())]
    assert modes==[1]
    k=0
    trace=[]
    while 0 not in ds:
        d=ds.pop(0)
        assert 0<d<=len(ds)
        for i in range(d):ds[i]-=1
        ds.sort(reverse=True);k+=1
        trace.append(dict(sorted(Counter(d for d in ds if d!=1).items(),reverse=True)))
    assert k==8 and nxt==(57 if extra else 56)
    print(nxt,dict(sorted(freq.items(),reverse=True)),k,trace)
    return nxt,8,k,len(modes)

if __name__=="__main__":
    n,t,k,m=build(False);assert t<1+k and t>=m+(n%2)*k
    n,t,k,m=build(True);assert t<m+(n%2)*k
    print("Both exact traces PASS")
