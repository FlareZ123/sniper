"""Exact diagnostics of reversible routed deficit-two switches. Stdlib only.
All-mask routing certificate, literal pivots and complete marked inversion,
subset-sum conservation, disjoint separated routed-block witnesses.
The all-order probabilistic lower bound is analytic, conditional on (P).
"""
from itertools import combinations, product
from functools import lru_cache
from collections import defaultdict
import random

PORTS=tuple((i,j) for i in range(6) for j in range(i+1,6) if i//2!=j//2)


@lru_cache(None)
def route_mask(mask):
    E=[i for i in range(12) if mask>>i&1]
    match={}
    def dfs(i,seen):
        for j in E:
            if i==j or j in seen or not set(PORTS[i])&set(PORTS[j]): continue
            seen.add(j)
            if j not in match or dfs(match[j],seen):
                match[j]=i; return True
        return False
    if not all(dfs(i,set()) for i in E): return None
    ans={i:j for j,i in match.items()}
    assert set(ans)==set(E)==set(ans.values())
    assert all(i!=j and len(set(PORTS[i])&set(PORTS[j]))==1 for i,j in ans.items())
    return ans


def graph_certificate():
    bases=[sum(1<<i for i,(u,v) in enumerate(PORTS) if ((s>>u)^(s>>v))&1) for s in range(1,63)]
    relevant=0
    for mask in range(1<<12):
        E=[PORTS[i] for i in range(12) if mask>>i&1]
        if set(v for e in E for v in e)!=set(range(6)):continue
        if not any(mask&b==b for b in bases):continue
        relevant+=1; assert route_mask(mask) is not None
    print(f'all_mask_certificate masks=4096 relevant={relevant} PASS',flush=True)


def canonical(n):
    r=(n-1)//2
    return tuple((i-r,(i+r)%n-r,2*r-i-(i+r)%n) for i in range(n))


def all_perfect(n):
    r=(n-1)//2; I=set(range(-r,r+1)); As=sorted(I)
    def rec(i,B,C,es):
        if i==n:
            yield tuple(es);return
        a=As[i]
        for b in B:
            c=-a-b
            if c in C:
                yield from rec(i+1,B-{b},C-{c},es+[(a,b,c)])
    yield from rec(0,I,I,[])


def holes(J,n):
    r=(n-1)//2; I=set(range(-r,r+1))
    return tuple(tuple(sorted(I-{e[i] for e in J})) for i in range(3))


def flat(hs): return tuple((i,v) for i,A in enumerate(hs) for v in A)

def complete(hs): return any(sum(e)==0 for e in product(*hs))


def port_mask(hs,r):
    V=flat(hs); m=0
    for i,(u,v) in enumerate(PORTS):
        a,x=V[u]; b,y=V[v]; c=3-a-b; z=-x-y
        if abs(z)<=r and z not in hs[c]:m|=1<<i
    return m


def router(hs,r):
    mask=port_mask(hs,r)
    if complete(hs):return {i:i for i in range(12) if mask>>i&1}
    ans=route_mask(mask); assert ans is not None
    return ans


def pair(hs,p):
    V=flat(hs);return tuple(V[i] for i in PORTS[p])


def query(hs,p):
    (a,x),(b,y)=pair(hs,p); return 3-a-b,-x-y


def initial_port(U,V,hs,r):
    for i in range(12):
        if not(port_mask(hs,r)>>i&1):continue
        (a,x),(b,y)=pair(hs,i)
        if (x==U[a])!=(y==U[b]):return i
    raise AssertionError('no valid cross port')


def subset_sums(hs):
    V=flat(hs)
    return {sum(V[i][1] for i in range(6) if m>>i&1) for m in range(1,63)}


def pivot(J,hs,p,r):
    V=flat(hs); i,j=PORTS[p]; (a,x),(b,y)=V[i],V[j]
    c,z=query(hs,p); assert abs(z)<=r and z not in hs[c]
    W=next(e for e in J if e[c]==z)
    e=list(W);e[a]=x;e[b]=y;e=tuple(e);assert sum(e)==0
    h=[list(A) for A in hs]
    h[a].remove(x);h[a].append(W[a]);h[b].remove(y);h[b].append(W[b])
    h=tuple(tuple(sorted(A)) for A in h)
    nv=flat(h); ni=nv.index((a,W[a]));nj=nv.index((b,W[b]));rev=PORTS.index(tuple(sorted((ni,nj))))
    # Conservation of every subset using neither or both replaced vertices.
    old_pair={(a,x),(b,y)};new_pair={(a,W[a]),(b,W[b])}
    assert x+y==W[a]+W[b]
    for m in range(1,63):
        S={nv[k] for k in range(6) if m>>k&1}; q=len(S&new_pair)
        if q!=1:
            T=(S-new_pair)|old_pair if q==2 else S
            assert T<=set(V) and len(T)==len(S)
            assert sum(v for a,v in S)==sum(v for a,v in T)
    return (J-{W})|{e},h,rev,W,e


def inverse(J,hs,p,r):
    t=0
    while not complete(hs):
        J,hs,q,_,_=pivot(J,hs,p,r)
        sig=router(hs,r); p=next(i for i,j in sig.items() if j==q);t+=1
    full=[e for e in product(*hs) if sum(e)==0]
    assert len(full)==2
    return J|set(full),tuple(sorted(full)),t


def walk(H,U,V,L,F=(),T=None):
    n=len(H);r=(n-1)//2
    J=set(H)-{U,V};hs=tuple(tuple(sorted((U[i],V[i]))) for i in range(3))
    p=initial_port(U,V,hs,r);used={U,V};new=set()
    if T is not None:
        vv=flat(hs)
        for m in range(1,63):
            S={vv[i] for i in range(6) if m>>i&1}
            if S in ({(i,U[i]) for i in range(3)},{(i,V[i]) for i in range(3)}):continue
            if sum(v for i,v in S) in T:return
    for t in range(1,L+1):
        q=router(hs,r)[p]; c,z=query(hs,q)
        W=next(e for e in H if e[c]==z)
        if W in used or W in F:return
        J,hs,p,Wfresh,e=pivot(J,hs,q,r); assert W==Wfresh
        used.add(W);new.add(e)
        if complete(hs) or (T is not None and subset_sums(hs)&T):return
        assert J==(set(H)-used)|new and len(J)==n-2
        assert holes(J,n)==hs
        H2,roots,t2=inverse(J,hs,p,r)
        assert H2==set(H) and roots==tuple(sorted((U,V))) and t2==t
        yield J,hs,p,used.copy(),new.copy(),t


def exact_small():
    roots=steps=images=0; max_multiplicity=0
    for n in (3,5,7,9):
        by_image=defaultdict(set)
        for H in all_perfect(n):
            for U,V in combinations(H,2):
                roots+=1
                for J,hs,p,used,new,t in walk(H,U,V,4):
                    steps+=1
                    by_image[frozenset(J)].add((H,tuple(sorted((U,V))),t))
        images+=len(by_image)
        max_multiplicity=max(max_multiplicity,max(map(len,by_image.values()),default=0))
        assert max_multiplicity<=12
    print(f'exact_small roots={roots} verified_steps={steps} images={images} max_unmarked_multiplicity={max_multiplicity}',flush=True)


def separated_witness(n,k,odd,rng):
    H=canonical(n);r=(n-1)//2;F=set();J=set(H);groups=[];oldholes=[]
    W=rng.choice(H) if odd else None
    if W is not None:F.add(W);J.remove(W);oldholes.extend(W)
    for _ in range(k):
        T={0}|{-sum(c) for s in range(1,min(5,len(oldholes))+1) for c in combinations(oldholes,s)}
        for tries in range(100000):
            U,V=rng.sample(H,2)
            if U in F or V in F or any(v in T or -v in T for v in U):continue
            ways=list(walk(H,U,V,5,F,T))
            if ways:break
        else:raise AssertionError('no separated block witness')
        _,hs,p,used,new,t=ways[-1]
        assert not F&used;F.update(used);J.difference_update(used);J.update(new)
        groups.append((hs,p,t,tuple(sorted((U,V)))))
        oldholes.extend(v for A in hs for v in A)
    hh=holes(J,n)
    literal={e for e in product(*hh) if sum(e)==0}
    assert literal==({W} if odd else set())
    six={tuple(map(tuple,pp)) for pp in product(*(list(combinations(A,2)) for A in hh)) if sum(sum(p) for p in pp)==0}
    assert six=={hs for hs,p,t,roots in groups}
    for hs,p,t,roots in groups:
        J,rs,t2=inverse(J,hs,p,r);assert rs==roots and t==t2
    if odd:J.add(W)
    assert J==set(H)
    print(f'separated n={n} k={k} odd={odd} balanced_sextuples={len(six)} literal_triples={len(literal)} PASS',flush=True)

if __name__=='__main__':
    graph_certificate();exact_small()
    rng=random.Random(2104100313)
    for n,k,odd in [(1001,2,False),(10001,2,True),(100001,3,False),(100001,3,True)]:
        separated_witness(n,k,odd,rng)
