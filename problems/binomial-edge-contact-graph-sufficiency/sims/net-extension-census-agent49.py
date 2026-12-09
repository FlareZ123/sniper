#!/usr/bin/env python3
"""Exhaustive exact diagnostic for one-vertex net extensions, Agent49."""
from itertools import combinations, permutations
from collections import defaultdict

def graph(bits):
    E={(0,1),(0,2),(1,2),(0,3),(1,4),(2,5)}
    E.update((i,6) for i in range(6) if bits>>i&1)
    G=[set() for _ in range(7)]
    for u,v in E:
        G[u].add(v); G[v].add(u)
    return G

def components(G,U):
    U=set(U); result=[]
    while U:
        C={min(U)}; queue=list(C)
        while queue:
            v=queue.pop()
            for w in (G[v]&U)-C:
                C.add(w); queue.append(w)
        result.append(C); U-=C
    return result

def contacts(G,W):
    cs=components(G,set(range(len(G)))-W)
    ids={v:i for i,C in enumerate(cs) for v in C}
    A={w:{ids[v] for v in G[w]-W} for w in W}
    if any(len(x)!=1 for x in A.values()):return None
    A={w:next(iter(x)) for w,x in A.items()}
    return {w:{v for v in W&G[w] if A[w]!=A[v]} for w in W}

def bipartite(H):
    color={}
    for w in H:
        if w in color:continue
        color[w]=0; queue=[w]
        while queue:
            v=queue.pop()
            for u in H[v]:
                if u in color:
                    if color[u]==color[v]:return False
                else:
                    color[u]=1-color[v];queue.append(u)
    return True

def good(G):
    tests=[]
    for b in range(1<<len(G)):
        H=contacts(G,{i for i in range(len(G)) if b>>i&1})
        tests.append(H is None or bipartite(H))
    return all(tests)

P=list(combinations(range(7),2))
PERMS=list(permutations(range(7)))
def canon(G):
    return min(sum((p[j] in G[p[i]])<<k for k,(i,j) in enumerate(P)) for p in PERMS)
def marked_canon(b):
    return min(sum(1<<p[i] for i in range(3) if b>>i&1)+
               sum(1<<(p[i]+3) for i in range(3) if b>>(i+3)&1)
               for p in permutations(range(3)))

def main():
    classes=defaultdict(list); selected=[]
    for b in range(64):
        G=graph(b)
        a=(b&7).bit_count(); l=(b>>3).bit_count()
        expected=l>=2 or (l==0 and a>0)
        assert good(G)==expected, b
        if expected:
            selected.append(b);classes[canon(G)].append(b)
    reps=sorted({marked_canon(b) for b in selected})
    assert len(selected)==39 and len(classes)==len(reps)==13
    assert reps==[1,3,7,24,25,27,28,29,31,56,57,59,63]
    assert all(len({marked_canon(b) for b in v})==1 for v in classes.values())
    print('PASS 64 extensions, 8192 anchored-set tests, 39 valid labeled extensions, 13 full graph classes')
    print('representatives:',reps)
if __name__=='__main__':main()
