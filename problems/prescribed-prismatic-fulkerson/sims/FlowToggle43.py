"""Linear-time two-purity-toggle flow, exact with connected unchanged pure subgraph."""
from collections import deque,defaultdict
from itertools import combinations
from random import Random
from FlowHardness43 import odd

def data(w):
    n=len(w)//2;pos=[[] for _ in range(n)]
    for i,v in enumerate(w):pos[v].append(i)
    O={v for v,(i,j) in enumerate(pos) if (i-j)%2==0}
    G=[(w[i],w[(i+1)%len(w)]) if i%2==0 else (w[(i+1)%len(w)],w[i]) for i in range(len(w))]
    return O,G,{v:pos[v][0]%2 for v in O}

def solve(w,p,q):
    O,G,sg=data(w);T={p,q};allowed=set(range(len(w)//2))-(O-T)
    for s,t in [(p,q),(q,p)]:
        if s in O and sg[s]!=0 or t in O and sg[t]!=1:continue
        adj=[[] for _ in range(len(w)//2)];res=[0]*(2*len(G));chosen=[]
        for i,(a,b) in enumerate(G):
            if a==b or a not in allowed or b not in allowed:continue
            res[2*i]=1;adj[a].append((b,2*i));adj[b].append((a,2*i+1));chosen.append(i)
        for it in range(2):
            pre={s:None};Q=deque([s])
            while Q and t not in pre:
                a=Q.popleft()
                for b,i in adj[a]:
                    if res[i] and b not in pre:pre[b]=(a,i);Q.append(b)
            if t not in pre:break
            a=t
            while a!=s:
                b,i=pre[a];res[i]-=1;res[i^1]+=1;a=b
        else:
            z=[i%2 for i in range(len(w))]
            for i in chosen:
                if res[2*i]==0:z[i]^=1
            W={v for i,v in enumerate(w) if z[i]!=z[i-1]}
            assert odd(w,W)==O^T
            return W
    return None

def connected_pure(w,T):
    O,G,_=data(w);S=O-T
    if not S:return True
    adj=defaultdict(set)
    for a,b in G:
        if a in S and b in S:adj[a].add(b);adj[b].add(a)
    seen={next(iter(S))};q=list(seen)
    for a in q:
        for b in adj[a]-seen:seen.add(b);q.append(b)
    return seen==S

def genuine(k,rng):
    w=[None]*(4*k)
    for c in (0,1):
        blocks=list(range(1,k));rng.shuffle(blocks);last=1
        for i,j in enumerate(blocks):
            ent=2*j+rng.randrange(2);w[4*(last//2)+2*c+last%2]=w[4*(ent//2)+2*c+ent%2]=c*k+i;last=ent^1
        w[4*(last//2)+2*c+last%2]=w[2*c]=c*k+k-1
    return w

if __name__=='__main__':
    rng=Random(43);tests=exact=0;strict=None
    for n in range(2,11):
        for rep in range(60):
            w=list(range(n))*2;rng.shuffle(w);O,G,_=data(w);att={frozenset(odd(w,{v for v in range(n) if W>>v&1})) for W in range(1<<n)}
            for p,q in combinations(range(n),2):
                W=solve(w,p,q);want=frozenset(O^{p,q}) in att
                assert W is None or want
                if connected_pure(w,{p,q}):assert (W is not None)==want;exact+=1
                tests+=1
    print('random circle comparisons:',tests,'connected-unchanged exact:',exact)
    for k in (4,6,8,10,12,16,24,32):
        ok=conn=0;size=0;strict=None
        for i in range(2000):
            w=genuine(k,rng);p=rng.randrange(k);q=k+rng.randrange(k);O,G,_=data(w);W=solve(w,p,q);ok+=W is not None;conn+=connected_pure(w,{p,q})
            if W is not None and len(O^{p,q})>size:size=len(O^{p,q});strict=(w,p,q,sorted(W))
        print('k',k,'pass',ok,'connected',conn,'largest certified mismatch',size,flush=True)
        if k==16:print('large witness',strict,flush=True)
