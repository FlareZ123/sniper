"""Exact prefix/rank/unrank for Av(321, delta_a skew delta_b), finite families.
Run as script for exhaustive independent permutation comparisons.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import permutations, combinations

class Ranker:
    def __init__(self,n,forbidden):
        self.n=n
        self.forbidden=tuple(forbidden)
        assert self.forbidden and all(a>=2 and b>=2 for a,b in self.forbidden)
        self.A=max(a for a,b in self.forbidden)
        self.zero=(0,)*(self.A-1)
        self.F=lru_cache(None)(self._F)
        self.D=lru_cache(None)(self._D)
        if self.A==2:
            self.B=min(b for a,b in self.forbidden)
            # At c >= B, lowers are forced until c=B-1.
            self.table=[[1]*(n+1) for _ in range(self.B)]
            accum=1
            for r in range(1,n+1):
                for c in range(self.B):
                    upper=(self.table[c+1][r-1] if c+1<self.B else accum)
                    self.table[c][r]=upper+(self.table[c-1][r] if c else 0)
                accum+=self.table[-1][r]
    def allowed(self,c):
        return all(sum(c[:self.A-a+1])<b for a,b in self.forbidden)
    def lower(self,c):
        j=next(i for i,x in enumerate(c) if x)
        return c[:j]+(c[j]-1,)+c[j+1:]
    def upper(self,c,k):
        if self.A==2: return (c[0]+k-1,)
        return (c[0]+c[1],)+c[2:]+(k-1,)
    def _D(self,p,t):
        return sum(self.F(p+(j,),t-j) for j in range(t+1))
    def _F(self,c,r):
        if self.A==2: return self.table[min(c[0],self.B-1)][r]
        if r==0: return 1
        v=self.F(self.lower(c),r) if any(c) else 0
        if self.allowed(c): v+=self.D((c[0]+c[1],)+c[2:],r-1)
        return v
    def count(self,prefix=()):
        result=self._walk(prefix=prefix)
        return 0 if result is None else self.F(result[0],result[1])
    def rank(self,p):
        result=self._walk(prefix=p)
        if result is None or len(p)!=self.n: raise ValueError('invalid member')
        return result[2]
    def unrank(self,index):
        if not 0<=index<self.count(): raise ValueError('rank out of range')
        return self._walk(index=index)
    def _walk(self,prefix=None,index=None):
        c=self.zero; r=self.n; M=0; pending=deque(); rank=0; out=[]
        for step in range(self.n if prefix is None else len(prefix)):
            if step>=self.n: return None
            target=None if prefix is None else prefix[step]
            if target is not None and not 1<=target<=self.n: return None
            if pending:
                nextc=self.lower(c); w=self.F(nextc,r)
                if (target is not None and target==pending[0]) or (target is None and index<w):
                    out.append(pending.popleft()); c=nextc; continue
                if target is not None:
                    if target<=M: return None
                    rank+=w
                else: index-=w
            if not self.allowed(c): return None
            for k in range(1,r+1):
                nextc=self.upper(c,k); w=self.F(nextc,r-k)
                if (target is not None and target==M+k) or (target is None and index<w):
                    pending.extend(range(M+1,M+k)); M+=k; r-=k; c=nextc; out.append(M); break
                if target is None: index-=w
                else: rank+=w
            else: return None
        return tuple(out) if prefix is None else (c,r,rank)

def avoids(p,bs):
    n=len(p)
    for i,j,k in combinations(range(n),3):
        if p[i]>p[j]>p[k]: return False
    for a,b in bs:
        for ids in combinations(range(n),a+b):
            v=[p[i] for i in ids]; u=v[:a]; l=v[a:]
            if all(x<y for x,y in zip(u,u[1:])) and all(x<y for x,y in zip(l,l[1:])) and u[0]>l[-1]: return False
    return True

def check():
    cases=[((2,2),),((2,3),),((2,4),),((3,2),),((3,3),),((4,2),),((2,3),(3,2)),((2,4),(4,2))]
    checked_prefix=checked_rank=0
    for n in range(8):
        ps=list(permutations(range(1,n+1)))
        allpref={p[:k] for p in ps for k in range(n+1)}
        for bs in cases:
            rr=Ranker(n,bs); good=[p for p in ps if avoids(p,bs)]
            freq=Counter(p[:k] for p in good for k in range(n+1))
            assert rr.count()==len(good),(n,bs,rr.count(),len(good))
            for p in allpref:
                assert rr.count(p)==freq[p],(n,bs,p,rr.count(p),freq[p]); checked_prefix+=1
            for i,p in enumerate(good):
                assert rr.rank(p)==i and rr.unrank(i)==p,(n,bs,i,p); checked_rank+=1
    f0,f1=0,1
    for n in range(1,151):
        if n>1: f0,f1=f0+f1,f0+2*f1
        assert Ranker(n,((2,2),)).count()==f1
    print('prefix comparisons:',checked_prefix,'rank/unrank pairs:',checked_rank,'Fibonacci sizes: 150')
if __name__=='__main__': check()
