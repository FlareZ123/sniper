"""Exact integer checks for Ehrenborg--Kitaev--Steingrimsson Q8.2."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import comb

def std(x):
    ranks = [0]*len(x)
    for r,i in enumerate(sorted(range(len(x)), key=x.__getitem__)):
        ranks[i] = r
    return tuple(ranks)

@lru_cache(None)
def av321(n):
    if n == 0: return ((),)
    out = []
    for p in av321(n-1):
        for i in range(n-1,-1,-1):
            if i < n-2 and p[i] > p[i+1]: break
            out.append(p[:i]+(n-1,)+p[i:])
    return tuple(out)

@lru_cache(None)
def adjacency(n):
    V = av321(n)
    ix = {p:i for i,p in enumerate(V)}
    A = [Counter() for _ in V]
    for p in av321(n+1):
        A[ix[std(p[:-1])]][ix[std(p[1:])]] += 1
    return A

def trace(n,d):
    A = adjacency(n)
    total = 0
    for i in range(len(A)):
        v = {i:1}
        for _ in range(d):
            w = defaultdict(int)
            for j,a in v.items():
                for k,b in A[j].items(): w[k] += a*b
            v = w
        total += v.get(i,0)
    return total

def comps(r,l):
    if l == 1:
        yield (r,)
        return
    for x in range(r+1):
        for t in comps(r-x,l-1):
            yield (x,)+t

def stable(n,d):
    assert n>d>=1
    ans = 1
    for w in product('LRN',repeat=d):
        L = [i for i in range(d) if w[i]=='L']
        R = [i for i in range(d) if w[i]=='R']
        N = [i for i in range(d) if w[i]=='N']
        l,r = len(L),len(R)
        if not l or not r: continue
        def beta(a):
            q,s = divmod(a,d)
            return q*r+sum(x<s for x in R)-1
        B = [max(beta(a)+1,beta(b))
             for a,b in zip(L,L[1:]+[L[0]+d])]
        U = [beta(a+n+1) for a in L]
        if N:
            for j,a in enumerate(L):
                nextN = min(x if x>a else x+d for x in N)
                U[j] = min(U[j],beta(nextN))
        for t in comps(r,l):
            off = [0]
            for x in t[:-1]: off.append(off[-1]+x)
            lo = max(b-v for b,v in zip(B,off))
            hi = min(b-v for b,v in zip(U,off))
            ans += max(0,hi-lo+1)
    return ans

def diagonal(d):
    total = 0
    for p in av321(d):
        tau = [0]*d
        for i,r in enumerate(p): tau[r]=i
        mx,inv = [-1]*(d+1),[-1]*(d+1)
        for i in range(d-1,-1,-1):
            mx[i] = max(p[i],mx[i+1])
            inv[i] = max(inv[i+1], max((x for x in p[i+1:] if x<p[i]),default=-1))
        a = [0]*(d+1)
        a[0] = 1
        for r,i in enumerate(tau):
            j = next((k for k in range(i+1,d) if p[k]<r),d)
            lo = 1+max(inv[i],mx[j])
            b,pref = [0]*(d+1),0
            for t in range(d+1):
                if t>=lo:
                    b[t]=a[t]+(pref if t>0 and tau[t-1]>=i else 0)
                pref += a[t]
            a = b
        total += sum(a)
    return total

def layers(n,d):
    full = (1<<d)-1
    def rotate(mask,a):
        a %= d
        return ((mask >> a) | (mask << (d-a))) & full
    def dfs(E):
        k = len(E)
        if k == n+1: return 1
        free = full
        for a in range(1,k):
            x,y = E[a],rotate(E[k-a],a)
            if x&y: return 0
            free &= x|y
        total,sub = 0,free
        while True:
            total += dfs(E+[sub])
            if sub==0: break
            sub = (sub-1)&free
        return total
    return sum(dfs([0,e]) for e in range(1<<d))

def main():
    stable_checks = 0
    for d in range(1,6):
        for n in range(d+1,min(2*d+3,9)):
            assert stable(n,d)==trace(n,d),(n,d)
            stable_checks += 1
    print('stable graph trace checks:',stable_checks,flush=True)
    for d in range(1,9):
        assert diagonal(d)==trace(d,d),d
    print('diagonal graph trace checks: 8',flush=True)
    vals = [diagonal(d) for d in range(1,11)]
    assert vals==[2,9,40,173,726,2980,12062,48433,193678,773166]
    print('diagonal:',vals,flush=True)
    for d in range(1,8):
        slope = (d-1)*comb(2*d-2,d-1)
        for n in range(d+1,2*d+1):
            assert stable(n+d,d)-stable(n,d)==slope,(n,d)
    print('stable increment checks: 28',flush=True)
    for n in range(1,5):
        for d in range(1,8):
            assert layers(n,d)==trace(n,d),(n,d)
    print('binary-layer graph trace checks: 28',flush=True)

if __name__=='__main__': main()
