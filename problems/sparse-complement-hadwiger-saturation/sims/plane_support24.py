#!/usr/bin/env python3
"""Exact diagnostics for punctured projective-plane Hadwiger numbers.
Standard library; prime and selected binary prime-power fields. No solver.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter


def bits(x):
    while x:
        l = x & -x
        yield l.bit_length()-1
        x ^= l


def mask(xs):
    return sum(1 << x for x in xs)


class Plane:
    def __init__(self, q):
        self.q = q
        poly = {4:7, 8:11, 16:19, 32:37}.get(q)
        if poly:
            def mul(a,b):
                c=0
                while b:
                    if b&1: c ^= a
                    b >>= 1; a <<= 1
                    if a&q: a ^= poly
                return c
            add=lambda a,b:a^b
        else:
            assert q>=2 and all(q%d for d in range(2,int(q**.5)+1))
            mul=lambda a,b:a*b%q
            add=lambda a,b:(a+b)%q
        mt=[[mul(a,b) for b in range(q)] for a in range(q)]
        self.vecs=[(1,a,b) for a in range(q) for b in range(q)]+[(0,1,a) for a in range(q)]+[(0,0,1)]
        self.m=m=len(self.vecs)
        self.all=(1<<m)-1
        self.lines=[]
        for a,b,c in self.vecs:
            self.lines.append(mask(i for i,(x,y,z) in enumerate(self.vecs)
                if add(add(mt[a][x],mt[b][y]),mt[c][z])==0))
        self.pencils=[mask(i for i,L in enumerate(self.lines) if L>>x&1) for x in range(m)]
        self.join=[[-1]*m for _ in range(m)]
        for i,L in enumerate(self.lines):
            assert L.bit_count()==q+1
            for a,b in combinations(bits(L),2):
                assert self.join[a][b]==-1
                self.join[a][b]=self.join[b][a]=i
        assert all(self.join[a][b]>=0 for a,b in combinations(range(m),2))
        assert all(x.bit_count()==q+1 for x in self.pencils)

    def baseline(self,p): return max(0,(p-self.q)//2)

    def capacity(self,t):
        q=self.q
        if not t:return 0
        return t*(q//2) if q%2==0 else t*((q-1)//2)+1

    def upper(self,p):
        q=self.q
        a=q*p//(2*(q+1)) if q%2==0 else ((q-1)*p+2)//(2*q)
        return max(self.baseline(p),0,min((p-1)//2,a))

    def collinear(self,P):
        return any(P&L==P for L in self.lines)

    def triples(self,P):
        return min(P.bit_count()//3, P.bit_count()-max((P&L).bit_count() for L in self.lines))

    @lru_cache(None)
    def support_matcher(self,T):
        m=self.m
        adj=[0]*m
        for l in T:
            L=self.lines[l]
            for x in bits(L):adj[x]|=L^(1<<x)
        @lru_cache(None)
        def nu(P):
            if not P:return 0
            x=(P&-P).bit_length()-1; R=P^(1<<x)
            ans=nu(R)
            for y in bits(R&adj[x]):
                ans=max(ans,1+nu(R^(1<<y)))
                if ans==P.bit_count()//2:break
            return ans
        return nu

    def criterion(self,P):
        p=P.bit_count(); B=self.baseline(p)
        for j in range(p//2,B,-1):
            t=p-2*j
            if t==0 or (t==1 and self.collinear(P)):continue
            if any(self.support_matcher(T)(P)>=j for T in combinations(range(self.m),t)):
                return j
        return B

    @lru_cache(None)
    def packer(self,T):
        """Independent packing decision: literal pairs and noncollinear triples.
        No use of the support criterion, global bound, or Hall repairs.
        """
        m=self.m; k=len(T); adj=[0]*(m+k)
        for l in T:
            L=self.lines[l]
            for x in bits(L):adj[x]|=L^(1<<x)
        for i,l in enumerate(T):
            adj[m+i]=(self.all^self.lines[l])|(((1<<k)-1-(1<<i))<<m)
            for x in bits(self.all^self.lines[l]):adj[x]|=1<<(m+i)
        @lru_cache(None)
        def can(S,n):
            if n<=0:return True
            size=S.bit_count()
            if size<2*n:return False
            # Use a line first when available, otherwise a point.
            v=S.bit_length()-1; R=S^(1<<v)
            for w in bits(R&adj[v]):
                if can(R^(1<<w),n-1):return True
            if size>2*n:
                if v<m:
                    for a,b in combinations(bits(R&self.all),2):
                        if not (self.lines[self.join[v][a]]>>b&1) and can(R^(1<<a)^(1<<b),n-1):return True
                if can(R,n):return True
            return False
        def f(P,n):return can(P|(((1<<k)-1)<<m),n)
        return f

    def packing_value(self,P):
        p=P.bit_count(); B=self.baseline(p)
        for j in range(p//2,B,-1):
            for t in range(p-2*j+1):
                if any(self.packer(T)(P,j+t) for T in combinations(range(self.m),t)):
                    return j
        return B

    def literal_graph(self,P):
        m=self.m
        avail=P|(self.all<<m)
        adj=[0]*(2*m)
        for x in bits(P):adj[x]=(P^(1<<x))|((self.all^self.pencils[x])<<m)
        for l in range(m):adj[m+l]=(P&~self.lines[l])|((self.all^(1<<l))<<m)
        return avail,adj

    def verify(self,P,model):
        avail,adj=self.literal_graph(P); used=0; neigh=[]
        for B in model:
            B=mask(B)
            assert B and not B&used and B&avail==B
            used|=B
            reach=B&-B
            while True:
                N=0
                for v in bits(reach):N|=adj[v]
                new=reach|(N&B)
                if new==reach:break
                reach=new
            assert reach==B
            N=0
            for v in bits(B):N|=adj[v]
            assert all(B&old for old in neigh)
            neigh.append(N)

    def literal_decide(self,P,b):
        """Exhaustive branch-set model search, no pure-singleton assumption."""
        V,A=self.literal_graph(P); n=V.bit_count()
        if b>n:return False
        low=max(0,2*b-n)
        def clique_masks(R,S=0):
            if S.bit_count()>=low:yield S
            if S.bit_count()==b:return
            while R:
                v=R&-R;R^=v;i=v.bit_length()-1
                if S.bit_count()+1+R.bit_count()>=low:
                    yield from clique_masks(R&A[i],S|v)
        for S in clique_masks(V):
            k=b-S.bit_count();R=V^S
            if k<=0:return True
            if R.bit_count()<2*k:continue
            candidates=[]
            for size in range(2,R.bit_count()-2*(k-1)+1):
                for tup in combinations(bits(R),size):
                    B=mask(tup);N=0
                    for x in tup:N|=A[x]
                    if S&N!=S:continue
                    reach=B&-B
                    while True:
                        U=reach
                        for x in bits(reach):U|=A[x]&B
                        if U==reach:break
                        reach=U
                    if reach==B:candidates.append((B,N))
            def search(C,left,unused):
                if left==0:return True
                if unused.bit_count()<2*left or len(C)<left:return False
                for i,(B,N) in enumerate(C):
                    if unused.bit_count()-B.bit_count()<2*(left-1):continue
                    if search([(D,M) for D,M in C[i+1:] if not B&D and B&M],left-1,unused^B):return True
                return False
            if search(candidates,k,R):return True
        return False

    def baseline_model(self,P):
        p=P.bit_count();q=self.q;m=self.m;j=self.baseline(p)
        if j==0:return [[m+l] for l in range(m)]
        if (p-q)%2:
            P^=P&-P;p-=1
        x=(P&-P).bit_length()-1
        T=list(bits(self.pencils[x]));L=[list(bits(P&self.lines[t]&~(1<<x))) for t in T]
        r=[len(a)%2 for a in L]; d=q+1
        assert sum(r)<=d<=sum(map(len,L))
        for i,a in enumerate(L):
            while sum(r)<d and r[i]+2<=len(a):r[i]+=2
        assert sum(r)==d
        chosen=[(v,i) for i,a in enumerate(L) for v in a[:r[i]]]
        # Elementary bipartite augmenting paths.
        owner={}
        def augment(k,seen):
            v,i=chosen[k]
            for a in range(d):
                if a==i or a in seen:continue
                seen.add(a)
                if a not in owner or augment(owner[a],seen):owner[a]=k;return True
            return False
        assert all(augment(k,set()) for k in range(d))
        out=[[x]]+[[m+l] for l in range(m) if l not in T]
        out += [[chosen[k][0],m+T[i]] for i,k in owner.items()]
        for i,a in enumerate(L):out += [a[z:z+2] for z in range(r[i],len(a),2)]
        assert len(out)==m+j
        return out

    def extremizer(self,p):
        q=self.q;m=self.m;j=self.upper(p);B=self.baseline(p)
        if j==B:
            P=(1<<p)-1
            return P,self.baseline_model(P)
        Tsize=p-2*j;t=next(t for t in range(1,Tsize+1) if self.capacity(t)>=j)
        assert t<=Tsize<=q-1
        c=0;T=list(bits(self.pencils[c]))[:t];pairs=[];union=0
        for i,l in enumerate(T):
            L=self.lines[l];union|=L
            A=list(bits(L if i==0 and q%2 else L&~(1<<c)))
            pairs += [A[z:z+2] for z in range(0,len(A)-1,2)]
        assert len(pairs)==self.capacity(t)
        pairs=pairs[:j];used=mask(v for a in pairs for v in a)
        X=list(bits(self.all^union))[:t]
        assert len(X)==t
        used|=mask(X)
        P=used
        P|=mask(list(bits(self.all^P))[:p-P.bit_count()])
        out=[[m+l] for l in range(m) if l not in T]+pairs+[[x,m+l] for x,l in zip(X,T)]
        assert P.bit_count()==p and len(out)==m+j
        return P,out


def main():
    for q in (2,3):
        D=Plane(q); maxby=Counter();hist=Counter()
        for P in range(1<<D.m):
            p=P.bit_count();j=D.criterion(P);k=D.packing_value(P)
            assert j==k,(q,P,j,k)
            assert j<=D.upper(p)
            assert j>=D.triples(P)
            if p>=4:assert j>=p//3
            if D.collinear(P):assert j==max(0,p//2-1)
            if max((P&L).bit_count() for L in D.lines)<=3 and not (p==3 and D.collinear(P)):
                assert j==max(D.baseline(p),p//3)
            if q==2:
                assert D.literal_decide(P,D.m+j)
                assert not D.literal_decide(P,D.m+j+1)
            maxby[p]=max(maxby[p],j);hist[j-D.baseline(p)]+=1
        assert all(maxby[p]==D.upper(p) for p in range(D.m+1))
        print('exhaustive',q,1<<D.m,'gap_hist',dict(sorted(hist.items())),flush=True)
        D.support_matcher.cache_clear();D.packer.cache_clear()
    count=0
    for q in (2,3,4,5,7,8,11,13,16,17):
        D=Plane(q); first=None
        for p in range(D.m+1):
            P,model=D.extremizer(p);D.verify(P,model);count+=1
            if D.upper(p)>D.baseline(p):first=D.m-p
        assert first==(q+2 if q%2==0 else 2*q-1)
        print('extremizers',q,D.m+1,'first_failure_k',first,flush=True)
    print('PASS',count,'literal extremizing models',flush=True)

if __name__=='__main__':main()
