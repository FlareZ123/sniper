from math import comb
from itertools import combinations, product
from collections import Counter
import random

def graph_counts(m):
    N=[0]+[comb(m-1,j-1) for j in range(1,m+1)]
    h0=sum(j*N[j] for j in range(1,m+1))
    ell=(1-h0)%(m-1)
    N[1]+=ell
    h=h0+ell
    return N,h,ell

def actual_graph(m):
    N,h,_=graph_counts(m)
    cs=[]
    u=1
    for j in range(1,m+1):
        for _ in range(N[j]):
            cs.append(list(range(u,u+j)))
            u+=j
    adj=[set() for _ in range(h+1)]
    for v in range(1,h+1):
        adj[0].add(v); adj[v].add(0)
    for cc in cs:
        for i,j in combinations(cc,2):
            adj[i].add(j);adj[j].add(i)
    return cs,adj

def direct_deck(adj, labels, s,k):
    out=Counter()
    for sub in combinations(range(len(adj)),s):
        seen={sub[0]}
        stack=[sub[0]]
        S=set(sub)
        while stack:
            w=stack.pop()
            for v in adj[w]&S-seen:
                seen.add(v);stack.append(v)
        if len(seen)==s:
            w=tuple(sum(labels[v]==a for v in sub) for a in range(k))
            out[w]+=1
    return out

def decode(m, k, decks):
    N,h,_=graph_counts(m)
    B=comb(h-1,m-2);C=comb(h,m-1)
    Q,R=divmod(C,B)
    sums=[sum(w[a]*z for w,z in decks[m].items()) for a in range(k)]
    c=[int(v%B>=R) for v in sums]
    assert sum(c)==1
    t=[v//B-Q*cc for v,cc in zip(sums,c)]
    assert sum(t)==h
    got={}
    def prod_bin(v,w):
        ans=1
        for a,b in zip(v,w):
            if b<0 or b>a:return 0
            ans*=comb(a,b)
        return ans
    for s in range(m,1,-1):
        residual=Counter()
        for w,z in decks[s].items():
            z-=prod_bin(t,[x-y for x,y in zip(w,c)])
            for j, hist in got.items():
                for v,mult in hist.items():
                    z-=mult*prod_bin(v,w)
            assert z>=0
            if z:residual[w]=z
        assert sum(residual.values())==N[s]
        got[s]=residual
    remaining=t[:]
    for hist in got.values():
        for w,z in hist.items():
            for a in range(k):
                remaining[a]-=w[a]*z
    assert min(remaining)>=0 and sum(remaining)==N[1]
    got[1]=Counter({tuple(int(i==a) for i in range(k)):x for a,x in enumerate(remaining) if x})
    return c,got

def truth(cs, labels,k):
    out={}
    for cc in cs:
        s=len(cc)
        out.setdefault(s,Counter())[tuple(sum(labels[v]==a for v in cc) for a in range(k))]+=1
    return [int(labels[0]==a) for a in range(k)],out

rng=random.Random(46)
tests=0
for m,k,exhaustive,num in [(3,2,True,0),(3,3,False,200),(3,5,False,100),(4,2,False,20),(4,3,False,20)]:
    cs,adj=actual_graph(m)
    lab_iter=product(range(k),repeat=len(adj)) if exhaustive else ([rng.randrange(k) for _ in adj] for _ in range(num))
    for lab in lab_iter:
        decks={s:direct_deck(adj,lab,s,k) for s in range(2,m+1)}
        assert decode(m,k,decks)==truth(cs,lab,k)
        tests+=1
print("Direct graph enumeration decoding:",tests,"PASS")
variants=0
for m in range(3,61):
    N,h,ell=graph_counts(m)
    B=comb(h-1,m-2);C=comb(h,m-1);Q,R=divmod(C,B)
    assert h%(m-1)==1 and N[m]==1 and R>m and R+m<B
    base=[0]+[comb(m-1,j-1) if j%2 else 0 for j in range(1,m+1)]
    def y(x,s):
        return sum(comb(j-1,s-1)*x[j] for j in range(s,m+1))
    for r in range(2,m+1):
        x=[0]+[base[j]+((-1)**j*comb(r-1,j-1) if j<=r else 0) for j in range(1,m+1)]
        assert all(0<=x[j]<=N[j] for j in range(1,m+1))
        assert all(y(x,s)-y(base,s)==((-1)**r if s==r else 0) for s in range(1,m+1))
        variants+=1
print("Arithmetic and Pascal localized variants:",variants,"PASS")
