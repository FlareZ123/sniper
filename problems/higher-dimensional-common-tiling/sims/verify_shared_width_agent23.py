#!/usr/bin/env python3
"""Exact finite automata for shared-y width; standard library only."""
import collections
import sys

def evenruns(m):
    while m:
        lo = m & -m
        m ^= lo
        if not (m & (lo << 1)):
            return False
        m ^= lo << 1
    return True

def automaton(w, c):
    low = ((1 << w)-1) >> c
    masks = [m for m in range(1 << w) if evenruns(m)]
    ids = {(0,0):0}
    states = [(0,0)]
    edges = []
    rev = collections.defaultdict(list)
    for i, (p,q) in enumerate(states):
        es = []
        need = p | q
        for m in masks:
            if need & m != need or (m ^ q) & ~low:
                continue
            nxt = (m ^ p, (m ^ q) << c)
            if nxt not in ids:
                ids[nxt] = len(states)
                states.append(nxt)
            j = ids[nxt]
            es.append((j,m))
            rev[j].append(i)
        edges.append(es)
    good = {0}
    todo = collections.deque([0])
    while todo:
        for i in rev[todo.popleft()]:
            if i not in good:
                good.add(i)
                todo.append(i)
    return [[(j,m) for j,m in es if j in good] if i in good else []
            for i,es in enumerate(edges)], len(good)

def verify(S, b, c):
    assert S
    for d in [(1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,c,1)]:
        rem = set(S)
        for p in sorted(S,key=lambda p:sum(a*v for a,v in zip(p,d))):
            if p not in rem:
                continue
            q = tuple(a+v for a,v in zip(p,d))
            assert q in rem, (d,p)
            rem.remove(p)
            rem.remove(q)
        assert not rem

def search(w,b,c,K,closed=0,cap=3000000):
    E,g = automaton(w,c)
    pst = (len(E),g,sum(map(len,E)))
    low = ((1 << w)-1) >> b
    root = (0,)*K
    seen = {(root,False):None}
    todo = collections.deque(seen)
    ec = 0
    cache = {}
    def allowed(i,p,q,last):
        key = (i,p,q,last)
        if key not in cache:
            req = p | q
            if last and closed:
                cache[key] = [(j,m,0,0) for j,m in E[i] if m==p==q]
            else:
                cache[key] = [(j,m,m^p,(m^q)<<b) for j,m in E[i]
                              if m&req==req and not ((m^q)&~low)]
        return cache[key]
    while todo:
        s = todo.popleft()
        state, non = s
        def walk(k,p,q,nxt,ms):
            if k==K:
                yield tuple(nxt), tuple(ms)
                return
            for j,m,a,z in allowed(state[k],p,q,k==K-1):
                nxt.append(j); ms.append(m)
                yield from walk(k+1,a,z,nxt,ms)
                ms.pop(); nxt.pop()
        for nxt,ms in walk(0,0,0,[],[]):
            ec += 1
            q = (nxt,non or bool(ms[0]))
            if q==(root,True):
                word = [ms]
                cur = s
                while seen[cur] is not None:
                    cur,lab = seen[cur]
                    word.append(lab)
                word.reverse()
                S = {(x,y,z) for z,row in enumerate(word)
                     for x,m in enumerate(row) for y in range(w) if m>>y&1}
                if closed:
                    verify(S,b,c)
                print("ACCEPT", (w,b,c,K,closed), pst,
                      len(seen),ec,"mass",len(S),"word",word)
                return ("ACCEPT",pst,len(seen),ec,len(S))
            if q not in seen:
                seen[q] = (s,ms)
                todo.append(q)
                if len(seen)>=cap:
                    print("CAP", (w,b,c,K,closed), pst,len(seen),ec)
                    return ("CAP",pst,len(seen),ec,0)
    print("EXCLUDED", (w,b,c,K,closed), pst,len(seen),ec)
    return ("EXCLUDED",pst,len(seen),ec,0)

if __name__=="__main__":
    if len(sys.argv)>1:
        search(*map(int,sys.argv[1:]))
    else:
        cases = [
            ((8,1,1,4,0),(443,215,437),19034,19830),
            ((9,2,1,4,0),(1691,1013,2423),90936,95587),
            ((12,2,3,4,0),(1054,333,1079),1777,2304),
            ((14,3,4,4,0),(1251,413,2165),11448,15817),
            ((16,4,5,4,0),(2486,378,2537),1363,2085),
        ]
        for args,pst,n,e in cases:
            assert search(*args)==("EXCLUDED",pst,n,e,0)
        assert search(7,1,1,2)[0]=="ACCEPT"
        assert search(8,2,4,3,1)[-1]==32
        print("PASS")
