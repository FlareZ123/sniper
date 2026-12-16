#!/usr/bin/env python3
"""Exact switch-cover envelope and independent combinatorial checks."""
from collections import defaultdict
from itertools import combinations
from math import comb
from subprocess import check_output
import random,sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def fields(q,w):return [(s,d,c) for s in range(1,q) for d in range(1,min(w,s,q-s)+1) for c in range(d,s*(q-s)+1)]

def parse(q,w,txt):
    F=fields(q,w);tab={}
    for line in txt.splitlines():
        a=list(map(int,line.split()));assert len(a)==2*(q+1)+1+len(F)
        g=tuple(a[:q+1]);assert g not in tab and g[0]==1 and all(0<=g[s]<=C(q,s) for s in range(q+1))
        samples=a[q+1];assert samples>0
        D=dict(zip(F,a[q+2:q+2+len(F)]));T=a[-q-1:]
        assert all(0<=b<=g[s] for (s,d,c),b in D.items())
        assert T[0]==T[q]==0 and all(0<=T[s]<=g[s]*(s*(q-s)+min(s,q-s)) for s in range(q+1))
        tab[g]=(D,T,samples)
    assert tab
    return tab

def states(r,q,u,v):
    return range(max(0,u+v-r),min(u,v)+1)

def matched_left_range(r,q,u,v,p):
    return range(max(p,u-(r-q)),min(u,q,q-v+p)+1)

