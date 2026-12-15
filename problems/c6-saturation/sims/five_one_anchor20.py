#!/usr/bin/env python3
"""One-common five-ear: unsaturated-deletion anchor closure. Python 3.10+; no dependencies."""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, permutations


def edge(u,v): return (min(u,v),max(u,v))
def pairs(n): return combinations(range(n),2)
def mk(n,E):
    a=[0]*n
    for u,v in E:
        a[u]|=1<<v; a[v]|=1<<u
    return tuple(a)
def edges(a): return tuple((u,v) for u,v in pairs(len(a)) if a[u]>>v&1)
def ecount(a): return sum(m.bit_count() for m in a)//2
def defect(a): return 3*ecount(a)-4*len(a)+2


def has(a,u,v,k,used=0):
    """Simple u-v path of exactly k edges, avoiding previously used vertices."""
    if k==1: return bool(a[u]>>v&1)
    nxt=a[u]&~(used|(1<<u)|(1<<v))
    if k==2: return bool(nxt&a[v])
    used|=1<<u
    while nxt:
        bit=nxt&-nxt; nxt^=bit
        if has(a,bit.bit_length()-1,v,k-1,used): return True
    return False


def extend(a,p):
    """Union with one path; reject precisely forbidden newly created patterns."""
    b=list(a)+[0]*max(0,max(p)+1-len(a)); add=[]
    for u,v in zip(p,p[1:]):
        if not b[u]>>v&1:
            b[u]|=1<<v; b[v]|=1<<u; add.append((u,v))
    # The input is C6-free; a new C6 must contain an added edge.
    if b[0]&b[1]!=4 or b[0]&2 or has(b,0,1,5): return None
    if any(has(b,u,v,5) for u,v in add): return None
    return tuple(b)


@lru_cache(maxsize=50000)
def extensions(a,s,t,k):
    """Every overlap of a mandatory path with a known labeled anchor."""
    if has(a,s,t,k): return (a,)
    out=set()
    def rec(p,nn,mask):
        if len(p)==k:
            b=extend(a,p+[t])
            if b is not None: out.add(b)
            return
        for v in range(nn+1):
            if v==t or mask>>v&1: continue
            rec(p+[v],max(nn,v+1),mask|1<<v)
    rec([s],len(a),1<<s)
    return tuple(sorted(out))


@lru_cache(maxsize=5000)
def extpairs(a,k):
    """Allowed single path segment with all internal vertices fresh."""
    n=len(a)
    return frozenset((u,v) for u,v in pairs(n)
        if extend(a,[u,*range(n,n+k-1),v]) is not None)


@lru_cache(maxsize=50000)
def relaxed(a,s,t,k):
    """Necessary (not sufficient) for a path in any extension of the anchor."""
    if has(a,s,t,k): return True
    table={l:extpairs(a,l) for l in range(1,k+1)}
    @lru_cache(maxsize=None)
    def f(u,r,used):
        if r==0: return u==t
        if u==t: return False
        return any(f(v,r-l,used|1<<v) for v in range(len(a)) if not used>>v&1
                   for l in range(1,r+1) if edge(u,v) in table[l])
    return f(s,k,1<<s)


@lru_cache(maxsize=3000)
def leaf_data(a):
    poss=[]; n=len(a)
    for t in range(2,n):
        Q=[((0,t,3),),((1,t,3),),((0,t,2),(1,t,1)),((0,t,1),(1,t,2))]
        Q += [((t,v,4),) for v in range(n) if v!=t]
        if all(any(relaxed(a,s,t,k) for s,t,k in O) for O in Q): poss.append(t)
    compatible=frozenset((u,v) for u,v in combinations(poss,2) if relaxed(a,u,v,3))
    return tuple(poss),compatible


def low_possible(a):
    """The charge and small leaf-pair reserve necessary conditions for D<=1."""
    d=defect(a); poss,ps=leaf_data(a)
    for l in range(len(poss),max(0,d-1)-1,-1):
        for L in combinations(poss,l):
            if not all(p in ps for p in combinations(L,2)): continue
            b=1-d+l
            if b>2: return True  # deliberate relaxation
            M=[(u,v) for u,v in combinations(L,2) if not has(a,u,v,3)]
            if len(M)<=b: return True
            if b==2 and any(all(any(t in P and any(u!=t and u!=s and a[u]>>s&1 for u in P)
                                         for t,s in (p,p[::-1])) for p in M)
                            for P in extpairs(a,2)): return True
    return False


def requirements(a):
    for z in range(2,len(a)):
        for O in (((0,z,4),(1,z,1)),((0,z,3),(1,z,2)),
                  ((0,z,2),(1,z,3)),((0,z,1),(1,z,4))):
            if not any(has(a,s,t,k) for s,t,k in O): yield O


def next_branch(a):
    best=None
    for O in sorted(requirements(a),key=lambda O:max(k for s,t,k in O)):
        br={b for s,t,k in O for b in extensions(a,s,t,k)}
        if best is None or len(br)<len(best): best=br
        if not best: break
    if best is not None: return best
    y=next((y for y in (0,1) if a[y].bit_count()==1),None)
    if y is None: return None
    # Maximal pure ear means each endpoint has >=2 core neighbors in H.
    # A private neighbor z requires a 4-path to y. First add y-z, then witness.
    out=set()
    for z in range(3,len(a)+1):
        if a[1-y]>>z&1: continue
        b=extend(a,[y,z])
        if b is not None: out.update(extensions(b,y,z,4))
    return out


def roots():
    out=set()
    for q in permutations([2,3,4]):
        a=mk(5,[(0,2),(1,2),*zip([0,*q],[*q,1])])
        if a[0]&a[1]==4 and not a[0]&2:
            out.update(extensions(a,0,1,3))
    return out


def prove():
    R=roots(); queue=deque(sorted(R)); seen=set(); stats=Counter()
    while queue:
        a=queue.popleft()
        if a in seen: stats['duplicate']+=1; continue
        seen.add(a)
        # Every state is a known core subgraph, not necessarily induced.
        if defect(a)-(len(a)-2)>=2: stats['coarse']+=1; continue
        if not low_possible(a): stats['reserve']+=1; continue
        B=next_branch(a)
        if B is None: raise AssertionError(('unclosed anchor',edges(a)))
        stats['expand' if B else 'impossible']+=1
        assert all((len(b),ecount(b))>(len(a),ecount(a)) for b in B)
        queue.extend(sorted(B,key=lambda b:(len(b),-ecount(b),b)))
    result=(len(R),len(seen),max(map(len,seen)),dict(stats))
    expected=(26,882,17,dict(reserve=478,expand=266,duplicate=190,coarse=130,impossible=8))
    assert result==expected,(result,expected)
    print('one-common unsaturated closure:',result)


if __name__=='__main__': prove()
