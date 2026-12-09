from collections import Counter
from itertools import combinations

def events(k):
    # fixed labels, independent DFS over event words, no memoization
    def walk(w, unopened, active, seen, r):
        if not unopened and active=={k}:
            if r==0: yield w+(k,)
            return
        for b in sorted(unopened|active):
            smaller={a for a in active if a<b}
            if any(b in seen[a] for a in smaller): continue
            upd={a:(seen[a]|{b} if a in smaller else seen[a]) for a in active}
            if b in unopened:
                yield from walk(w+(b,),unopened-{b},active|{b},upd|{b:set()},r)
            else:
                if b!=k:
                    yield from walk(w+(b,),unopened,active-{b},{a:s for a,s in upd.items() if a!=b},r)
                if r and smaller:
                    yield from walk(w+(b,),unopened,active,upd,r-1)
    yield from walk((k,),set(range(1,k)),{k},{k:set()},k-1)

def constraints(w):
    k=max(w);f={a:w.index(a) for a in range(1,k+1)};l={a:len(w)-1-w[::-1].index(a) for a in range(1,k+1)}
    C={i for i,b in enumerate(w) if any(f[a]<i<l[a] for a in range(1,b))}
    E={f[a] for a in f}|{l[a] for a in l}
    return f,l,C,E

def expansion(e):
    f,l,C,E=constraints(e)
    w=[]
    for i,b in enumerate(e):
        w.append(b)
        if i+1<len(e):
            s=min(a for a in f if f[a]<=i<l[a])
            if b!=s and e[i+1]!=s:w.append(s)
    return tuple(w)

def avoidance(w):
    f,l,_,_=constraints(w)
    return all(sum(w[i]==b for i in range(f[a]+1,l[a]))<=1 for a in f for b in f if b>a)

from math import factorial, comb
for k in range(2,6):
    hist=Counter();seen=set();total=0
    for e in events(k):
        f,l,C,E=constraints(e)
        assert len(e)==3*k-1 and len(E)==2*k and set(range(len(e)))==C|E and avoidance(e)
        w=expansion(e)
        assert all(a!=b for a,b in zip(w,w[1:])) and avoidance(w)
        _,_,Cw,Ew=constraints(w)
        assert len(w)-len(Cw)==3*k-2
        assert tuple(a for i,a in enumerate(w) if i in Cw|Ew)==e
        assert w not in seen;seen.add(w);hist[len(w)]+=1;total+=1
    assert hist[4*k-3] == factorial(k-1)*comb(3*k-3,k-1)//(2*k-1)
    print(k,total,dict(sorted(hist.items())),flush=True)
print("PASS event reconstruction and laminar formula")
