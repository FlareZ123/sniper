from itertools import combinations
import networkx as nx

def rank_mod(rows,p=1000000007):
    B={}
    for row in rows:
        a=[x%p for x in row]
        for j in sorted(B):
            c=a[j]
            if c: a=[(u-c*v)%p for u,v in zip(a,B[j])]
        j=next((i for i,x in enumerate(a) if x),None)
        if j is not None:
            z=pow(a[j],-1,p); B[j]=[(z*x)%p for x in a]
    return len(B)

def odd(t):
    n=2*t+1; D=t-1; E={}; a=lambda i:2*i-1; b=lambda i:2*i
    def add(u,v,c):
        e=tuple(sorted((u,v))); assert e not in E and c>0; E[e]=c
    for i in range(1,t+1):
        add(a(i),b(i),D); add(0,a(i),1)
    add(0,b(t),D-1); add(b(1),b(2),1); add(a(1),a(2),D-1)
    for i in range(3,t+1):
        add(b(1) if i==3 else b(i-1),a(i),D-1); add(b(2),b(i),1)
    sets=[{v} for v in range(1,n)]+[{a(i),b(i)} for i in range(1,t+1)]+[set(range(1,2*i+1)) for i in range(2,t+1)]
    return n,D,E,sets

def witness(n):
    if n<=5:
        return n,1,{tuple(sorted((i,(i+1)%n))):1 for i in range(n)},None
    if n==6:
        E={e:1 for S in (range(3),range(3,6)) for e in combinations(S,2)}
        E.update({(i,i+3):2 for i in range(3)})
        return 6,2,E,[{i} for i in range(6)]+[{i,i+3} for i in range(3)]
    if n%2: return odd((n-1)//2)
    N,D,E,sets=odd((n-2)//2)
    u,v=next(e for e,w in E.items() if w==D); del E[u,v]; E[u,N]=D; E[v,N]=D
    sets=[S|({N} if u in S else set()) for S in sets]+[{N},{u,N}]
    return n,D,E,sets

def check(n):
    N,D,E,sets=witness(n); assert N==n
    G=nx.Graph(); G.add_nodes_from(range(n)); G.add_weighted_edges_from((u,v,w) for (u,v),w in E.items())
    assert all(G.degree(v,weight='weight')==2*D for v in G)
    assert max(dict(G.degree()).values())==(2 if n<=5 else (n+1)//2)
    assert nx.stoer_wagner(G,weight='weight')[0]==2*D
    def row(S): return [int((u in S)!=(v in S)) for u,v in E]
    if sets is None: assert all(w==D for w in E.values())
    else:
        rows=[row(S) for S in sets]; assert all(sum(x*w for x,w in zip(R,E.values()))==2*D for R in rows)
        assert rank_mod(rows)==len(E),(n,rank_mod(rows),len(E))
    cuts=0
    if n<=15:
        R=[]
        for mask in range(1,1<<(n-1)):
            a=[((mask>>u)^(mask>>v))&1 for u,v in E]; w=sum(ae*we for ae,we in zip(a,E.values())); assert w>=2*D
            if w==2*D:R.append(a)
            cuts+=1
        if n>5: assert rank_mod(R)==len(E)
    if n>=7 and n%2:
        t=(n-1)//2; assert D==t-1 and sorted(dict(G.degree()).values())==[3]*(n-2)+[t,t+1]
    return cuts

if __name__=='__main__':
    print('PASS', 60-3+1,'orders 3..60;',sum(check(n) for n in range(3,61)),'exhaustive cuts through n=15; full rank modulo 1000000007')
