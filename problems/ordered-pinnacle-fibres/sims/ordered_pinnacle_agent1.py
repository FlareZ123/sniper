"""Independent ordered-pinnacle regression; integer arithmetic only."""
from collections import Counter
from itertools import permutations, product
from random import Random


def peaks(p):
    return tuple(p[i] for i in range(1, len(p)-1) if p[i-1] < p[i] > p[i+1])


def code(p):
    return tuple(sum(x < i for x in p[:p.index(i)]) for i in range(1, len(p)+1))


def count(n, s):
    if len(set(s)) != len(s) or any(not 1 <= p <= n for p in s):
        return 0
    k = len(s)
    d = [min(a, b) for a,b in zip((n+1,)+s, s+(n+1,))]
    dp = Counter({0:1})
    for j in range(n, 0, -1):
        if j in s:
            continue
        nxt = Counter()
        for closed, v in dp.items():
            arms = 2*(1+sum(p>j for p in s)-closed)
            both = sum(x>j for x in d)-closed
            if arms > 0:
                nxt[closed] += arms*v
            if both > 0 and closed < k+1:
                nxt[closed+1] += both*v
        dp = nxt
    return dp[k+1] if n else int(not s)


def rec(r,s,t):
    # Coordinates are descending high-valley deletion ranks, then c_p.
    def walk(l,rr,j,path):
        if j == t:
            yield path+(l+1,)
            return
        for d in range(l):
            yield from walk(l-1,rr,j+1,path+(d,))
        for d in range(l+3,l+3+rr):
            yield from walk(l,rr-1,j+1,path+(d,))
    return walk(r,s,0,())


def le(a,b):
    return all(x<=y for x,y in zip(a,b))


def join(r,s,t,a,b):
    l,rr=r,s
    out=[]
    for z in map(max,a[:t],b[:t]):
        d = l+3 if l <= z < l+3 else z
        assert 0<=d<l or l+3<=d<l+3+rr
        out.append(d)
        if d<l:
            l-=1
        else:
            rr-=1
    return tuple(out)+(l+1,)


def upper_min(r,s,t,a,b):
    # Independent state-graph search of feasible common upper bounds.
    z=tuple(map(max,a,b))
    paths=[]
    def walk(l,rr,j,path):
        if j==t:
            if l+1>=z[-1]:paths.append(path+(l+1,))
            return
        if z[j]<l:walk(l-1,rr,j+1,path+(z[j],))
        d=max(z[j],l+3)
        if d<l+3+rr:walk(l,rr-1,j+1,path+(d,))
    walk(r,s,0,())
    assert paths
    return tuple(map(min,zip(*paths)))


def random_path(r,s,t,rng):
    l,rr=r,s;path=[]
    for _ in range(t):
        d=rng.choice(list(range(l))+list(range(l+3,l+3+rr)))
        path.append(d)
        if d<l:l-=1
        else:rr-=1
    return tuple(path)+(l+1,)


def nojoin(r,s):
    p=(0,0,0,0,r-1,r-3)
    q=(0,r+2,r+2,r+2,0,r-1)
    g=(0,r+2,r+2,r+2,r+2,r)
    u=(r+3,r+3,r+3,r+3,r-1,r)
    def valid(a):
        l,rr=r,s
        for x in a[:-1]:
            if 0<=x<l:l-=1
            elif l+3<=x<l+3+rr:rr-=1
            else:return False
        return a[-1]==l+1
    assert all(valid(a) for a in (p,q,g,u)),(r,s,p,q,g,u)
    assert all(le(a,b) for a in (p,q) for b in (g,u))
    z=tuple(map(max,p,q));w=tuple(map(min,g,u))
    assert z[:4]==w[:4] and z[4]==w[4]
    assert not any(valid(z[:5]+(last,)) for last in range(1,r+2))


def main():
    words=0; perms=0
    for n in range(9):
        c=Counter(peaks(p) for p in permutations(range(1,n+1)))
        perms+=sum(c.values())
        for k in range((n+1)//2+1):
            for s in permutations(range(1,n+1),k):
                assert count(n,s)==c[s],(n,s)
                words+=1
    factors=0; pairs=0
    for r,s in product(range(1,5),repeat=2):
        for t in range(1,min(3,r+s)+1):
            if r+s+1>5:continue
            k=r+s+1;n=2*k+1;p=k+2-t
            if p<3:continue
            hi=tuple(range(k+3,n+1));sigma=hi[:r]+(p,)+hi[r:]
            valleys=sorted(set(range(1,n+1))-set(sigma))
            D=tuple(min(a,b) for a,b in zip((n+1,)+sigma,sigma+(n+1,)))
            observed=set()
            for v in permutations(valleys):
                if any(a>=b for a,b in zip(v,D)):continue
                w=tuple(x for pair in zip(v,sigma) for x in pair)+(v[-1],)
                c=code(w)
                observed.add(tuple(c[x-1] for x in range(p+t,p,-1))+(c[p-1],))
            C=set(rec(r,s,t));assert C==observed,(r,s,t)
            factors+=1
            if t<=min(r,s):
                for a,b in product(C,repeat=2):
                    J=join(r,s,t,a,b)
                    assert J in C and le(a,J) and le(b,J)
                    assert all(le(J,u) for u in C if le(a,u) and le(b,u))
                    pairs+=1
    for r,s in product(range(5,11),repeat=2):nojoin(r,s)
    rng=Random(1542);trials=0
    for t in range(1,5):
        for r,s in product(range(t,t+4),repeat=2):
            for _ in range(100):
                a,b=(random_path(r,s,t,rng) for _ in range(2))
                assert join(r,s,t,a,b)==upper_min(r,s,t,a,b)
                trials+=1
    print('PASS',trials,'state-graph joins;',perms,'permutations',words,'ordered words',factors,'factor comparisons',pairs,'join pairs',36,'symbolic witness instances')

if __name__=='__main__':main()
