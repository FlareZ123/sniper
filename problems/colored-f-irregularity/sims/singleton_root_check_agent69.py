"""Finite diagnostics for the singleton-root extension, not proof premises."""
from itertools import product
from collections import defaultdict, Counter


def rooted_path(m, A, B):
    # root 0; path 1,...,m
    return {(i,i+1) for i in range(1,m)} | {(0,i) for i in A} | {(i,0) for i in B}


def height_hom(vertices, edges, target_size):
    # Check existence of a hom to a directed path via exact integer heights.
    adj=defaultdict(list)
    for a,b in edges:
        adj[a].append((b,1)); adj[b].append((a,-1))
    height={}
    for start in vertices:
        if start in height: continue
        height[start]=0; q=[start]
        for a in q:
            for b,d in adj[a]:
                if b not in height:
                    height[b]=height[a]+d; q.append(b)
                elif height[b]!=height[a]+d: return False
        if max(height[x] for x in q)-min(height[x] for x in q)>=target_size:
            return False
    return True


def is_directed_path(vertices, edges):
    if len(edges)!=len(vertices)-1: return False
    indeg=Counter(v for u,v in edges); outdeg=Counter(u for u,v in edges)
    starts=[v for v in vertices if indeg[v]==0]
    if len(starts)!=1 or any(indeg[v]>1 or outdeg[v]>1 for v in vertices): return False
    succ=dict(edges); visited={starts[0]}; u=starts[0]
    while u in succ:
        u=succ[u]
        if u in visited: return False
        visited.add(u)
    return visited==set(vertices)


def exact_deletion_census():
    patterns=tests=eligible=alternative=0
    for m in range(2,11):
        for z in product(range(3),repeat=m-2):
            A={1}|{i+2 for i,x in enumerate(z) if x==1}
            B={m}|{i+2 for i,x in enumerate(z) if x==2}
            E=rooted_path(m,A,B); patterns+=1
            for u in range(m+1):
                V=set(range(m+1))-{u}; D={(a,b) for a,b in E if a!=u and b!=u}; tests+=1
                if height_hom(V,D,m):
                    eligible+=1; alternative+=u!=0
                    assert is_directed_path(V,D),(m,A,B,u,D)
    print('root-deletion census:',patterns,'patterns,',tests,'deletions,',eligible,'eligible,',alternative,'alternative roots')


def literal_copies(FV,FE,HV,HE):
    # General injective search, deduplicated by both vertex and literal edge set.
    out=defaultdict(set); inc=defaultdict(set)
    for u,v in HE: out[u].add(v); inc[v].add(u)
    order=sorted(FV,key=lambda u: -sum(u in e for e in FE))
    images={}; used=set(); seen=set()
    def walk(k):
        if k==len(order):
            seen.add((tuple(sorted(images.values())),tuple(sorted((images[a],images[b]) for a,b in FE))))
            return
        x=order[k]; cand=set(HV)-used
        for y in images:
            if (x,y) in FE: cand&=inc[images[y]]
            if (y,x) in FE: cand&=out[images[y]]
        for v in sorted(cand):
            images[x]=v; used.add(v); walk(k+1); used.remove(v); del images[x]
    walk(0)
    return seen


def small_literal_census():
    # Two independently shaped path components. Each root extension is
    # identified by its restricted literal path, even for alternative roots.
    cases=total=0
    for m in range(2,6):
        for z in product(range(3),repeat=m-2):
            A={1}|{i+2 for i,x in enumerate(z) if x==1}
            B={m}|{i+2 for i,x in enumerate(z) if x==2}
            FE=rooted_path(m,A,B)
            HV={0}; HE=set(); expected=set(); next_id=1
            for component in range(2):
                levels=[]
                for i in range(m):
                    n=1+(i+component)%2
                    level=list(range(next_id,next_id+n)); next_id+=n; levels.append(level); HV.update(level)
                for i in range(m-1):
                    HE.update((a,b) for a in levels[i] for b in levels[i+1] if (a+b+component)%5!=0)
                HE.update((0,v) for i in A for v in levels[i-1]); HE.update((v,0) for i in B for v in levels[i-1])
                for path in product(*levels):
                    if all((path[i],path[i+1]) in HE for i in range(m-1)):
                        # Enumerate distinct root-attachment signatures for every possible source root.
                        for u in range(m+1):
                            D={(a,b) for a,b in FE if a!=u and b!=u}; V=set(range(m+1))-{u}
                            if not is_directed_path(V,D): continue
                            indeg={b for a,b in D}; start=next(iter(V-indeg)); succ=dict(D); seq=[start]
                            while seq[-1] in succ: seq.append(succ[seq[-1]])
                            f={u:0,**dict(zip(seq,path))}; E=tuple(sorted((f[a],f[b]) for a,b in FE))
                            if all(e in HE for e in E): expected.add((tuple(sorted(f.values())),E))
            actual=literal_copies(set(range(m+1)),FE,HV,HE)
            assert actual==expected,(m,A,B,len(actual),len(expected))
            cases+=1; total+=len(actual)
    print('literal root-signature census:',cases,'hosts,',total,'distinct copies')


def cycle_family(h,t):
    m=h*t-1
    return rooted_path(m,{j*h+1 for j in range(t)},{(j+1)*h-1 for j in range(t)})


def explicit_family_check():
    cases=maps=0
    for h in range(3,10):
        for t in range(2,7):
            m=h*t-1; E=cycle_family(h,t)
            for j in range(t):
                cycle=[0]+list(range(j*h+1,(j+1)*h))
                assert len(cycle)==h
                for s in range(h):
                    f=lambda v:cycle[(v+s)%h]
                    assert all((f(a),f(b)) in E for a,b in E)
                    maps+=1
            for u in range(1,m+1):
                # Another short cycle survives every nonroot deletion.
                assert any(u not in range(j*h+1,(j+1)*h) for j in range(t))
            cases+=1
    print('cyclic family:',cases,'patterns,',maps,'exact rotation endomorphisms')

if __name__=='__main__':
    exact_deletion_census(); small_literal_census(); explicit_family_check()
