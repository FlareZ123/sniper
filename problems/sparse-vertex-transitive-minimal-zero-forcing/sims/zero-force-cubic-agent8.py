from itertools import product
from collections import deque
from math import gcd
import random

def closure(adj, seed):
    blue=set(seed)
    q=deque(blue)
    while q:
        u=q.popleft()
        w=adj[u]-blue
        if len(w)==1:
            x=w.pop(); blue.add(x); q.append(x)
            q.extend(adj[x]&blue)
    return blue

def blowup(m,t):
    return [{j*t+b for j in ((i-1)%m,(i+1)%m) for b in range(t)} for i in range(m) for a in range(t)]

def exhaustive(adj):
    n=len(adj); valid=bytearray(1<<n); histogram={}
    for mask in range((1<<n)-1,-1,-1):
        if len(closure(adj,[i for i in range(n) if mask>>i&1]))==n: valid[mask]=1
    for mask in range(1<<n):
        if valid[mask] and not any(valid[mask^(1<<i)] for i in range(n) if mask>>i&1):
            k=mask.bit_count(); histogram[k]=histogram.get(k,0)+1
    return histogram

def base(m):
    n=2*m*m; adj=[set() for _ in range(n)]
    def idx(side,x,y): return side*m*m+(x%m)*m+y%m
    for x,y in product(range(m),repeat=2):
        u=idx(0,x,y)
        for a,b in [(0,0),(1,0),(0,1)]:
            v=idx(1,x+a,y+b); adj[u].add(v); adj[v].add(u)
    return adj

def bfs(adj,start,allowed):
    par={start:None}; q=deque([start])
    while q:
        u=q.popleft()
        for v in sorted(adj[u]&allowed):
            if v not in par: par[v]=u; q.append(v)
    return par

def st_order(adj,s,t):
    a=[set(x) for x in adj]; a[s].remove(t); a[t].remove(s)
    par=bfs(a,s,set(range(len(adj))))
    order=[t]
    while order[-1]!=s: order.append(par[order[-1]])
    order.reverse(); used=set(order)
    while len(used)<len(adj):
        comp=set(bfs(adj,min(set(range(len(adj)))-used),set(range(len(adj)))-used))
        boundary=sorted(set().union(*(adj[u] for u in comp))&used,key=order.index)
        assert len(boundary)>=2
        a,b=boundary[:2]; u=min(adj[a]&comp); v=min(adj[b]&comp)
        par=bfs(adj,u,comp); ear=[v]
        while ear[-1]!=u: ear.append(par[ear[-1]])
        ear.reverse(); order[order.index(a)+1:order.index(a)+1]=ear; used.update(ear)
    pos={x:i for i,x in enumerate(order)}
    assert order[0]==s and order[-1]==t
    for u in order[1:-1]:
        assert any(pos[v]<pos[u] for v in adj[u]) and any(pos[v]>pos[u] for v in adj[u])
    return order

def expand(adj):
    darts=[(u,v) for u,ns in enumerate(adj) for v in sorted(ns)]; idx={d:i for i,d in enumerate(darts)}
    return [{idx[v,u]}|{idx[u,w] for w in adj[u] if w!=v} for u,v in darts],darts,idx

def seeds(adj,order,idx,limit=1000):
    pos={x:i for i,x in enumerate(order)}; s,t=order[0],order[-1]
    choices=[[v for v in sorted(adj[u]) if pos[u]<pos[v] and (u,v)!=(s,t)] for u in order[:-1]]
    count=1
    for x in choices: count*=len(x)
    assert count==2**(len(adj)//2)
    if count<=limit: parents=product(*choices)
    else:
        rng=random.Random(8); parents=(tuple(rng.choice(x) for x in choices) for _ in range(limit))
    result=set()
    for p in parents:
        parent=set(zip(order[:-1],p)); seed={idx[s,t],idx[t,s]}
        seed|={idx[u,v] for u in order for v in adj[u] if pos[u]<pos[v] and (u,v) not in parent}
        assert len(seed)==len(adj)//2+2
        result.add(frozenset(seed))
    if count<=limit: assert len(result)==count
    return result

def double_cover(adj):
    return [{2*v+(1-i%2) for v in adj[i//2]} for i in range(2*len(adj))]

def minimalize(adj,seed):
    seed=set(seed)
    assert len(closure(adj,seed))==len(adj)
    for u in sorted(seed):
        if len(closure(adj,seed-{u}))==len(adj): seed.remove(u)
    assert all(len(closure(adj,seed-{u}))!=len(adj) for u in seed)
    return frozenset(seed)

def check_short_word_group(L):
    inverse={'a':'A','A':'a','b':'b'}
    def mul(w,c): return w[:-1] if w and inverse[c]==w[-1] else w+c
    ball={''}; frontier={''}
    for _ in range(L):
        frontier={mul(w,c) for w in frontier for c in inverse}-ball; ball|=frontier
    ball=sorted(ball); B=set(ball)
    a={w:mul(w,'a') for w in ball if mul(w,'a') in B}
    a.update(zip(sorted(B-set(a)),sorted(B-set(a.values())))); A={v:u for u,v in a.items()}
    b={w:mul(w,'b') if mul(w,'b') in B else w for w in ball}
    assert len(A)==len(ball) and all(b[b[w]]==w for w in ball)
    for w in B-{''}:
        q=''
        for c in w: q={'a':a,'A':A,'b':b}[c][q]
        assert q==w
    return len(ball)

if __name__=='__main__':
    cases=[]
    for m,t in [(5,2),(6,2),(7,2),(8,2),(5,3)]:
        g=gcd(m,2); h=exhaustive(blowup(m,t)); assert h=={m*(t-1)+g:(m//g)**g*t**(m-g)};cases.append((m,t,h))
    print('exhaustive blowups',cases,flush=True)
    for m in range(2,7):
        H=base(m); X,darts,idx=expand(H); s,t=0,min(H[0]); order=st_order(H,s,t)
        sets=seeds(H,order,idx)
        assert all(len(closure(X,S))==len(X) for S in sets)
        if m==2:
            Y=double_cover(X); assert len(bfs(Y,0,set(range(len(Y)))))==len(Y)
            lifts={minimalize(Y,{2*u+i for u in S for i in range(2)}) for S in sets}
            assert len(lifts)==len(sets) and {frozenset(u//2 for u in T) for T in lifts}==sets
        print('m',m,'n',len(X),'min size',len(H)//2+2,'distinct tests',len(sets),flush=True)
    print('short word balls',[(L,check_short_word_group(L)) for L in range(3,10)],flush=True)
