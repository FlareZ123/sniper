#!/usr/bin/env python3
"""One-common five-ear: both leaf-replacement obstructions. Python 3.10+; no dependencies."""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, permutations
from five_one_anchor20 import mk, edges, ecount, defect, has, requirements


def extend(a,p,F):
    b=list(a)+[0]*max(0,max(p)+1-len(a)); add=[]
    for u,v in zip(p,p[1:]):
        if not b[u]>>v&1:
            b[u]|=1<<v; b[v]|=1<<u; add.append((u,v))
    if b[0]&b[1]!=4 or b[0]&2: return None
    if any(has(b,u,v,k) for u,v,k in F): return None
    if any(has(b,u,v,5) for u,v in add): return None
    return tuple(b)


@lru_cache(maxsize=50000)
def extensions(a,s,t,k,F,first=False):
    if (s,t,k) in F or (t,s,k) in F: return ()
    if has(a,s,t,k): return (a,)
    out=set()
    def rec(p,nn,mask):
        if len(p)==k:
            b=extend(a,p+[t],F)
            if b is not None:
                out.add(b)
                return first
            return False
        for v in range(nn+1):
            if v==t or mask>>v&1: continue
            if rec(p+[v],max(nn,v+1),mask|1<<v): return True
        return False
    rec([s],len(a),1<<s)
    return tuple(sorted(out))


@lru_cache(maxsize=5000)
def extpairs(a,k,F):
    n=len(a)
    return frozenset((u,v) for u,v in combinations(range(n),2)
        if extend(a,[u,*range(n,n+k-1),v],F) is not None)


@lru_cache(maxsize=3000)
def leaf_data(a,F):
    # Exact feasibility: every overlap of each required path with the anchor.
    poss=[]; n=len(a)
    for t in range(2,n):
        Q=[((0,t,3),),((1,t,3),),((0,t,2),(1,t,1)),((0,t,1),(1,t,2))]
        Q += [((t,v,4),) for v in range(n) if v!=t]
        if all(any(extensions(a,s,t,k,F,True) for s,t,k in O) for O in Q): poss.append(t)
    ps=frozenset((u,v) for u,v in combinations(poss,2) if extensions(a,u,v,3,F,True))
    return tuple(poss),ps


def low_possible(a,F):
    d=defect(a); poss,ps=leaf_data(a,F)
    for l in range(len(poss),max(0,d-1)-1,-1):
        for L in combinations(poss,l):
            if not all(p in ps for p in combinations(L,2)): continue
            b=1-d+l
            if b>2: return True
            M=[(u,v) for u,v in combinations(L,2) if not has(a,u,v,3)]
            if len(M)<=b: return True
            if b==2 and any(all(any(t in P and any(u!=t and u!=s and a[u]>>s&1 for u in P)
                                         for t,s in (p,p[::-1])) for p in M)
                            for P in extpairs(a,2,F)): return True
    return False


def next_branch(a,F):
    best=None
    for O in sorted(requirements(a),key=lambda O:max(k for s,t,k in O)):
        B={b for s,t,k in O for b in extensions(a,s,t,k,F)}
        if best is None or len(B)<len(best): best=B
        if not best: break
    if best is not None: return best
    y=next((y for y in (0,1) if a[y].bit_count()==1),None)
    if y is None: return None
    out=set()
    for z in range(3,len(a)+1):
        if a[1-y]>>z&1: continue
        b=extend(a,[y,z],F)
        if b is not None: out.update(extensions(b,y,z,4,F))
    return out


def base_roots():
    out=set()
    for q in permutations([2,3,4]):
        a=mk(5,[(0,2),(1,2),*zip([0,*q],[*q,1])])
        if a[0]&a[1]==4 and not a[0]&2:
            out.update(extensions(a,0,1,3,()))
    return out


def bad_roots():
    """w neighbor of x without y-w 4-path; z neighbor of y without x-z 4-path."""
    out=set()
    for a in base_roots():
        for w in range(2,len(a)+1):
            b=extend(a,[0,w],())
            if b is None: continue
            for z in range(2,len(b)+1):
                F=((1,w,4),(0,z,4))
                c=extend(b,[1,z],F)
                if c is None: continue
                C={c}
                for t,u in ((0,w),(1,z)):
                    if u!=2:
                        C={d for h in C for d in extensions(h,t,u,4,F)}
                out.update((F,h) for h in C)
    return out


def prove():
    R=bad_roots(); queue=deque(sorted(R)); seen=set(); stats=Counter()
    while queue:
        F,a=queue.popleft()
        if (F,a) in seen: stats['duplicate']+=1; continue
        seen.add((F,a))
        if defect(a)-(len(a)-2)>=2: stats['coarse']+=1; continue
        if not low_possible(a,F): stats['reserve']+=1; continue
        B=next_branch(a,F)
        if B is None: raise AssertionError(('unclosed anchor',F,edges(a)))
        stats['expand' if B else 'impossible']+=1
        assert all((len(b),ecount(b))>(len(a),ecount(a)) for b in B)
        queue.extend((F,b) for b in sorted(B,key=lambda b:(len(b),-ecount(b),b)))
    result=(len(R),len(seen),max(len(a) for F,a in seen),dict(stats))
    expected=(26,1224,17,dict(reserve=646,expand=378,duplicate=210,coarse=192,impossible=8))
    assert result==expected,(result,expected)
    print('one-common both-bad closure:',result)


if __name__=='__main__': prove()
