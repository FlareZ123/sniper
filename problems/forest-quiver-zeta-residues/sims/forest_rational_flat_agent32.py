"""Exact rational-group tropical certificates for rank-one sink-core residues.

Uses a root-oriented geometric transfer, sparse sums with unit denominators,
and only merges groups forced to tie on the current flat. Every arithmetic
operation in the certificate is integral or rational, no numerical tests.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd
from functools import lru_cache
import sys, time
from forest_tropical_flat_agent32 import canonical, rays, normalize, skyline, cores, possible
from forest_codim_agent32 import initial_flats


def rational_terms(K,arcs,n,f):
    """G (not H), at z_v=X^(-f*(w_v+M*(n-1)*d_v)), X=p^(1/M).
    Return (numerator exponent form, signed integer coefficient, tuple
    of strictly positive denominator exponent forms). All terms are of
    the shape c*X^a/prod(1-X^b). Root minimizes outward directed edges.
    """
    adj=[[] for _ in range(K)]; d=[1]*K; edges=set(arcs)
    for u,v in arcs:adj[u].append(v);adj[v].append(u);d[u]-=1
    zero=(0,)*K
    @lru_cache(None)
    def outward(v,parent):
        return sum(int((v,u) in edges)+outward(u,v) for u in adj[v] if u!=parent)
    r=min(range(K),key=lambda v:(outward(v,-1),v))
    @lru_cache(None)
    def z(B):
        dd=sum(d[i] for i in range(K) if B>>i&1)
        return tuple(-f*(int(B>>i&1)+(n-1)*dd) for i in range(K)),dd
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def geom(term, exp, newbase):
        # Multiply by 1/(1-z_B), and by -z_B for the upper-end term
        # of a bounded geometric sum. Denominator becomes p-adic unit.
        B,a,c,den=term; b,dd=z(B)
        if exp:a=add(a,b);c=-c
        if dd>=0:
            b=tuple(-x for x in b);a=add(a,b);c=-c
        return newbase,a,c,den+(b,)
    def rec(v,parent):
        out=[(1<<v,zero,1,())]
        for u in adj[v]:
            if u==parent:continue
            child=rec(u,v); terms=[]
            if (u,v) in edges:
                terms=[geom(t,False,t[0]) for t in child]
            else:
                assert (v,u) in edges
                for t in child:terms.extend((geom(t,False,0),geom(t,True,t[0])))
            out=[(B|C,add(a,b),c*k,den+de) for B,a,c,den in out for C,b,k,de in terms]
        return out
    ts=rec(r,-1);assert len(ts)==1<<outward(r,-1)
    ans=[]
    for t in ts:
        _,a,c,den=geom(t,False,0)
        assert len(den)==K
        ans.append((a,c,tuple(sorted(den))))
    return tuple(ans),r


def mul1(P,b):
    Q=P.copy()
    for a,c in P.items():
        v=tuple(x+y for x,y in zip(a,b)); k=Q.get(v,0)-c
        if k:Q[v]=k
        else:Q.pop(v,None)
    return Q


def poly_add(P,Q):
    for a,c in Q.items():
        k=P.get(a,0)+c
        if k:P[a]=k
        else:P.pop(a,None)
    return P


def merge(groups,ids,p,B):
    """Common denominator only for the selected groups; no division by
    any potentially nonunit or zero factor."""
    D=Counter()
    for i in ids:D|=Counter(groups[i][0])
    den=tuple(sorted(D.elements())); P={}
    for i in ids:
        d,z=groups[i]; Q=z
        for b in sorted((D-Counter(d)).elements()):Q=mul1(Q,b)
        poly_add(P,Q)
    return den,normalize(P,p,B)


class RationalSolver:
    def __init__(self,K,arcs,p,f,n,limit=100000):
        self.K=K;self.p=p;self.terms,self.root=rational_terms(K,arcs,n,f)
        self.stats=Counter();self.seen=set();self.limit=limit
        self.maxsupport=0;self.maxgroups=0;self.maxsky=0

    def run(self,rows=()):
        K=self.K; p=self.p
        R,free,N,D=canonical(tuple(rows),K)
        if R in self.seen:return True
        self.seen.add(R);self.stats['flats']+=1
        if self.stats['flats']>self.limit:raise TimeoutError('node limit')
        rs=rays(R,K)
        if not rs:self.stats['infeasible']+=1;return True
        B=tuple(sum(row[j] for row in N) for j in range(len(free)))
        @lru_cache(None)
        def proj(a):return tuple(sum(a[i]*N[i][j] for i in range(K)) for j in range(len(free)))
        groups0=defaultdict(dict)
        for a,c,den in self.terms:
            d=tuple(sorted(proj(b) for b in den));v=proj(a)
            z=groups0[d];z[v]=z.get(v,0)+c
        groups=[]
        for d,z in groups0.items():
            z=normalize(z,p,B)
            if z:groups.append((d,z))
        self.maxgroups=max(self.maxgroups,len(groups))
        while groups:
            support=defaultdict(list)
            for i,(d,z) in enumerate(groups):
                for a in z:support[a].append(i)
            self.maxsupport=max(self.maxsupport,len(support))
            S=skyline(support,free,rs)
            self.maxsky=max(self.maxsky,len(S))
            tied=[(a,support[a]) for a in S if len(support[a])>1]
            if not tied:break
            # Only universal ties at potentially minimal forms need merging.
            # Select a small merge; a group count decreases each iteration.
            a,ids=min(tied,key=lambda q:(len(q[1]),sum(len(groups[i][1]) for i in q[1]),q[0]))
            d,z=merge(groups,ids,p,B)
            self.stats['merges']+=1
            self.stats['merged_groups']+=len(ids)
            groups=[g for i,g in enumerate(groups) if i not in ids]
            if z:groups.append((d,z))
        if not groups:
            print('ZERO ON FLAT',R,flush=True);return False
        self.stats['skyline_sum']+=len(S)
        if len(S)==1:self.stats['unique']+=1;return True
        for a,b in combinations(S,2):
            delta=tuple(x-y for x,y in zip(a,b));g=gcd(*delta);delta=tuple(x//g for x in delta)
            row=[0]*K
            for i,x in zip(free,delta):row[i]=x
            self.stats['pairs']+=1
            if not self.run(R+(tuple(row),)):return False
        return True


def run(K,lo=5,hi=None,first=0,last=10**9):
    count=Counter();maxsupport=maxgroups=maxsky=maxterms=0;start=time.monotonic()
    for i,(I,a,out,ind) in enumerate(cores(K)):
        if I<lo or (hi is not None and I>hi) or not first<=i<last:continue
        for p,f,n,g in possible(I):
            src=[j for j in range(K) if ind[j]==0]
            if len(src)==1 and (out[src[0]]-1)%p:continue
            C,rep=initial_flats(K,a,I,p,f,n,g)
            s=RationalSolver(K,a,p,f,n)
            for R in C:assert s.run(R),(K,i,a,R,p,f,n,g)
            count['orientations/fields']+=1;count['initial_flats']+=len(C)
            if not C:count['empty']+=1
            count.update(s.stats)
            maxsupport=max(maxsupport,s.maxsupport);maxgroups=max(maxgroups,s.maxgroups)
            maxsky=max(maxsky,s.maxsky);maxterms=max(maxterms,len(s.terms))
            print('PASS_CASE',K,i,I,p,f,n,g,'requirements',rep,'flats',len(C),'terms',len(s.terms),'stats',dict(s.stats),'maxsupport',s.maxsupport,'time',round(time.monotonic()-start,1),flush=True)
            canonical.cache_clear();rays.cache_clear()
    print('PASS_ALL',K,lo,hi,first,last,dict(count),'maxsupport',maxsupport,'maxgroups',maxgroups,'maxsky',maxsky,'maxterms',maxterms,'seconds',round(time.monotonic()-start,1),flush=True)


if __name__=='__main__':
    K=int(sys.argv[1]);lo=int(sys.argv[2]) if len(sys.argv)>2 else 5
    hi=int(sys.argv[3]) if len(sys.argv)>3 else K-3
    first=int(sys.argv[4]) if len(sys.argv)>4 else 0
    last=int(sys.argv[5]) if len(sys.argv)>5 else 10**9
    run(K,lo,hi,first,last)
