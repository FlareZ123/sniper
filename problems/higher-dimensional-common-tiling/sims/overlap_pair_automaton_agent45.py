#!/usr/bin/env python3
"""Exact one-transverse-width obstruction, plus positive planar controls."""
from collections import defaultdict, deque

def evenruns(m,w):
    parity=0
    for i in range(w+1):
        if (m>>i)&1:
            parity ^= 1
        elif parity:
            return False
    return True

def automaton(w,b):
    masks=[m for m in range(1<<w) if evenruns(m,w)]
    zero=(0,)*(b+1)
    adj,rev={},defaultdict(list)
    todo,seen=deque([zero]),{zero}
    while todo:
        s=todo.popleft()
        v,d=s[0],s[1]
        edges=[]
        for m in masks:
            if (v|d)&~m or (m&~d)>>(w-1):
                continue
            t=(m&~v,)+s[2:]+((m&~d)<<1,)
            edges.append((t,m))
            rev[t].append(s)
            if t not in seen:
                seen.add(t)
                todo.append(t)
        adj[s]=edges
    core={zero}
    todo=deque([zero])
    while todo:
        for s in rev[todo.popleft()]:
            if s not in core:
                core.add(s)
                todo.append(s)
    return {s:[(t,m) for t,m in adj[s] if t in core] for s in core},zero

def pair_search(w,b,c):
    adj,z=automaton(w,b)
    start=(z,z,(0,)*c,False)
    todo,seen=deque([start]),{start}
    while todo:
        s,t,mem,nonempty=todo.popleft()
        if s==z and t==z and not any(mem) and nonempty:
            return len(adj),sum(map(len,adj.values())),len(seen),True
        for ss,m in adj[s]:
            req=m|mem[0]
            nxt=mem[1:]+(m,)
            for tt,n in adj[t]:
                if req&~n:
                    continue
                q=(ss,tt,nxt,nonempty or bool(m))
                if q not in seen:
                    seen.add(q)
                    todo.append(q)
    return len(adj),sum(map(len,adj.values())),len(seen),False

def pointset(rows,w):
    return {(x,y) for y,m in enumerate(rows)
            for x in range(w) if (m>>x)&1}

def tiles(S,d):
    rem=set(S)
    while rem:
        p=min(rem,key=lambda p:p[0]*d[0]+p[1]*d[1])
        q=(p[0]+d[0],p[1]+d[1])
        if q not in rem:
            return False
        rem.remove(p)
        rem.remove(q)
    return True

def verify_pair(rows,b,c,w):
    A=pointset([m for m,n in rows],w)
    U=pointset([n for m,n in rows],w)
    assert A and A|{(x,y+c) for x,y in A} <= U
    for S in (A,U):
        for d in ((1,0),(0,1),(1,b)):
            assert tiles(S,d)

def main():
    for w,expected in [(5,(9,15,29,False)),(6,(29,48,232,False))]:
        for c in (1,2):
            got=pair_search(w,1,c)
            assert got==expected,(w,c,got)
            print("exhausted",w,1,c,got)
    verify_pair([(0,12),(12,60),(30,126),(30,126),(60,63),
                 (48,63),(0,51),(0,111),(0,126),(0,126),(0,108)],1,1,7)
    verify_pair([(0,3),(0,15),(0,30),(0,63),(0,111),(0,99),
                 (6,111),(30,126),(60,126),(60,126),(24,60),
                 (0,63),(0,63),(0,126),(0,126),(0,12)],1,2,7)
    print("Both width-seven controls PASS; these are planar pairs only.")

if __name__=="__main__":
    main()
