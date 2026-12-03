"""Finite diagnostics: exact maximum assignment, singleton-target relocations,
and exhaustive 1-for-2 checks in the resulting hypergraph matching."""
from random import Random
from itertools import combinations

def maximum(adj):
    owner={}
    def augment(i,seen):
        for p in adj[i]:
            if p in seen:continue
            seen.add(p)
            if p not in owner or augment(owner[p],seen):
                owner[p]=i;return True
        return False
    for i in range(len(adj)):augment(i,set())
    return {i:p for p,i in owner.items()}

def relocate(A,adj,target):
    A=A.copy(); initial=A.copy();moves=0
    while True:
        used=set(A.values());cnt={t:0 for t in set(target.values())}
        for p in used:
            if p in target:cnt[target[p]]+=1
        move=None
        for i,p in A.items():
            if p not in target or cnt[target[p]]!=1:continue
            for q in adj[i]:
                if q in used:continue
                if q not in target or (target[q]!=target[p] and cnt[target[q]]>0):
                    move=(i,q);break
            if move:break
        if move is None:return A,moves
        i,q=move
        assert A[i]==initial[i] and q not in initial.values()
        A[i]=q;moves+=1

def validate(A,adj,targets,source):
    target={p:t for t,B in enumerate(targets) for p in B}
    used=set(A.values());E=set();M=set()
    for i,opts in enumerate(adj):
        for p in opts:
            e=frozenset(source[i]|{p});E.add(e)
            if A.get(i)==p:M.add(e)
    for B in targets:
        e=frozenset(B);E.add(e)
        if not (used&B):M.add(e)
    allused=set();checks=0
    for e in M:
        assert not allused&e;allused.update(e)
    assert all(e&allused for e in E)
    for h in M:
        rem=allused-h;candidates=[f for f in E-M if not f&rem]
        for f,g in combinations(candidates,2):
            assert f&g,(A,adj,targets,h,f,g)
            checks+=1
    return checks

def main():
    rng=Random(320042);moves=checks=0
    for _ in range(12000):
        k=rng.randrange(1,11); nt=rng.randrange(1,8);n=0;targets=[]
        for t in range(nt):
            s=rng.randrange(1,5);targets.append(set(range(n,n+s)));n+=s
        target={p:t for t,B in enumerate(targets) for p in B}
        n+=rng.randrange(0,5)
        density=rng.choice([.08,.15,.25,.4,.7]);adj=[{p for p in range(n) if rng.random()<density} for _ in range(k)]
        for i in range(k):
            if rng.random()<.25:adj[i].add(n);n+=1
        source=[]
        for i in range(k):
            s=rng.randrange(1,4);source.append(set(range(n,n+s)));n+=s
        A=maximum(adj); B,m=relocate(A,adj,target);assert len(A)==len(B)
        checks+=validate(B,adj,targets,source);moves+=m
    print('PASS 12000 finite bipartite core systems;',moves,'relocations;',checks,'candidate pairs')
if __name__=='__main__':main()
