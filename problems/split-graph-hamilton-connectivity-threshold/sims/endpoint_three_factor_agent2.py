"""Independent arithmetic and switch diagnostics; not a substitute for proof."""
from random import Random

def arithmetic():
    for r, W0 in [(4,24),(5,72)]:
        for W in range(W0,W0+r):
            smax=((r-2)*W+r*r-r+2)//r
            assert 2*W-2 >= 3*smax
        A=(r-2)*W0+(r-1)**2+2
        assert (r-2)*r*(W0-2)-r*r*(r-1)-(2*r-6)*A >= 0
        assert r*(r-2)-(2*r-6)*(r-2)>0
    exceptions=[]
    for a in range(16):
        for b in range(8):
            for c in range(6):
                e=a+2*b+3*c; q=a+2*b+2*c
                if e>=15 and q<=10:exceptions.append((a,b,c))
    assert exceptions==[(0,0,5)]

def paths(W,J,E,endpoints,mandatory=()):
    """Operate on a degree-3/degree-2 bipartite factor (J degree 3)."""
    E={j:set(E[j]) for j in J}; mandatory=set(mandatory)
    selected={j:set() for j in J}
    for j in J:
        m={w for v,w in mandatory if v==j}
        selected[j]=m|set(sorted(E[j]-m)[:2-len(m)])
    def components():
        adj={v:set() for v in W+J}
        for j in J:
            for w in selected[j]:adj[j].add(w);adj[w].add(j)
        seen=set(); comps=[]
        for v in W+J:
            if v in seen:continue
            stack=[v]; C=set()
            while stack:
                x=stack.pop()
                if x in C:continue
                C.add(x);stack.extend(adj[x]-C)
            seen |= C; comps.append(C)
        return adj,comps
    def switch(j):
        old=next(w for w in sorted(selected[j]) if (j,w) not in mandatory)
        new=next(iter(E[j]-selected[j]));selected[j].remove(old);selected[j].add(new)
    while True:
        adj,comps=components()
        C=next((C for C in comps if all(len(adj[v])==2 for v in C)),None)
        if C is None:break
        switch(next(j for j in J if j in C))
    adj,comps=components()
    C=next((C for C in comps if set(endpoints)<=C),None)
    if C is not None:
        switch(next(j for j in J if j in C))
    adj,comps=components()
    assert all(len(adj[j])==2 for j in J)
    assert all(len(adj[w])<=2 for w in W)
    assert all(len(adj[w])<=1 for w in endpoints)
    assert all(any(len(adj[v])<2 for v in C) for C in comps)
    assert not any(set(endpoints)<=C for C in comps)
    assert all(w in adj[j] for j,w in mandatory)

def random_diagnostics():
    rng=Random(20261202); tests=0
    for n in range(2,31):
        for _ in range(100):
            J=list(range(n)); W=list(range(n,n+2*n+2));endpoints=tuple(W[:2]); cap={w:1 if w in endpoints else 2 for w in W}; E={}
            for j in J:
                a=rng.sample([w for w in W if cap[w]],3);E[j]=a
                for w in a:cap[w]-=1
            paths(W,J,E,endpoints);tests+=1
            u,v=rng.sample(J,2); dummy=[max(W)+1,max(W)+2]; F={j:set(E[j]) for j in J}
            for j,w in zip((u,v),dummy):F[j].remove(min(F[j]));F[j].add(w)
            paths(W+dummy,J,F,dummy,[(u,dummy[0]),(v,dummy[1])]);tests+=1
    return tests

if __name__=='__main__':
    arithmetic(); print('arithmetic PASS; switch diagnostics:',random_diagnostics(),'PASS')
