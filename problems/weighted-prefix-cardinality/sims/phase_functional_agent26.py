"""Exact all-length input-phase injectivity for a code with marker b^m.
An epsilon-free NFA accepts trimmed normalized realizations, with distinct
accepting paths corresponding bijectively to realizations at a fixed phase.
The synchronous square detects two paths with the same label.
"""
from collections import deque
from functools import lru_cache

@lru_cache(120000)
def input_functional(C,m):
    assert m >= 1
    W=[]
    for w in C:
        if 'a' not in w:continue
        core=w.strip('b');l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'))
        W.append((core,l,r))
    if not W:return True
    # States, transition lists indexed by a=0,b=1; each list position is an edge ID.
    edges=[]
    def state():
        edges.append([[],[]]);return len(edges)-1
    tails=sorted(set(r for core,l,r in W))
    # g=0 boundary is accepting. The finite tail cycle starts beyond all mandatory gaps.
    T=max(r+l for r in tails for core,l,rr in W)+1
    gap={(r,g):state() for r in tails for g in range(T+m)}
    accept={gap[r,0] for r in tails}
    # Dedicated chains after the first a of each positive word, preserving word identity.
    entry=[]
    for core,l,r in W:
        t=gap[r,0]
        for c in reversed(core[1:]):
            v=state();edges[v][c=='b'].append(t);t=v
        entry.append(t)
    for r in tails:
        for g in range(T+m):
            s=gap[r,g]
            # b transitions deterministic, and preserve the gap residue after the cap.
            edges[s][1].append(gap[r,g+1 if g+1<T+m else T])
            for k,(core,l,rr) in enumerate(W):
                d=r+l
                if g>=d and (g-d)%m==0:edges[s][0].append(entry[k])
    starts=[]
    for p in range(m):
        s=state();starts.append(s)
        for k,(core,l,r) in enumerate(W):
            if l%m==p:edges[s][0].append(entry[k])
    # A divergent pair at the same state is immediately ambiguous: every reachable
    # noninitial state is coaccessible. Two distinct accepting states also suffice.
    # Keep common-prefix states separate from already-diverged unordered pairs.
    # Explore only actual splits of a common path and then synchronized pairs.
    common=set(starts);q=deque(starts);pairs=set();todo=deque()
    def add(u,v):
        if u==v or u in accept and v in accept:return False
        if u>v:u,v=v,u
        if (u,v) not in pairs:pairs.add((u,v));todo.append((u,v))
        return True
    while q:
        s=q.popleft()
        for out in edges[s]:
            for i,u in enumerate(out):
                if u not in common:common.add(u);q.append(u)
                for v in out[i+1:]:
                    if not add(u,v):return False
    while todo:
        a,b=todo.popleft()
        for k in (0,1):
            for u in edges[a][k]:
                for v in edges[b][k]:
                    if not add(u,v):return False
    return True

def phase_ok(C,m,orientation='row'):
    if orientation=='column':C=[w[::-1] for w in C]
    return input_functional(tuple(sorted(C)),m)

if __name__=='__main__':
    import random,time
    from rank5_reprice_agent26 import sp
    from itertools import product
    random.seed(261209)
    W=[''.join(w) for k in range(2,7) for w in product('ab',repeat=k) if 'a' in w and 'b' in w]
    n=0;t=time.time()
    for m in (2,3):
        for _ in range(15000):
            C=['b'*m]+random.sample(W,random.randint(1,8))
            u=sp(tuple(C));r=phase_ok(C,m);c=phase_ok(C,m,'column')
            assert u==(r or c),(m,C,u,r,c)
            n+=1
    print('PASS',n,'random exact SP/orientation equivalences',time.time()-t)
