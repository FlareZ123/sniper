#!/usr/bin/env python3
"""Independent suppressed-path verifier. Pure stdlib, no census dependency."""
from collections import deque
from itertools import product
ENDS = [(0,1)]*3 + [(0,2)]*3 + [(1,2)]*3
START = ((0,3,4,1,5,2),(0,2,6,7,1,8),(3,8,5,6,7,4)), 226

def norm(r):
    p = r.index(min(r)); return r[p:] + r[:p]

def gauge(R, t):
    # Fix direct edges 0 (01) and 3 (02) as an untwisted spanning tree.
    flip = (0, t & 1, (t >> 3) & 1)
    R = tuple(norm(r[::-1] if flip[v] else r) for v,r in enumerate(R))
    for e,(u,v) in enumerate(ENDS):
        if flip[u] != flip[v]: t ^= 1 << e
    return min(R, tuple(norm(r[::-1]) for r in R)), t

def face_count(R,t):
    # Flags: (edge label, endpoint index, side).
    # Vertex and band involutions form a disjoint union of boundary circles.
    adj = { (e,j,s):[] for e in range(9) for j in (0,1) for s in (0,1) }
    def join(a,b): adj[a].append(b); adj[b].append(a)
    for v,r in enumerate(R):
        for i,e in enumerate(r):
            f=r[(i+1)%len(r)]
            join((e,ENDS[e].index(v),1),(f,ENDS[f].index(v),0))
    for e in range(9):
        for s in (0,1): join((e,0,s),(e,1,s if t>>e&1 else 1-s))
    assert all(len(a)==2 for a in adj.values())
    seen=set(); f=0
    for a in adj:
        if a in seen: continue
        f+=1; q=[a];seen.add(a)
        for x in q:
            for y in adj[x]:
                if y not in seen: seen.add(y);q.append(y)
    return f

def neighbors(state):
    R,t=state
    for e,(u,v) in enumerate(ENDS):
        a=tuple(x for x in R[u] if x!=e); b=tuple(x for x in R[v] if x!=e)
        # A direct edge can change both core endpoints. A subdivided
        # path can change only one endpoint per original edge move.
        iu=R[u].index(e)%5; iv=R[v].index(e)%5
        # If e was last, the cyclicly identical gap is index 0.
        if e%3==0: pairs=product(range(5),range(5))
        else: pairs=[(i,iv) for i in range(5)]+[(iu,j) for j in range(5)]
        for (i,j),z in product(pairs,range(2)):
            r=list(R);r[u]=a[:i]+(e,)+a[i:];r[v]=b[:j]+(e,)+b[j:]
            yield gauge(tuple(r),(t&~(1<<e))|(z<<e))

def admissible(st):return face_count(*st)==8-bool(st[1])

def main():
    a=gauge(*START);assert admissible(a) and a[1]
    seen={a};q=deque([a]);trials=0
    while q:
        st=q.popleft()
        for t in neighbors(st):
            trials+=1
            if t not in seen and admissible(t):seen.add(t);q.append(t)
    assert len(seen)==64 and all(t and face_count(r,t)==7 for r,t in seen)
    assert trials==17280
    print('closed component:',len(seen),'states;',trials,'edge reinsertions; no orientable ribbon')
if __name__=='__main__':main()
