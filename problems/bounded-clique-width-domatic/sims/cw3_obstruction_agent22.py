"""Exact clique-width decision certificate (Agent22, issue #2548)."""
from functools import lru_cache

def cw_decide(adj,k=3,want_stats=False):
    n=len(adj)
    def bits(x):
        while x:
            y=x&-x; yield y.bit_length()-1; x^=y
    def canon(groups):return tuple(sorted(g for g in groups if g))
    calls=0
    @lru_cache(None)
    def solve(P):
        nonlocal calls
        calls+=1
        S=sum(P)
        if S.bit_count()<=1:return True
        for g in P:
            if len({adj[v]&~S for v in bits(g)})>1:return False
        bad=[0]*n
        for i,g in enumerate(P):
            targets=g
            for j,h in enumerate(P):
                if i!=j and any((adj[v]&h)!=h for v in bits(g)):
                    targets|=h
            for v in bits(g):bad[v]=adj[v]&targets
        left=S; components=[]
        while left:
            current=left&-left; comp=0
            while current:
                comp|=current; left&=~current
                nex=0
                for v in bits(current):nex|=bad[v]
                current=nex&left
            components.append(comp)
        if len(components)>1:
            return all(solve(canon(g&c for g in P)) for c in components)
        if len(P)==k:return False
        for i,g in enumerate(P):
            if g.bit_count()<2:continue
            rest=g^(g&-g); h=rest
            while h:
                if solve(canon((*P[:i],*P[i+1:],h,g^h))):return True
                h=(h-1)&rest
        return False
    ans=solve(((1<<n)-1,)) if n else True
    return (ans,calls) if want_stats else ans

def induce(adj,vertices):
    return [sum(1<<j for j,v in enumerate(vertices) if adj[u]>>v&1) for u in vertices]

if __name__=='__main__':
    H=[192,96,160,64,128,6,11,21]
    assert all(not ((a>>i)&1) for i,a in enumerate(H))
    assert all((H[i]>>j&1)==(H[j]>>i&1) for i in range(8) for j in range(8))
    ans,calls=cw_decide(H,want_stats=True)
    assert not ans and calls==1245,(ans,calls)
    for i in range(8):
        assert cw_decide(induce(H,[j for j in range(8) if j!=i]))
    C6=[(1<<((i-1)%6))|(1<<((i+1)%6)) for i in range(6)]
    assert cw_decide(C6)
    assert not cw_decide(C6,k=2)
    print("PASS: H rejects after",calls,"states; all 8 deletions and C6 accepted at k=3; C6 rejects at k=2")
