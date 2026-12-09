"""Core-state reduction and exact upper-minimal forcing checks (Python 3.10+)."""
from itertools import combinations, product
from functools import lru_cache
from random import Random
from psd_edge_wings_agent3 import adjacency, wings, vertices, components, closure

# Wing state is a nonempty mask on (b,p,q). Normal states 1,2,4 are
# bidirectional, u->v, v->u; 6 is an unconditional shortcut.
# States 3,5,7 activate one or both core endpoints and are bidirectional.
def normalized(n, edges, seed):
    core = seed & ((1<<n)-1)
    modes = []
    for i,(u,v) in enumerate(edges):
        s = (seed >> (n+3*i)) & 7
        if not s:
            return None
        if s & 1:
            if s & 2: core |= 1<<u
            if s & 4: core |= 1<<v
            s = 1
        modes.append(s)
    return core, tuple(modes)


def reduced_closure(n, edges, core, modes):
    a = adjacency(n,edges)
    full = (1<<n)-1
    arc=[0]*n
    shortcut=[]
    for (u,v),s in zip(edges,modes):
        if s==6:
            shortcut.append((u,v))
        else:
            if s in (1,2):arc[u]|=1<<v
            if s in (1,4):arc[v]|=1<<u
    while True:
        changed = core
        # First saturate the unconditional shortcuts.
        while True:
            more=core
            for u,v in shortcut:
                if core & ((1<<u)|(1<<v)):
                    more|=(1<<u)|(1<<v)
            if more==core:break
            core=more
        add=0
        for c in components(a,full^core):
            for u in vertices(core):
                w=a[u]&c
                if w and not w&(w-1) and w&arc[u]:add|=w
        core|=add
        if core==changed:return core


def encode(n, core, modes):
    return core | sum(s<<(n+3*i) for i,s in enumerate(modes))


def reduced_minimal(n,edges,core,modes):
    full=(1<<n)-1
    if reduced_closure(n,edges,core,modes)!=full:return False
    for u in vertices(core):
        if reduced_closure(n,edges,core^(1<<u),modes)==full:return False
    for j,s in enumerate(modes):
        if s==6:
            for t in (2,4):
                if reduced_closure(n,edges,core,modes[:j]+(t,)+modes[j+1:])==full:return False
    return True


def alpha(a):
    best=0
    for s in range(1<<len(a)):
        if s.bit_count()>best and all(not a[v]&s for v in vertices(s)):
            best=s.bit_count()
    return best


def upper_bound(n,edges):
    a=adjacency(n,edges)
    return len(edges)+n-sum(c.bit_count()>1 for c in components(a,(1<<n)-1))


def exact(n,edges):
    a=wings(n,edges)
    full=(1<<len(a))-1
    corefull=(1<<n)-1
    @lru_cache(None)
    def cl(s):return closure(a,s)
    best=0; normals=0; checks=0; minimal=0
    for s in range(full+1):
        state=normalized(n,edges,s)
        if state is None:
            assert cl(s)!=full
            continue
        core,modes=state
        r=reduced_closure(n,edges,core,modes)
        assert cl(s)&corefull==r,(n,edges,s,r,cl(s)&corefull)
        assert (cl(s)==full)==(r==corefull)
        checks+=1
        if r!=corefull or any(cl(s^(1<<u))==full for u in vertices(s)):continue
        minimal+=1
        best=max(best,s.bit_count())
        normal=encode(n,core,modes)
        assert normal.bit_count()==s.bit_count(),(n,edges,s,normal)
        assert cl(normal)==full and all(cl(normal^(1<<u))!=full for u in vertices(normal))
        assert reduced_minimal(n,edges,core,modes)
        normals+=1
    assert best<=upper_bound(n,edges)
    a0=adjacency(n,edges)
    cc=sum(1 for _ in components(a0,corefull))
    if len(edges)==n-cc:
        assert best==len(edges)+alpha(a0),(n,edges,best,len(edges)+alpha(a0))
    return checks,minimal,normals,best


def replay():
    total=mins=norms=cores=0
    for n in range(1,5):
        es=list(combinations(range(n),2))
        for m in range(min(3,len(es))+1):
            for e in combinations(es,m):
                c,z,t,b=exact(n,e);total+=c;mins+=z;norms+=t;cores+=1
    rng=Random(16890346)
    random_checks=0
    for _ in range(250):
        n=rng.randrange(5,15)
        es=[e for e in combinations(range(n),2) if rng.random()<.25]
        a=wings(n,es)
        full=(1<<len(a))-1
        corefull=(1<<n)-1
        for _ in range(80):
            s=encode(n,rng.randrange(1<<n),tuple(rng.randrange(1,8) for e in es))
            core,modes=normalized(n,es,s)
            r=reduced_closure(n,es,core,modes)
            assert closure(a,s)&corefull==r
            assert (closure(a,s)==full)==(r==corefull)
            random_checks+=1
    print('PASS:',cores,'exact cores;',total,'core closure checks;',mins,'minimal forcing sets;',norms,'normal forms;',random_checks,'random core reductions')

if __name__=='__main__':replay()
