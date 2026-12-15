"""Exact diagnostics for the weighted dual-forest matching sector theorem."""
from fractions import Fraction as F
from itertools import product
import random


def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return out


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def prod(xs):
    out=[1]
    for x in xs: out=mul(out,x)
    return out


def trimmed(p):
    while len(p)>1 and p[-1]==0: p.pop()
    return p


def direct(n,edges,a,b):
    out=[0]
    for mask in range(1<<len(edges)):
        used=set(); factors=[]
        for j,(u,v) in enumerate(edges):
            if mask>>j&1:
                if u in used or v in used: break
                used.update((u,v)); factors.append([0,1])
            else: factors.append([1,b[j]])
        else:
            factors.extend([1,a[u]] for u in range(n) if u not in used)
            out=add(out,prod(factors))
    return trimmed(out)


def rooted(n,edges,a,b):
    adj=[[] for _ in range(n)]
    for j,(u,v) in enumerate(edges):
        adj[u].append((v,j)); adj[v].append((u,j))
    seen=set()
    def go(v,parent):
        seen.add(v)
        children=[(j,*go(u,v)) for u,j in adj[v] if u!=parent]
        freechild=[mul([1,b[j]],f) for j,f,g in children]
        blocked=prod(freechild)
        free=mul([1,a[v]],blocked)
        for i,(j,f,g) in enumerate(children):
            free=add(free,mul(mul([0,1],g),prod(freechild[:i]+freechild[i+1:])))
        return free,blocked
    answer=[1]
    for v in range(n):
        if v not in seen: answer=mul(answer,go(v,-1)[0])
    return trimmed(answer)


def spectral(n,edges,b):
    # PSD of sqrt(3) I - B; divide every Schur pivot by sqrt(3).
    # Internal zero pivots are impossible in a PSD matrix with a nonzero
    # off-diagonal entry still present. A zero final pivot is permitted.
    adj=[[] for _ in range(n)]
    for j,(u,v) in enumerate(edges):
        adj[u].append((v,j)); adj[v].append((u,j))
    seen=set()
    def go(v,parent):
        seen.add(v); d=F(1)
        for u,j in adj[v]:
            if u==parent: continue
            q=go(u,v)
            if q<=0: return F(-1)
            d-=F(1,3)/b[j]/q
        return d
    for v in range(n):
        if v not in seen and go(v,-1)<0: return False
    return True


def test(n,edges,a,b):
    p=direct(n,edges,a,b)
    assert p==rooted(n,edges,a,b), (n,edges,a,b,p)
    assert all(x>0 for x in p)
    if spectral(n,edges,b):
        assert all(p[i]*p[i]>=p[i-1]*p[i+1] for i in range(1,len(p)-1)), (edges,a,b,p)
        return 1
    return 0


def prufer(n,seq):
    deg=[1]*n
    for v in seq: deg[v]+=1
    edges=[]
    for v in seq:
        u=next(i for i,d in enumerate(deg) if d==1)
        edges.append((u,v)); deg[u]-=1; deg[v]-=1
    edges.append(tuple(i for i,d in enumerate(deg) if d==1))
    return edges


def main():
    rng=random.Random(801215); total=qualified=0
    for n in range(2,6):
        for seq in product(range(n),repeat=n-2):
            edges=prufer(n,seq)
            for b in product((1,2,4),repeat=n-1):
                a=[rng.randrange(6) for _ in range(n)]
                qualified+=test(n,edges,a,b);total+=1
    for _ in range(1200):
        n=rng.randrange(2,11)
        edges=prufer(n,[rng.randrange(n) for _ in range(n-2)])
        deg=[sum(v in e for e in edges) for v in range(n)]
        lo=F(4*(max(deg)-1),3) if max(deg)>1 else F(1,3)
        b=[lo+F(rng.randrange(7),3) for e in edges]
        a=[F(rng.randrange(13),2) for _ in range(n)]
        assert spectral(n,edges,b)
        qualified+=test(n,edges,a,b);total+=1
    for n in range(2,11):
        edges=[(v,v+1) for v in range(n-1)]
        for b in product((1,2),repeat=n-1):
            if any(b[i]==b[i+1]==1 for i in range(len(b)-1)): continue
            assert spectral(n,edges,b)
            qualified+=test(n,edges,[rng.randrange(20) for _ in range(n)],b);total+=1
    print(f'PASS: {total} exact matching-vs-tree-DP comparisons; {qualified} spectral-qualified LC checks')

if __name__=='__main__': main()
