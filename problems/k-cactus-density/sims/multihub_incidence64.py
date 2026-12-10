#!/usr/bin/env python3
"""Exact incidence-type path-polynomial evaluator for a complete core and fixed q hubs.

Partitions of virtual-pair endpoints encode ALL equalities. Injective block
assignments use only intersection counts; no enumeration over actual labels.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb
from random import Random
from multihub_supercritical64 import qvalues
from multihub_lower_endpoint64 import projected_paths, hub, exact_cap
from two_hub_full_endpoint64 import forced, words


@lru_cache(None)
def partitions(n):
    if n==0:return ((),)
    return tuple(p+(a,) for p in partitions(n-1) for a in range(max(p,default=-1)+2))


def forest_signature(p):
    """Positions 0,1 are fixed path endpoints, others form ordered pairs."""
    y,z=p[:2]
    if y==z:return None
    E=[]
    for i in range(2,len(p),2):
        u,v=p[i:i+2]
        if u==v:return None
        E.append(tuple(sorted((u,v))))
    if len(set(E))<len(E):return None
    A={y:[],z:[]}
    for u,v in E:A.setdefault(u,[]).append(v);A.setdefault(v,[]).append(u)
    if max(map(len,A.values()))>2 or len(A[y])>1 or len(A[z])>1:return None
    seen=set();c=0
    for a in A:
        if a in seen:continue
        todo=[a];C=set()
        while todo:
            u=todo.pop()
            if u not in C:C.add(u);todo.extend(A[u])
        seen|=C
        d=sum(len(A[u]) for u in C)
        if d!=2*(len(C)-1):return None
        if y in C and z in C:return (-1,0) if d==2*len(E) else None
        if y not in C and z not in C:c+=1
    return len(E),c


@lru_cache(None)
def patterns(q,i,I):
    """i=-1 means ordinary anchor with two fixed endpoint labels."""
    out=Counter();k=len(I)
    for p in partitions(2+2*k):
        sig=forest_signature(p)
        if sig is None:continue
        R=[0]*(max(p)+1)
        if i>=0:R[p[1]]|=1<<i
        for l,j in enumerate(I):
            R[p[2+2*l]]|=1<<j;R[p[3+2*l]]|=1<<j
        yreq=R[0]
        if i>=0:key=(yreq,0,tuple(sorted(R[1:])),sig)
        else:key=(yreq,R[1],tuple(sorted(R[2:])),sig)
        out[key]+=1
    return tuple(out.items())


@lru_cache(maxsize=8)
def forest_table(q,m):
    Q=qvalues(m,2*q+2);F={(-1,0):1}
    for k in range(q+1):
        for c in range(k+1):
            if k+1+c<=m-1:
                F[k,c]=2**c*sum((-1)**l*comb(c,l)*Q[k+1+l] for l in range(c+1))
    return F


class Incidence:
    def __init__(self,q,m,types):
        self.q=q;self.m=m;self.n=Counter(types)
        assert min(self.n.values(),default=0)>=0
        self.n[0]+=m-sum(self.n.values());assert self.n[0]>=0
        self.forest=forest_table(q,m)
        self.available=[sum(n for a,n in self.n.items() if a&r==r) for r in range(1<<q)]

    def anchor(self,i,A,B=None):
        q=self.q
        assert self.n[A]>0
        if i>=0:assert A>>i&1 and B is None
        else:assert B is not None and self.n[B]>int(A==B)
        L=[n-int(A&r==r)-int(B is not None and B&r==r) for r,n in enumerate(self.available)]
        @lru_cache(None)
        def inject(req):
            if not req:return 1
            r,*tail=req;tail=tuple(tail)
            if L[r]==0:return 0
            # Remaining blocks already distinct: bad equalities to the first
            # block are disjoint, so only single subtraction is needed.
            return L[r]*inject(tail)-sum(inject(tuple(sorted(tail[:j]+(r|s,)+tail[j+1:]))) for j,s in enumerate(tail))
        ans=0;H=[j for j in range(q) if j!=i]
        for k in range(len(H)+1):
            count=0
            for I in combinations(H,k):
                for (ar,br,R,sig),mult in patterns(q,i,I):
                    if A&ar!=ar or (B is not None and B&br!=br):continue
                    ways=inject(R)
                    if ways:
                        # Shapes requiring more vertices than m have ways=0.
                        count+=mult*ways*self.forest[sig]
            assert count%(1<<k)==0
            ans+=count>>k
        return ans-int(i<0)

    def cap(self,ordinary=True):
        A=[a for a,n in self.n.items() if n]
        vals=[self.anchor(i,a) for i in range(self.q) for a in A if a>>i&1]
        if ordinary:
            vals += [self.anchor(-1,a,b) for a in A for b in A if a<=b and self.n[b]>int(a==b)]
        return max(vals,default=0)


def types_of(S):
    return Counter(sum(1<<i for i,s in enumerate(S) if u in s) for u in set().union(*S))


def spread(q,d,a):
    return [set(range(d)) if i>=a else set(range(d))-{i} for i in range(q)]


def enumerate_types(q,m,budget):
    """All nonempty incidence multiplicities of weighted sum budget."""
    masks=sorted(range(1,1<<q),key=lambda a:(-a.bit_count(),a))
    T={}
    def go(i,b,n):
        if i==len(masks):
            if b==0:yield dict(T)
            return
        A=masks[i];w=A.bit_count()
        for x in range(min(b//w,n)+1):
            if x:T[A]=x
            else:T.pop(A,None)
            yield from go(i+1,b-w*x,n-x)
        T.pop(A,None)
    yield from go(0,budget,m)


@lru_cache(None)
def mask_permutations(q):
    from itertools import permutations
    return tuple(tuple(sum(1<<p[j] for j in range(q) if A>>j&1) for A in range(1<<q)) for p in permutations(range(q)))


def canonical(q,T):
    return min(tuple(sorted((P[A],n) for A,n in T.items() if A and n)) for P in mask_permutations(q))


def minimize(q,m,J,ordinary=True):
    """Exact pure-core minimum and all hub-permutation-inequivalent types.

    This is also the global answer eventually in the proved diverging J=o(m)
    range. For small inputs it makes no unproved assertion of pure-core rigidity.
    """
    budget=J+q*(q+1)//2;best=None;win=[];count=0
    for T in enumerate_types(q,m,budget):
        key=tuple(sorted(T.items()))
        if key!=canonical(q,T):continue
        c=Incidence(q,m,T).cap(ordinary=ordinary);count+=1
        if best is None or c<best:best=c;win=[key]
        elif c==best:win.append(key)
    return best,win,count


def test_type_enumeration():
    from itertools import product
    tests=0
    for q in (2,3):
        m=4
        L=[Counter(A for A in P if A) for P in product(range(1<<q),repeat=m)]
        for budget in range(q*m+1):
            actual={tuple(sorted(T.items())) for T in L if sum(A.bit_count()*n for A,n in T.items())==budget}
            assert actual=={tuple(sorted(T.items())) for T in enumerate_types(q,m,budget)}
            tests+=1
    for q,m,J in [(2,5,0),(2,6,2),(3,5,-2),(3,5,0)]:
        a,types,count=minimize(q,m,J)
        best=None;win=set()
        for T in enumerate_types(q,m,J+q*(q+1)//2):
            S=[set() for _ in range(q)];u=0
            for A,c in sorted(T.items()):
                for j in range(q):
                    if A>>j&1:S[j].update(range(u,u+c))
                u+=c
            val=exact_cap(m-1,S)
            if best is None or val<best:best=val;win={canonical(q,T)}
            elif val==best:win.add(canonical(q,T))
        assert a==best and set(types)==win
        tests+=1
    print('complete type-enumeration/minimization comparisons:',tests)


def test_exact():
    rng=Random(6405);tests=0;caps=0
    for q in (2,3,4):
        for _ in range(12):
            m=7+q
            S=[set(rng.sample(range(m),rng.randrange(2,5))) for j in range(q)]
            C=Incidence(q,m,types_of(S))
            mask=[sum(1<<i for i,s in enumerate(S) if u in s) for u in range(m)]
            for i,s in enumerate(S):
                y=next(iter(s));assert C.anchor(i,mask[y])==hub(m-1,S,i,y);tests+=1
            for y,z in rng.sample(list(combinations(range(m),2)),5):
                assert C.anchor(-1,mask[y],mask[z])==projected_paths(m-1,S,y,z)-1;tests+=1
            if q<4:
                assert C.cap()==exact_cap(m-1,S);caps+=1
            forced.cache_clear();words.cache_clear()
    print('exact incidence anchor comparisons:',tests,'whole caps:',caps)


def test_relative():
    rng=Random(6406);tests=0
    for q in (3,4):
        for d in (8,12,18):
            m=12*d*d
            for a in range(q):
                S=spread(q,d,a);ref=Incidence(q,m,types_of(S));i=q-1
                y=0 if a else d-1;A=sum(1<<j for j,s in enumerate(S) if y in s)
                base=ref.anchor(i,A)
                # Compare the exact cap to the maximal-degree anchor after
                # small incidence and degree perturbations (no asymptotic inference).
                for _ in range(10):
                    T=[set(s) for s in S]
                    j=rng.randrange(q);u=rng.choice(sorted(T[j]));T[j].remove(u);T[j].add(d+rng.randrange(q))
                    if rng.randrange(2) and a:
                        j=rng.randrange(q);k=rng.randrange(q)
                        if j!=k and len(T[j])<d+1 and len(T[k])>2:
                            v=rng.choice(sorted(T[k]));w=next((x for x in range(d+q) if x not in T[j]),None)
                            T[k].remove(v);T[j].add(w)
                    C=Incidence(q,m,types_of(T));degrees=list(map(len,T));D=max(degrees)
                    vals=[C.anchor(j,A) for j in range(q) if degrees[j]==D for A,n in C.n.items() if n and A>>j&1]
                    assert max(vals)>=base,(q,d,a,T)
                    # Equality only for the same incidence type up to a hub permutation.
                    from itertools import permutations
                    same=any(types_of([T[j] for j in pi])==types_of(S) for pi in permutations(range(q)))
                    assert (max(vals)==base)==same,(q,d,a,T)
                    tests+=1
    print('exact relative spread perturbation comparisons:',tests)


if __name__=='__main__':
    test_exact();test_relative();test_type_enumeration()
