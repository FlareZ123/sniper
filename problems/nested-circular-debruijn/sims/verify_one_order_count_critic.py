from collections import Counter
from itertools import product

def words(n):
    m=1<<n; mask=m-1
    p=[0]; seen={0}
    def dfs(v):
        if len(p)==m:
            if v&((1<<(n-1))-1)==0:
                w=tuple(x>>(n-1) for x in p)
                for i in range(m):yield w[i:]+w[:i]
            return
        for b in (0,1):
            x=((v<<1)&mask)|b
            if x not in seen:
                p.append(x);seen.add(x)
                yield from dfs(x)
                seen.remove(x);p.pop()
    yield from dfs(0)

def criterion(w,n):
    m=1<<n; mask=m-1
    assert len(w)==m
    v=0
    for b in w[:n]:v=(v<<1)|b
    p=[]; g=[None]*m
    for i in range(m):
        assert g[v] is None
        p.append(v)
        b=w[(i+n)%m]
        g[v]=((v<<1)&mask)|(1-b)
        v=((v<<1)&mask)|b
    R=p[m-n:]+p[:1]; idx={v:i for i,v in enumerate(R)}
    reached=set(R); sigma=[]
    for v in R:
        x=g[v]
        while x not in idx:
            assert x not in reached
            reached.add(x);x=g[x]
        sigma.append(idx[x])
    if len(reached)!=m:return 0
    count=0
    for choice in product((0,1), repeat=n):
        succ=[sigma[i] if choice[i] else i+1 for i in range(n)]
        ok=True
        for v in range(n):
            seen=set()
            while v<n and v not in seen:
                seen.add(v);v=succ[v]
            if v<n:ok=False;break
        count+=ok
    return count

def direct_counts(n):
    result=Counter();prefixes=set(words(n))
    for w in words(n+1):
        if w[:1<<n] in prefixes:result[w[:1<<n]]+=1
    return result

def main():
    for n in range(1,6):
        count=Counter();endpoints=Counter();bad=None
        direct=direct_counts(n) if n<5 else None
        for w in words(n):
            c=criterion(w,n);count[c]+=1
            ends=w[:n]==(w[0],)*n and w[-n:]==(1-w[0],)*n
            if ends:
                endpoints[c]+=1
                if not c and bad is None:bad=''.join(map(str,w))
            assert not c or ends
            assert c<=2**max(0,n-2)
            if direct is not None:assert c==direct[w],(n,w,c,direct[w])
        print(n, 'all',sorted(count.items()),'endpoint', sorted(endpoints.items()),'nonextendible endpoint witness',bad)
if __name__=='__main__':main()
