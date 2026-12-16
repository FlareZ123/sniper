"""Exact constant-sum counting for finite simple undirected graphs.

The subset formula is a theorem; the direct backtracking routines are independent
finite diagnostics, not premises. Standard library only. Run python3 this file.
"""
from itertools import combinations, product
from math import gcd
from collections import Counter
from functools import lru_cache
import random


def components(n, edges):
    adj = [[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v); adj[v].append(u)
    color = [0]*n
    out = []
    for u in range(n):
        if color[u]: continue
        color[u] = 1; q = [u]; bip = True
        for x in q:
            for y in adj[x]:
                if not color[y]:
                    color[y] = -color[x]; q.append(y)
                elif color[y] == color[x]: bip = False
        out.append((len(q), abs(sum(color[x] for x in q)) if bip else None))
    return out


def profile(n, edges):
    C = components(n, edges)
    b = sum(d is not None for _, d in C)
    u = len(C)-b
    D = 0
    for _, d in C:
        if d is not None: D = gcd(D,d)
    odd = any(c%2 and d is None for c,d in C)
    a = len(edges)-n+b
    assert a >= 0
    return a,b,u,D,odd


def subset_signature(n,edges):
    """Coefficients of the graph-dependent subset polynomials, compressed by profile."""
    m = len(edges); sig=Counter()
    for mask in range(1<<m):
        S=tuple(edges[i] for i in range(m) if mask>>i&1)
        a,b,u,D,odd=profile(n,S)
        sig[a,u,D,odd]+=(-1)**(m-len(S))
    return {p:c for p,c in sig.items() if c}


def count(sig, k, torsion2, order, outside_double):
    return sum(c*k**a*torsion2**u for (a,u,D,odd),c in sig.items()
               if D%order==0 and not (odd and outside_double))


def cyclic_count(sig,k,h):
    return count(sig,k,gcd(k,2),k//gcd(k,h), k%2==0 and h%2==1)


def group_data(invariants,h):
    k=t=order=1; outside=False
    for q,x in zip(invariants,h):
        k*=q; t*=gcd(q,2); order=order*(q//gcd(q,x))//gcd(order,q//gcd(q,x))
        outside |= q%2==0 and x%2==1
    return k,t,order,outside


def direct_count(n, edges, invariants, target, allowzero=False):
    """Independent exact enumeration by vertex elimination (not subset formula)."""
    group=list(product(*(range(k) for k in invariants))); zero=tuple(0 for _ in invariants)
    idx={a:i for i,a in enumerate(group)}; K=len(group)
    plus=[[idx[tuple((a+b)%k for a,b,k in zip(x,y,invariants))] for y in group] for x in group]
    minus=[[idx[tuple((a-b)%k for a,b,k in zip(x,y,invariants))] for y in group] for x in group]
    values=range(0 if allowzero else 1,K)
    initial=tuple(idx[target] for _ in range(n))
    incidence=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        incidence[u].append((i,v)); incidence[v].append((i,u))
    @lru_cache(None)
    def rec(mask, need):
        if not mask: return int(not any(need))
        active=[]
        for u in range(n):
            nbr=[(i,v) for i,v in incidence[u] if mask>>i&1]
            if not nbr:
                if need[u]: return 0
            else: active.append((len(nbr),u,nbr))
        d,u,nbr=min(active)
        rem=mask
        for i,v in nbr: rem ^= 1<<i
        ans=0
        for xs in product(values,repeat=d-1):
            s=0
            for a in xs:s=plus[s][a]
            last=minus[need[u]][s]
            if not allowzero and last==0: continue
            nn=list(need); nn[u]=0
            for (_,v),a in zip(nbr,(*xs,last)):
                nn[v]=minus[nn[v]][a]
            ans+=rec(rem,tuple(nn))
        return ans
    return rec((1<<len(edges))-1,initial)


def no_coloops_and_bridges(n,edges):
    _,b,u,_,_=profile(n,edges)
    coloop=[]; bridges=[]
    for i,e in enumerate(edges):
        _,bb,uu,_,_=profile(n,edges[:i]+edges[i+1:])
        if bb>b: coloop.append(e)
        if bb+uu>b+u: bridges.append(e)
    return coloop,bridges


def check_graph(n,edges,groups):
    sig=subset_signature(n,edges); tests=0
    for inv in groups:
        for h in product(*(range(q) for q in inv)):
            a=count(sig,*group_data(inv,h)); b=direct_count(n,edges,inv,h)
            assert a==b,(n,edges,inv,h,a,b)
            tests+=1
    return tests


def verify():
    rng=random.Random(441211)
    ncases=tests=boundtests=0
    # All labelled simple graphs on <= 5 vertices, Z3/Z4/Z5.
    for n in range(1,6):
        E=tuple(combinations(range(n),2))
        for mask in range(1<<len(E)):
            edges=tuple(e for i,e in enumerate(E) if mask>>i&1)
            tests+=check_graph(n,edges,[(3,),(4,),(5,)])
            ncases+=1
            co,br=no_coloops_and_bridges(n,edges)
            sig=subset_signature(n,edges)
            _,_,_,D,odd=profile(n,edges)
            if not co:
                # Test the theorem even on graphs not full at small moduli.
                for k in [max(3,len(edges)+len(br)+1),max(3,len(edges)+len(br)+2),19,20]:
                    for h in range(k):
                        expect=(h*D)%k==0 and not (odd and k%2==0 and h%2)
                        assert (cyclic_count(sig,k,h)>0)==expect,(n,edges,k,h)
                        boundtests+=1
    # Noncyclic groups and larger sparse graphs: exact labelled counts.
    for _ in range(120):
        n=rng.randrange(3,9); E=list(combinations(range(n),2)); rng.shuffle(E)
        edges=tuple(sorted(E[:rng.randrange(0,min(12,len(E))+1)]))
        tests+=check_graph(n,edges,[(2,2),(2,3),(2,4),(3,3),(6,)])
        ncases+=1
    print(f'PASS: {ncases} graphs; {tests} independently enumerated group-target counts; {boundtests} large-modulus compatibility checks')

if __name__=='__main__': verify()
