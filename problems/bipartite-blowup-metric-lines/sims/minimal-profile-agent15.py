from collections import deque, Counter
from fractions import Fraction
from itertools import combinations
from random import Random
from math import comb

stats=Counter()
def check(adj):
    n=len(adj); V=range(n); d=[]
    for r in V:
        a=[-1]*n; a[r]=0; q=deque([r])
        while q:
            x=q.popleft()
            for y in adj[x]:
                if a[y]<0: a[y]=a[x]+1; q.append(y)
        if -1 in a: return
        d.append(a)
    lines={(x,y):frozenset(z for z in V if d[x][z]+d[y][z]==d[x][y] or abs(d[x][z]-d[y][z])==d[x][y]) for x,y in combinations(V,2)}
    def line(x,y): return lines[tuple(sorted((x,y)))]
    cuts=set()
    for x in V:
        rem=set(V)-{x}; q=[rem.pop()]
        for v in q:
            for w in adj[v]&rem: rem.remove(w); q.append(w)
        if rem: cuts.add(x)
    stats['connected bases']+=1
    for mask in range(1,1<<n):
        T={x for x in V if mask>>x&1}
        if any(adj[t]&T for t in T): continue
        R=set(V)-T; s=len(R); p=2*s
        B={t for t in T if any(z!=t and adj[z]<=adj[t] for z in T)}
        D={t for t in T if any(z!=t and adj[z]==adj[t] for z in T)}
        F={t for t in T-B-cuts if len(adj[t])>=2}; f=len(F)
        assert len(T&cuts)<=s-1 and f>=len(T)-len(B)-2*s+1
        e_lines=[line(t,u) for t,u in combinations(F,2) if adj[t]&adj[u]]
        d_lines=[line(t,u) for t,u in combinations(D,2)]
        assert len(set(e_lines+d_lines))==len(e_lines)+len(d_lines)
        assert s*(len(e_lines)+f)>=2*f*f
        mix=0; lower=0
        for r in R:
            E={next(iter(pred)) for c in R if (pred:={t for t in adj[c]&T if d[r][t]==d[r][c]-1}) and len(pred)==1 and d[r][next(iter(pred))]>=2 and len({v for v in adj[c] if d[r][v]==d[r][c]-1})==1}
            assert len(E)<=s
            S=T-E-adj[r]; groups={}
            for t in S: groups.setdefault(line(r,t),[]).append(t)
            for g in groups.values():
                if len(g)<2: continue
                stats['retained colliding pairs']+=comb(len(g),2)
                for t,u in combinations(g,2):
                    assert d[t][u]==d[r][t]+d[r][u]
                for t in g:
                    assert t not in B and all(d[r][c]==d[r][t]-1 for c in adj[t])
                assert sum(len(adj[t]) for t in g)<=s-1
            assert len(groups)>=len(S&B)
            mix+=2*len({line(r,t) for t in T})
            lower+=2*len(S&B)
        tt=len({line(t,u) for t,u in combinations(T,2)})
        L=comb(p,2)+mix+tt
        assert L>=comb(p,2)+comb(len(D),2)+max(0,Fraction(2*f*f,s)-f)+lower
        stats['independent markings']+=1
        stats['anchors']+=s

def base(a,b,mask):
    adj=[set() for _ in range(a+b)]
    for i in range(a):
        for j in range(b):
            if mask>>(i*b+j)&1: adj[i].add(a+j); adj[a+j].add(i)
    return adj
for n in range(2,8):
    for a in range(1,n//2+1):
        b=n-a
        for mask in range(1<<(a*b)): check(base(a,b,mask))
rng=Random(20261201)
for _ in range(1500):
    a=rng.randint(2,6); b=rng.randint(2,6)
    check(base(a,b,rng.getrandbits(a*b)))
print(dict(stats))
