"""Exhaustive small Ramsey (3,4) graph classification, no external graph atlas."""
from itertools import combinations

def good(adj):
    n=len(adj)
    for i,j in combinations(range(n),2):
        if adj[i]>>j&1 and adj[i]&adj[j]:return False
    for S in combinations(range(n),4):
        if all(not(adj[i]>>j&1) for i,j in combinations(S,2)):return False
    return True

def sig(a):
    d=[x.bit_count() for x in a]
    return tuple(sorted((d[i],tuple(sorted(d[j] for j in range(len(a)) if x>>j&1))) for i,x in enumerate(a)))

def iso(a,b):
    n=len(a)
    if sig(a)!=sig(b):return False
    da=[x.bit_count() for x in a];db=[x.bit_count() for x in b]
    sa=[(da[i],tuple(sorted(da[j] for j in range(n) if x>>j&1))) for i,x in enumerate(a)]
    sb=[(db[i],tuple(sorted(db[j] for j in range(n) if x>>j&1))) for i,x in enumerate(b)]
    cand=[[j for j in range(n) if sa[i]==sb[j]] for i in range(n)]
    order=sorted(range(n),key=lambda i:(len(cand[i]),-da[i],i)); p=[-1]*n
    def rec(k,used):
        if k==n:return True
        i=order[k]
        for j in cand[i]:
            if used>>j&1:continue
            if any((a[i]>>l&1)!=(b[j]>>p[l]&1) for l in order[:k]):continue
            p[i]=j
            if rec(k+1,used|1<<j):return True
            p[i]=-1
        return False
    return rec(0,0)

def classify(limit=8):
    layers=[[()]]
    for n in range(limit):
        reps=[];by_sig={}
        for a in layers[-1]:
            for S in range(1<<n):
                b=tuple(x|((1<<n) if S>>i&1 else 0) for i,x in enumerate(a))+(S,)
                if not good(b):continue
                k=sig(b);L=by_sig.setdefault(k,[])
                if any(iso(b,h) for h in L):continue
                L.append(b);reps.append(b)
        layers.append(reps)
    return layers

if __name__=='__main__':
    L=classify(8);print([len(x) for x in L]);assert len(L[6])==15 and len(L[8])==3
    import json
    old=json.load(open('glue15-graphs.json'))
    for k,name in [(6,'X'),(8,'Y')]:
        old_adj=[]
        for es in old[name]:
            a=[0]*k
            for i,j in es:a[i]|=1<<j;a[j]|=1<<i
            old_adj.append(tuple(a))
        assert len(old_adj)==len(L[k]) and all(any(iso(a,b) for b in old_adj) for a in L[k])
    print('PASS: independent exhaustive generation matches all 18 fixed gluing types')
