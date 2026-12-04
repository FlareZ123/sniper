from itertools import combinations
from random import Random

def run(m,k,attachments,internal,check_all=True):
    n=m+len(attachments); t=n-m; E=set(range(m,n)); V=set(range(n)); r=n-k
    adj=[set() for _ in V]
    def add(a,b): adj[a].add(b); adj[b].add(a)
    for i in range(m): add(i,(i+1)%m)
    for i,j in enumerate(attachments,m): add(i,j); add(i,(j+1)%m)
    for a,b in internal: add(a,b)
    def good(F):
        W=V-F; seen={next(iter(W))}; stack=list(seen)
        while stack:
            for v in adj[stack.pop()]&W-seen: seen.add(v); stack.append(v)
        return seen==W
    def predicted(F):
        I=F-E; M={e for e in E if {attachments[e-m],(attachments[e-m]+1)%m}<=I}
        return (not I or any(I=={(i+j)%m for j in range(len(I))} for i in range(m))) and M<=F
    facets=[]
    for c in combinations(range(n),k):
        F=set(c); g=good(F)
        assert g==predicted(F),(m,k,attachments,c,g)
        if g: facets.append(frozenset(F))
    if t<k-2:
        link=[F-E for F in facets if E<=F]
        edges={tuple(sorted(e)) for F in link for e in combinations(F,2)}
        triangles={tuple(sorted(e)) for F in link for e in combinations(F,3)}
        def w(a,b):
            d=b-a
            if 2*d>m: return -1
            if 2*d<-m: return 1
            return 0
        assert all(w(a,b)+w(b,c)+w(c,a)==0 for a,b,c in triangles)
        assert all(tuple(sorted((i,(i+1)%m))) in edges for i in range(m))
        assert sum(w(i,(i+1)%m) for i in range(m))==1
        return len(facets),False
    def key(F):
        I=F-E; P=F&E; s=len(I)
        start=next((i for i in range(m) if I=={(i+j)%m for j in range(s)}),0)
        return s,start,tuple(sorted(P))
    facets.sort(key=key)
    prior=set()
    for i,F in enumerate(facets):
        ridges=[F-{v} for v in F if F-{v} in prior]
        if i:
            assert ridges,(m,k,attachments,F)
            if check_all:
                for A in facets[:i]:
                    assert any(A&F<=R for R in ridges),(m,k,attachments,A,F)
        prior.update(F-{v} for v in F)
    return len(facets),True

if __name__ == "__main__":
    rng=Random(20261204); num=cnt=shell=0
    for k in range(2,7):
        for m in range(max(3,2*k-1),max(3,2*k-1)+3):
            for t in range(0,k+2):
                for _ in range(2):
                    attachments=[rng.randrange(m) for _ in range(t)]
                    internal=[(a,b) for a,b in combinations(range(m,m+t),2) if attachments[a-m]==attachments[b-m] and rng.randrange(2)]
                    f,s=run(m,k,attachments,internal,check_all=True); num+=1; cnt+=f; shell+=s
    print(f'PASS {num} instances, {shell} shellable, {num-shell} non-CM cocycle certificates, {cnt} facets')
