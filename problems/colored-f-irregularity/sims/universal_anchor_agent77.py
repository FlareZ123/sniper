"""Finite diagnostics: exact literal embeddings vs anchor-template extensions.
Does not prove asymptotic star-seed irregularity; uses tiny arbitrary seed graphs.
"""
from itertools import combinations
from collections import Counter

class Graph:
    def __init__(self, colors):
        self.colors=list(colors); self.e={}
    def edge(self,u,v,label=1,oriented=False):
        assert u!=v
        self.e[u,v]=label; self.e[v,u]=-label if oriented else label
    def label(self,u,v): return self.e.get((u,v),0)
    def __len__(self): return len(self.colors)

def copysets(F,H):
    n=len(F); candidates=[[v for v in range(len(H)) if H.colors[v]==F.colors[u]] for u in range(n)]
    order=sorted(range(n),key=lambda u:(len(candidates[u]),-sum(F.label(u,v)!=0 for v in range(n))))
    out=set(); mapping={}; used=set()
    def rec(i):
        if i==n:
            edges=tuple(sorted((min(mapping[u],mapping[v]),max(mapping[u],mapping[v]),H.label(min(mapping[u],mapping[v]),max(mapping[u],mapping[v]))) for u in range(n) for v in range(u+1,n) if F.label(u,v)))
            out.add((tuple(sorted(used)),edges)); return
        u=order[i]
        for v in candidates[u]:
            if v in used or any(F.label(u,w) and F.label(u,w)!=H.label(v,z) for w,z in mapping.items()): continue
            mapping[u]=v; used.add(v); rec(i+1); used.remove(v); del mapping[u]
    rec(0); return out

def quotient(F,a,x,y):
    assert F.colors[x]==F.colors[y] and not F.label(x,y)
    slots=[v for v in range(len(F)) if v not in (a,x,y)]
    fibers=[[a],[x,y]]+[[v] for v in slots]
    R=Graph([F.colors[z[0]] for z in fibers])
    for i,fi in enumerate(fibers):
        for j in range(i+1,len(fibers)):
            lab={F.label(u,v) for u in fi for v in fibers[j]}-{0}
            assert len(lab)<=1
            if lab:
                q=lab.pop(); R.e[i,j]=q
                rev={F.label(v,u) for u in fi for v in fibers[j]}-{0}; assert len(rev)==1
                R.e[j,i]=rev.pop()
    return R

def pullback(R,roles,allow=lambda i,j:True):
    H=Graph([R.colors[r] for r in roles])
    for i,r in enumerate(roles):
        for j in range(i+1,len(roles)):
            s=roles[j]
            if R.label(r,s) and allow(i,j): H.e[i,j]=R.label(r,s); H.e[j,i]=R.label(s,r)
    return H

def maximize(F,R):
    for s in range(len(F)-1,1,-1):
        for slots in combinations(range(2,len(R)),len(F)-1-s):
            T=pullback(R,[0]+[1]*s+list(slots)); L=copysets(F,T)
            if L: return s,slots,L
    raise AssertionError('original pair should be feasible')

def run(F,a,x,y,expected):
    R=quotient(F,a,x,y); s,slots,L=maximize(F,R); assert (s,len(L))==expected,(s,len(L),expected)
    b=len(slots); N=2**b; roles=[]; component=[]; blocks={}; centers=[]; leaves=[]
    # Tiny seeds: each component has one center and s or s+1 leaves.
    # Enough to compare copy sets, not intended as irregularity examples.
    for i in range(N):
        centers.append(len(roles)); roles.append(0);component.append(i)
        ls=[]
        for _ in range(s+(i%2)):
            ls.append(len(roles));roles.append(1);component.append(i)
        leaves.append(ls)
    for t,slot in enumerate(slots,1):
        for start in range(0,N,2**t):
            v=len(roles);roles.append(slot);component.append(None);blocks[v]=set(range(start,start+2**t))
    def allow(i,j):
        if i not in blocks and j not in blocks: return component[i]==component[j]
        if i not in blocks: return component[i] in blocks[j]
        if j not in blocks: return component[j] in blocks[i]
        return blocks[i]<=blocks[j] or blocks[j]<=blocks[i]
    H=pullback(R,roles,allow)
    expected_sets=set()
    for i in range(N):
        canonical=[next(v for v,B in blocks.items() if roles[v]==slot and i in B) for slot in slots]
        for ls in combinations(leaves[i],s):
            actual=[centers[i],*ls,*canonical]
            for vertices,edges in L:
                mapped_edges=tuple(sorted((min(actual[u],actual[v]),max(actual[u],actual[v]),H.label(min(actual[u],actual[v]),max(actual[u],actual[v]))) for u,v,_ in edges))
                expected_sets.add((tuple(sorted(actual)),mapped_edges))
    brute=copysets(F,H); assert brute==expected_sets, (len(brute),len(expected_sets))
    deg=Counter(v for vs,_ in brute for v in vs)
    for i in range(N):
        assert deg[centers[i]]==len(L)*len(list(combinations(leaves[i],s)))
    print(f'k={len(F)} s={s} slots={b} lambda={len(L)} host={len(H)} copies={len(brute)} PASS')
    return len(H),len(brute)

def cone_path(n,u=1,oriented=False):
    F=Graph(['red']*u+['blue']*n)
    for a in range(u):
        for j in range(a+1,u+n): F.edge(a,j,1+a,oriented)
    for j in range(u,u+n-1):
        if oriented and (j-u)%2: F.edge(j+1,j,7,True)
        else: F.edge(j,j+1,7,oriented)
    return F

if __name__=='__main__':
    cases=[(cone_path(4),0,1,3,(2,4)),(cone_path(5),0,1,3,(3,6)),(cone_path(4,2),0,2,4,(2,4)),(cone_path(4,1,True),0,1,3,(2,4)),(cone_path(5,1,True),0,1,3,(3,6))]
    n=c=0
    for case in cases:
        a,b=run(*case);n+=a;c+=b
    print(f'{len(cases)} cases, {n} vertices, {c} exact literal copy sets PASS')
