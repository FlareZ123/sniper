"""Exact threshold-state DP for minimal rho-Naples strategies (one-based spots).

No dependency beyond Python 3. Counts use arbitrary-size integers. Restrictions
are per-car allowed canonical budgets, NOT a change to the minimality predicate.
"""
from functools import lru_cache
from itertools import product
import random

class MinimalDP:
    def __init__(self, a, allowed=None):
        self.a = tuple(a)
        self.n = len(a)
        self.allowed = allowed
        self.pivots = {}
        for l in range(1, self.n+1):
            for h in range(l,self.n+1):
                m=h-l+1
                cars=[i for i,x in enumerate(a) if l<=x<=h][:m]
                if len(cars)<m:
                    self.pivots[l,h]=()
                    continue
                j=cars[-1]; hist=[0]*(m+1)
                for i in cars[:-1]: hist[a[i]-l]+=1
                before=0; roots=[]
                for p in range(l,h+1):
                    if hist[p-l]==0 and before==p-l:
                        c=max(0,a[j]-p)
                        if allowed is None or c in allowed[j]: roots.append((p,j,c))
                    before+=hist[p-l]
                self.pivots[l,h]=tuple(roots)
        self.count=lru_cache(None)(self._count)

    def terms(self,l,h,t):
        """t=0 encodes no right boundary (h=n); otherwise l<=t<=h+1."""
        assert (h==self.n and t==0) or (h<self.n and l<=t<=h+1)
        for p,j,c in self.pivots[l,h]:
            a=self.a[j]; b=min(a,p)
            if t and c and t<=p: continue
            left=b if t==0 else min(b,t)
            right=0 if t==0 else p+1 if t<=p else max(t,a+1)
            yield p,j,c,left,right

    def _count(self,l,h,t):
        if l>h: return 1
        return sum(self.count(l,p-1,u)*self.count(p+1,h,v)
                   for p,j,c,u,v in self.terms(l,h,t))

    def total(self): return self.count(1,self.n,0)

    def trees(self,l=1,h=None,t=0):
        if h is None: h=self.n
        if l>h:
            yield (); return
        for p,j,c,u,v in self.terms(l,h,t):
            if not self.count(l,p-1,u) or not self.count(p+1,h,v): continue
            for left in self.trees(l,p-1,u):
                for right in self.trees(p+1,h,v):
                    yield ((j,c),)+left+right

    def vectors(self):
        for pairs in self.trees():
            ans=[0]*self.n
            for j,c in pairs: ans[j]=c
            yield tuple(ans)

    def unrank(self,k,l=1,h=None,t=0):
        if h is None: h=self.n
        if not 0<=k<self.count(l,h,t): raise IndexError(k)
        if l>h: return ()
        for p,j,c,u,v in self.terms(l,h,t):
            L,R=self.count(l,p-1,u),self.count(p+1,h,v)
            if k>=L*R: k-=L*R; continue
            return ((j,c),)+self.unrank(k//R,l,p-1,u)+self.unrank(k%R,p+1,h,v)
        raise AssertionError('count mismatch')

    def optimal(self, costs):
        @lru_cache(None)
        def opt(l,h,t):
            if l>h: return 0
            vals=[]
            for p,j,c,u,v in self.terms(l,h,t):
                if self.count(l,p-1,u) and self.count(p+1,h,v):
                    vals.append(costs[j][c]+opt(l,p-1,u)+opt(p+1,h,v))
            return min(vals) if vals else float('inf')
        return opt(1,self.n,0)

# Independent literal search: each canonical outcome has at most two next choices.
def success(a,r):
    H=set(range(1,len(a)+1))
    for x,b in zip(a,r):
        back=[p for p in H if x-b<=p<=x]
        fwd=[p for p in H if p>x]
        if back: p=max(back)
        elif fwd: p=min(fwd)
        else: return False
        H.remove(p)
    return True

def literal(a):
    n=len(a)
    def rec(i,H,r):
        if i==n:
            if all(not success(a,r[:j]+(v-1,)+r[j+1:]) for j,v in enumerate(r) if v):
                yield r
            return
        x=a[i]
        if x in H:
            yield from rec(i+1,H-{x},r+(0,));return
        lo=[p for p in H if p<x];hi=[p for p in H if p>x]
        if lo:
            p=max(lo);yield from rec(i+1,H-{p},r+(x-p,))
        if hi:
            p=min(hi);yield from rec(i+1,H-{p},r+(0,))
    return set(rec(0,set(range(1,n+1)),()))

def check(a,rng=None):
    want=literal(a); dp=MinimalDP(a);got=list(dp.vectors())
    assert len(got)==len(set(got))==dp.total(), (a,got,dp.total())
    assert set(got)==want,(a,got,want)
    for k,v in enumerate(got):
        u=tuple(c for j,c in sorted(dp.unrank(k)))
        assert u==v,(a,k,u,v)
    if rng is not None:
        n=len(a)
        allowed=[{v for v in range(i+1) if rng.random()<.7} for i in range(n)]
        restricted={r for r in want if all(v in allowed[j] for j,v in enumerate(r))}
        d=MinimalDP(a,allowed)
        assert set(d.vectors())==restricted and d.total()==len(restricted)
        costs=[[rng.randrange(-9,10) for _ in range(i+1)] for i in range(n)]
        assert dp.optimal(costs)==min(sum(costs[j][v] for j,v in enumerate(r)) for r in want)
        assert d.optimal(costs)==min((sum(costs[j][v] for j,v in enumerate(r)) for r in restricted),default=float('inf'))
    return len(got)

if __name__=='__main__':
    import argparse,time
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=6);p.add_argument('--random',type=int,default=1500)
    args=p.parse_args(); rng=random.Random(8220261207);start=time.monotonic(); total=words=0
    for n in range(1,args.max_n+1):
        nwords=nv=0
        for a in product(range(1,n+1),repeat=n):
            nv+=check(a,rng if n<=4 else None);nwords+=1
        words+=nwords;total+=nv
        print(f'n={n}: {nwords} words, {nv} exact minimal vectors; cumulative {time.monotonic()-start:.2f}s',flush=True)
    randv=0
    for _ in range(args.random):
        n=rng.randrange(7,15);a=tuple(rng.randrange(1,n+1) for _ in range(n));randv+=check(a,rng)
    print(f'PASS {words} exhaustive words/{total} vectors; {args.random} seeded words/{randv} vectors; all exact unranking; restrictions and arbitrary signed costs tested n<=4 and random',flush=True)
