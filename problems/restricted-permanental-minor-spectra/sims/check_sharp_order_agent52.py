"""Exact regression for the sharp fixed-permanent construction (Agent 52)."""
from functools import lru_cache

def tree(e):
    t = [(0, 1)]
    n = 2
    while n + 2 <= e:
        d = [0] * n
        for x, y in t:
            d[x] += 1
            d[y] += 1
        v = d.index(1)
        t += [(v, n), (v, n+1)]
        n += 2
    if n < e:
        a, b = t.pop(0)
        t += [(a, n), (b, n)]
    return t

def example(e):
    if e == 0: return [3, 3]
    if e == 1: return [7, 3, 5]
    t = tree(e)
    deg = [0] * e
    for a, b in t:
        deg[a] += 1
        deg[b] += 1
    leaves = [v for v in range(e) if deg[v] == 1]
    n = 2*e-1+len(leaves)
    rows = [0]*n
    def add(i,j): rows[i] |= 1 << j
    for i, (a,b) in enumerate(t,e):
        add(a,i); add(b,i); add(i,a); add(i,b)
    for i,v in enumerate(leaves,2*e-1):
        add(v,v); add(v,i); add(i,v); add(i,i)
    for v in range(e):
        if deg[v] == 2: add(v,v)
    return rows

def calc(rows):
    n = len(rows)
    full = (1 << n)-1
    @lru_cache(None)
    def per(rr, cc):
        if not rr: return 1
        inds = [i for i in range(n) if rr >> i & 1]
        i = min(inds,key=lambda j:(rows[j]&cc).bit_count())
        mask = rows[i] & cc
        ans = 0
        while mask:
            bit = mask & -mask; mask ^= bit
            ans += per(rr ^ (1 << i), cc ^ bit)
        return ans
    return per(full,full), [[per(full^(1<<i),full^(1<<j)) for j in range(n)] for i in range(n)]

def contractible(rows):
    n=len(rows)
    cols=[sum((1<<i) for i in range(n) if rows[i]>>j&1) for j in range(n)]
    for i,r in enumerate(rows):
        if r.bit_count()!=2: continue
        for j,c in enumerate(cols):
            if c.bit_count()!=2 or not (r>>j&1): continue
            k=(c^(1<<i)).bit_length()-1
            l=(r^(1<<j)).bit_length()-1
            if not rows[k]>>l&1:return True
    return False

def main():
    for e in range(13):
        a=example(e)
        p, minors=calc(a)
        assert p==e+2
        assert len(a)==(e+2 if e<2 else 5*e//2)
        assert min(map(min,minors))>0
        assert not contractible(a)
        print(e,len(a),p,sorted({v for r in minors for v in r}),flush=True)
    counts={}
    for n in range(1,5):
        count=0
        for x in range(1<<(n*n)):
            a=[(x>>(n*i))&((1<<n)-1) for i in range(n)]
            if n>1 and any(r.bit_count()<2 for r in a):continue
            if contractible(a):continue
            p,mm=calc(a)
            if not p or not min(map(min,mm)):continue
            m=max(map(max,mm))
            assert n <= (1 if p==1 else 2 if p==2 else 3 if p==3 else 5*(p-2)//2)
            assert n<=max(3,4*m-5,3*m-2)
            count+=1
            counts[p]=max(counts.get(p,0),n)
        print('order',n,'noncontractible fully indecomposable labeled',count,flush=True)
    print('maxima',sorted(counts.items()))
if __name__=='__main__':main()