def capacity(r,q,u,v,p,a,s,c,canonical=True):
    """Max number of rank-s switches satisfying necessary recovery tests.
    a=number of marks used; c=lower bound on leftover missing cross edges.
    """
    # K_S misses at least a vertices in the common mark neighborhood by
    # maximum-clique cap. At max-cross decomposition it also misses at least
    # ceil((c+a)/a), as each of a marks misses at most the union size.
    h=max(a,(c+2*a-1)//a) if canonical else a
    threshold=max(q-a-v,u-r+h)
    def one(b):
        A=b-p;B=v-p;E=q-A-B
        assert min(A,B,E)>=0
        return sum(C(A,i)*C(B,j)*C(E,s-i-j) for i in range(A+1) for j in range(B+1) if i-j>=threshold)
    return max((one(b)for b in matched_left_range(r,q,u,v,p)),default=0)

def weightcap(r,q,u,v,p,w,s):
    """Max sum of K_S missing degrees of one mark over eligible rank-s S."""
    def one(b):
        A=b-p;B=v-p;E=q-A-B
        return sum(C(A,i)*C(B,j)*C(E,s-i-j)*(r-u+i-j)
                   for i in range(A+1)for j in range(B+1)
                   if v+i-j>=q-w and r-u+i-j>=1)
    return max((one(b)for b in matched_left_range(r,q,u,v,p)),default=0)

def matching(left,right,adj):
    # Independent exhaustive matching rather than the generator's augmenting path.
    if not left:return 0
    b=left&-left;i=b.bit_length()-1;L=left^b
    return max([matching(L,right,adj)]+[1+matching(L,right^(1<<j),adj)for j in range(len(adj))if (right&adj[i])>>j&1])

def crosscheck(exe,maxq=4):
    total=0
    for q in range(1,maxq+1):
        r=q+1;tabs={w:parse(q,w,check_output([exe,str(q),str(w)],text=True))for w in range(q//2+1)}
        seen={w:set()for w in tabs};pairs=[(i,j)for i in range(q)for j in range(r)if i!=j]
        for code in range(1<<len(pairs)):
            miss=[1<<i for i in range(q)]
            for k,(i,j)in enumerate(pairs):
                if code>>k&1:miss[i]|=1<<j
            hist=defaultdict(list);g=[0]*(q+1);maxd=0
            for S in range(1<<q):
                if any(miss[i]&~S for i in range(q)if S>>i&1):continue
                s=S.bit_count();g[s]+=1;L=((1<<q)-1)^S
                d=matching(L,S,miss);c=sum((miss[i]&S).bit_count()for i in range(q)if L>>i&1)
                maxd=max(maxd,d);hist[s].append((d,c))
            g=tuple(g)
            for w,tab in tabs.items():
                if maxd>w:continue
                assert g in tab;(D,T,_)=tab[g];seen[w].add(g)
                assert all(sum(a>=d and b>=c for a,b in hist[s])>=v for (s,d,c),v in D.items())
                assert all(sum(a+b for a,b in hist[s])>=T[s]for s in range(q+1))
            total+=1
        assert all(seen[w]==set(tabs[w])for w in tabs)
        print('EXACT SWITCH CROSS',q,1<<len(pairs),'signatures',[len(seen[w])for w in sorted(seen)],flush=True)
    return total

def capcheck(maxq=4):
    # Compare exact formula to direct enumeration, and confirm the maxima
    # are attained somewhere among all endpoint membership patterns.
    count=0
    for q in range(1,maxq+1):
        r=q+1;full=(1<<q)-1
        observed={};obsweight={}
        for K in range(1<<r):
            for Q in range(1<<q):
                u=K.bit_count();v=Q.bit_count();p=(K&Q).bit_count();assert p in states(r,q,u,v)
                ns=defaultdict(list)
                for S in range(1<<q):
                    # K_S includes W and switches from K to Q in S;
                    # leftover B_S switches the opposite way.
                    Kdeg=(K&~S).bit_count()+(Q&S).bit_count()
                    Bdeg=(K&S).bit_count()+(Q&(full^S)).bit_count()
                    assert Kdeg+Bdeg==u+v
                    ns[S.bit_count()].append((r-Kdeg,Bdeg))
                for s in range(q+1):
                    for a in range(1,3):
                        for c in range(1,max(1,s*(q-s))+1):
                            for canon in (False,True):
                                h=max(a,(c+2*a-1)//a)if canon else a
                                got=sum(m>=h and b>=q-a for m,b in ns[s])
                                k=(r,q,u,v,p,a,s,c,canon);observed[k]=max(observed.get(k,0),got)
                                count+=1
                        got=sum(m for m,b in ns[s]if m>=1 and b>=q-a)
                        k=(r,q,u,v,p,a,s);obsweight[k]=max(obsweight.get(k,0),got)
        assert all(capacity(*k)==v for k,v in observed.items())
        assert all(weightcap(*k)==v for k,v in obsweight.items())
        print('EXACT CAPACITY',q,len(observed),len(obsweight),flush=True)
    return count

def isclique(S,adj):return all((S^(1<<i))&~adj[i]==0 for i in range(len(adj))if S>>i&1)

def canonicalcheck(trials=5000):
    rng=random.Random(5103);count=0;switches=0;nonzero=0
    for _ in range(trials):
        n=8;adj=[0]*n
        for i,j in combinations(range(n),2):
            if rng.random()<.5:adj[i]|=1<<j;adj[j]|=1<<i
        cl=[s for s in range(1<<n)if isclique(s,adj)];r=max(s.bit_count()for s in cl);Ks=[s for s in cl if s.bit_count()==r]
        ext={K:max(Q.bit_count()for Q in cl if not Q&K) for K in Ks}
        if len(set(ext.values()))!=1:continue
        q=next(iter(ext.values()));
        if q<1 or q>r or r+q==n:continue
        def cross(K,Q):return sum((Q&adj[i]).bit_count()for i in range(n)if K>>i&1)
        E,K,Q=max((cross(K,Q),K,Q)for K in Ks for Q in cl if not Q&K and Q.bit_count()==q)
        D=((1<<n)-1)^(K|Q);w=max(A.bit_count()for A in cl if A&D==A)
        # Build one saturated missing matching by simple backtracking.
        qi=[i for i in range(n)if Q>>i&1];ki=[i for i in range(n)if K>>i&1]
        def sat(i,L):
            if i==q:return []
            for a in L:
                if not adj[qi[i]]>>a&1:
                    rest=sat(i+1,[b for b in L if b!=a])
                    if rest is not None:return [a]+rest
            return None
        pair=sat(0,ki);assert pair is not None
        W=K^sum(1<<i for i in pair);F=[0]*q
        for i in range(q):
            F[i]=sum(1<<j for j in range(q)if not adj[qi[i]]>>pair[j]&1)
        actual=defaultdict(list)
        for S in range(1<<q):
            K1=W|sum(1<<(qi[i]if S>>i&1 else pair[i])for i in range(q))
            if not isclique(K1,adj):continue
            B=K^Q^K1;s=S.bit_count();L=((1<<q)-1)^S
            c=sum((F[i]&S).bit_count()for i in range(q)if L>>i&1);d=matching(L,S,F)
            assert c==sum(1 for i,j in combinations([i for i in range(n)if B>>i&1],2)if not adj[i]>>j&1)
            assert d<=w
            recovers=[Q1 for Q1 in cl if Q1.bit_count()==q and not Q1&K1]
            assert recovers
            if c:
                nonzero+=1
                for Q1 in recovers:
                    A=Q1&D;T=B&~Q1;a=A.bit_count();assert a==T.bit_count() and a>=d
                    mk=sum(r-(K1&adj[i]).bit_count()for i in range(n)if A>>i&1)
                    assert mk>=c+a and cross(K1,Q1)<=E
                    assert all((B&adj[i]).bit_count()>=q-w for i in range(n)if A>>i&1)
            actual[s].append((d,c));switches+=1
        # All actual cut demand inequalities hold when using capacity envelopes.
        for s in range(1,q):
            for d0 in range(1,min(w,s,q-s)+1):
                for c0 in range(d0,s*(q-s)+1):
                    rhs=0
                    for A in cl:
                        a=A.bit_count()
                        if A&D!=A or a<d0:continue
                        N=(1<<n)-1
                        for i in range(n):
                            if A>>i&1:N&=adj[i]
                        u=(K&N).bit_count();v=(Q&N).bit_count();p=sum(bool(N>>i&1 and N>>j&1)for i,j in zip(pair,qi))
                        rhs+=capacity(r,q,u,v,p,a,s,c0)
                    assert sum(d>=d0 and c>=c0 for d,c in actual[s])<=rhs
            rhs=0
            for i in range(n):
                if not D>>i&1:continue
                N=adj[i];u=(K&N).bit_count();v=(Q&N).bit_count();p=sum(bool(N>>a&1 and N>>b&1)for a,b in zip(pair,qi))
                rhs+=weightcap(r,q,u,v,p,w,s)
            assert sum(d+c for d,c in actual[s])<=rhs
        count+=1
    print('EXACT CANONICAL RECOVERY',count,'switches',switches,'nonzero cuts',nonzero,flush=True)
    return count

if __name__=='__main__':
    exe=sys.argv[1];q=int(sys.argv[2])if len(sys.argv)>2 else 4
    print('TOTAL',crosscheck(exe,q),capcheck(q),canonicalcheck(),flush=True)
