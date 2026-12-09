"""Linear ordinary lex queries with fixed finite 231 basis: cumulative profiles.
Also FIFO/deque ballot queries for singleton 321/132 and their complements.
Requires displacement_rank_agent16.py in same directory.
"""
from collections import deque
from itertools import permutations
from math import comb
from displacement_rank_agent16 import Grammar, subpatterns

class SizeTable:
    def __init__(self,n,basis):
        self.n=n; self.g=g=Grammar(basis); self.A=[tuple([1]+[0]*(g.q-1))];self.P=[[]]
        for m in range(1,n+1):
            v=[0]*g.q; row=[]
            for k in range(m):
                L=self.A[k];R=self.A[m-1-k]
                for a,b,s in g.transitions:v[s]+=L[a]*R[b]
                row.append(tuple(v))
            self.A.append(row[-1]);self.P.append(row)
    def cumulative(self,m,k,w):
        return 0 if k<0 else sum(x*y for x,y in zip(self.P[m][k],w))
    def children(self,m,k,w):
        L=self.A[k];R=self.A[m-1-k];wl=[0]*self.g.q
        for a,b,s in self.g.transitions:wl[a]+=R[b]*w[s]
        return wl
    def right(self,a,w):
        return [w[s] if (s:=self.g.delta[a,b])>=0 else 0 for b in range(self.g.q)]
    def rank(self,p):
        self.probes=0
        return self._rank(p,0,self.n,0,[1]*self.g.q)[0]
    def _rank(self,p,i,m,j,w):
        if m==0:return 0,0
        k=p[i]-j-1;offset=self.cumulative(m,k-1,w);self.probes+=1
        wl=self.children(m,k,w);off,a=self._rank(p,i+1,k,j,wl)
        off2,b=self._rank(p,i+k+1,m-k-1,j+k+1,self.right(a,w))
        return offset+off+off2,self.g.delta[a,b]
    def unrank(self,t):
        w=[1]*self.g.q;assert 0<=t<sum(self.A[self.n]);out=[0]*self.n;self.probes=0
        self._unrank(out,0,self.n,0,w,t);return tuple(out)
    def _unrank(self,out,i,m,j,w,t):
        if m==0:return 0,t
        def C(k):self.probes+=1;return self.cumulative(m,k,w)
        step=1
        while True:
            h=min(m-1,step-1)
            if t<C(h):lo=0;hi=h;break
            l=max(0,m-step)
            if t>=C(l-1):lo=l;hi=m-1;break
            step*=2
        while lo<hi:
            mid=(lo+hi)//2
            if t<C(mid):hi=mid
            else:lo=mid+1
        k=lo; t-=C(k-1);out[i]=j+k+1
        a,t=self._unrank(out,i+1,k,j,self.children(m,k,w),t)
        b,t=self._unrank(out,i+k+1,m-k-1,j+k+1,self.right(a,w),t)
        return self.g.delta[a,b],t

def ballot_query(n,pattern,p=None,rank=None):
    """Returns ordinary lex rank of p, or permutation at rank.
    Count arithmetic O(n), deque operations O(n); no Fenwick tree.
    """
    assert (p is None)!=(rank is None)
    if pattern in (123,312):
        other=321 if pattern==123 else 132
        T=comb(2*n,n)//(n+1)
        if p is not None:return T-1-ballot_query(n,other,p=tuple(n+1-x for x in p))
        return tuple(n+1-x for x in ballot_query(n,other,rank=T-1-rank))
    assert pattern in (321,132)
    desc=pattern==132; M=n+1 if desc else 0; z=n; pending=deque()
    total=comb(2*n,n)//(n+1); T=total; off=0; out=[]
    if rank is not None:
        assert 0<=rank<T
        if desc:rank=T-1-rank
    for i in range(n):
        m=n-i
        if z<m:
            j=z; w=T*(m-z)*(m+1)//((m+z)*(m-z+1))
        else:
            j=m-1;w=T*(m+1)//(2*(2*m-1))
        while True:
            delta=z-j
            val=pending[0] if delta==0 else M+(-delta if desc else delta)
            if (p is not None and val==p[i]) or (p is None and rank<w):break
            if p is not None:off+=w
            else:rank-=w
            assert j>0
            q=m-1
            w=w*j*(q-j+2)//((q+j)*(q-j+1));j-=1
        if delta==0:pending.popleft()
        elif desc:
            pending.extendleft(range(M-1,M-delta,-1));M-=delta
        else:
            pending.extend(range(M+1,M+delta));M+=delta
        out.append(val);z=j;T=w
    return ((total-1-off) if desc else off) if p is not None else tuple(out)

def check():
    S3=list(permutations((1,2,3)));others=[p for p in S3 if p!=(2,3,1)]
    bases=[((2,3,1),)+tuple(p for i,p in enumerate(others) if mask>>i&1) for mask in range(32)]
    bases+=[((2,3,1),(2,1,4,3)),((2,3,1),(1,2,3,4))]
    tests=ballot_tests=max_probes=0
    for n in range(8):
        ps=[(p,subpatterns(p)) for p in permutations(range(1,n+1))]
        if n<=6:
            for bs in bases:
                tab=SizeTable(n,bs);good=[p for p,s in ps if not s&set(bs)]
                assert sum(tab.A[n])==len(good)
                for i,p in enumerate(good):
                    assert tab.rank(p)==i and tab.unrank(i)==p
                    max_probes=max(max_probes,tab.probes);tests+=1
        for pat in (321,132,123,312):
            b=tuple(map(int,str(pat))); good=[p for p,s in ps if b not in s]
            for i,p in enumerate(good):
                assert ballot_query(n,pat,p=p)==i and ballot_query(n,pat,rank=i)==p,(n,pat,p,i)
                ballot_tests+=1
    print('cumulative-profile rank/unrank pairs:',tests,'ballot deque pairs:',ballot_tests,'max cumulative probes (small tests):',max_probes)
if __name__=='__main__':check()
