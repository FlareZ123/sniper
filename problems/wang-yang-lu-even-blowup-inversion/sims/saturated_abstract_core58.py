#!/usr/bin/env python3
"""Enumerate abstract s=4, q=2 equality hyperforest word cores.
All word labels are distinct except the 3 copies of each special.
The symbol P is the unique path; all other component words are cyclic.
"""
from itertools import combinations, permutations, product
from functools import lru_cache

PATS = [
 ([(1,3),(2,4),(5,7),(6,8)], [{3,7},{3,6,7},{2,3,7},{2,3,6,7}]),
 ([(1,7),(2,8),(3,5),(4,6)], [{5,7},{4,5,7}]),
 ([(1,7),(2,4),(3,5),(6,8)], [{4,7},{4,6,7},{3,4,7},{3,4,6,7}]),
]

def span(xs):
    z={0}
    for x in xs: z|={x^y for y in z}
    return frozenset(z)

PKEY={}
for i,(ints,sets) in enumerate(PATS):
    L=span([(1<<b)-(1<<a) for a,b in ints])
    for S in sets: PKEY[L,frozenset(S)]=i

# Hyperedges: first t U triples, then ell pairs of 3-incidence labels.
def incidences(t):
    ell=2-t; M=3+t
    for U in product(list(combinations(range(M),3)),repeat=t):
        part=list(range(M))
        def merge(H):
            c={part[i] for i in H}
            if len(c)!=len(H): return False
            r=min(c)
            for i in range(M):
                if part[i] in c: part[i]=r
            return True
        if not all(merge(H) for H in U): continue
        for E in product(list(permutations(range(M),2)),repeat=ell):
            old=part[:]
            ok=all(merge(H) for H in E) and len(set(part))==1
            part=old
            if not ok: continue
            H=list(U)
            for i,(a,b) in enumerate(E):
                H += [(a,M+2*i,M+2*i+1),(b,M+2*i,M+2*i+1)]
            yield M,H

def words(M,H):
    m=len(H); C=max(max(h) for h in H)+1
    inc=[tuple(i for i,h in enumerate(H) if c in h) for c in range(C)]
    assert all(inc)
    # Path order arbitrary. Cyclic order represented up to rotation.
    choices=[list(permutations(inc[0]))]
    for c in range(1,C):
        choices.append([(inc[c][0],)+x for x in permutations(inc[c][1:])])
    for orders in product(*choices):
        out=[]; d=m
        for c,o in enumerate(orders):
            if c>=M: out.append(o); continue
            w=[]
            if c==0:w.append(d);d+=1
            for i in o:
                w += [i,d];d+=1
            out.append(tuple(w))
        assert d==9
        yield tuple(out)

# Generate all admissible oriented cycle versions with a chosen label first.
def starts(w,i):
    return {v[k:]+v[:k] for v in (w,w[::-1]) for k,x in enumerate(v) if x==i}

# Cyclic words stored canonically (rotation and reversal preserve zero-total form).
def cyc(w):
    return min(v[k:]+v[:k] for v in (w,w[::-1]) for k in range(len(w)))

def canon(ws):
    return (ws[0],)+tuple(sorted(cyc(w) for w in ws[1:]))

# Return next states by exact A19 surgeries. Path always first.
def next_states(ws,i):
    ids=[k for k,w in enumerate(ws) if i in w]
    if len(ids)<2: return
    if len(ids)==3:
        for target in ids:
            if 0 in ids and target!=0:continue
            others=[k for k in ids if k!=target]
            for a,b in [others,others[::-1]]:
                for x,y in product(starts(ws[a],i),starts(ws[b],i)):
                    w=ws[target]; pos=w.index(i)
                    v=w[:pos]+x[1:]+y[1:]+(i,)+w[pos+1:]
                    z=[v if k==target else w for k,w in enumerate(ws) if k not in (a,b)]
                    # If target is a cycle, it remains a cycle. If path, path first.
                    yield canon(tuple(z))
    elif len(ids)==2:
        C,D=sorted(ids,key=lambda k:-ws[k].count(i))
        assert ws[C].count(i)==2 and ws[D].count(i)==1
        if C==0:
            w=ws[C]; p=w.index(i); q=w.index(i,p+1)
            for x in starts(ws[D],i):
                v=w[:p]+x[1:]+w[p+1:q]+(i,)+w[q+1:]
                z=[v if k==C else w for k,w in enumerate(ws) if k!=D]
                yield canon(tuple(z))
        else:
            for x in starts(ws[C],i):
                p=x.index(i,1); X=x[1:p];Y=x[p+1:]
                w=ws[D]; k=w.index(i)
                v=w[:k]+X+(i,)+Y+w[k+1:]
                z=[v if j==D else w for j,w in enumerate(ws) if j!=C]
                yield canon(tuple(z))


def find_order(ws,m):
    # Rows of original Z in label coordinates; expand dummy slots only afterwards.
    rows=[sum(1<<j for j in range(9) if w.count(j)%2) for w in ws[1:]]
    assert len(span(rows))==16
    def accept(w):
        assert len(w)==9 and set(w)==set(range(9))
        L=span([sum(1<<k for k,i in enumerate(w) if (r>>i)&1) for r in rows])
        key=(L,frozenset(k for k,i in enumerate(w) if i<m))
        return PKEY.get(key)
    seen=set()
    def dfs(state,used):
        key=(state,used)
        if key in seen:return
        seen.add(key)
        if len(used)==m:
            assert len(state)==1
            for w in (state[0],state[0][::-1]):
                k=accept(w)
                if k is not None:return k,w
            return
        for i in range(m):
            if i in used:continue
            for v in next_states(state,i):
                r=dfs(v,used|{i})
                if r is not None:return r
    return dfs(canon(ws),frozenset()),len(seen)

if __name__=='__main__':
    from collections import Counter
    total=0
    for t in range(3):
        ctr=Counter();fail=[];maxseen=0
        for M,H in incidences(t):
            for W in words(M,H):
                a,n=find_order(W,len(H));maxseen=max(maxseen,n)
                if a is None:fail.append((H,W));ctr['FAIL']+=1
                else:ctr[a[0]]+=1
                total+=1
        print('t0',t,'counts',dict(ctr),'max states',maxseen,'example fail',fail[:1])
    print('total',total)
