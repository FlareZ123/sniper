"""Exact enumeration of reduced unsplit four-boundary disks, k additional vertices.
Labels 0..3 boundary, 4..7 corresponding edge centers, 8..7+k extras.
Only standard library. Run python inner_census6.py 3.
"""
from itertools import combinations, permutations, combinations_with_replacement
from collections import Counter, defaultdict
import sys

def edge(a,b): return tuple(sorted((a,b)))

def disk(E, n):
    F=[f for f in combinations(range(n),3) if all(e in E for e in combinations(f,2))]
    if len(F)!=2*n-6: return False
    ec=Counter(e for f in F for e in combinations(f,2))
    if set(ec)!=E or any(ec[e]!=(1 if e in OUT else 2) for e in E): return False
    for v in range(n):
        adj=defaultdict(set)
        for f in F:
            if v in f:
                a,b=[i for i in f if i!=v];adj[a].add(b);adj[b].add(a)
        if not adj or any(len(z) not in (1,2) for z in adj.values()):return False
        if sum(len(z)==1 for z in adj.values())!=(2 if v<4 else 0):return False
        seen={next(iter(adj))};todo=list(seen)
        while todo:
            for x in adj[todo.pop()]-seen:seen.add(x);todo.append(x)
        if len(seen)!=len(adj):return False
    seen={0}
    while True:
        new=seen|{b for a,b in E if a in seen}|{a for a,b in E if b in seen}
        if new==seen:break
        seen=new
    return len(seen)==n and n-len(E)+len(F)==1

OUT={edge(i,(i+1)%4) for i in range(4)}
REFS=((0,1,2,3),(2,1,0,3),(0,3,2,1),(2,3,0,1))
def canonical(E,k):
    keys=[]
    for r in REFS:
        c=tuple(4+next(j for j in range(4) if edge(j,(j+1)%4)==edge(r[i],r[(i+1)%4])) for i in range(4))
        for p in permutations(range(8,8+k)):
            m=r+c+p
            keys.append(tuple(sorted(edge(m[i],m[j]) for i,j in E)))
    return min(keys)

def census(k):
    n=8+k;I=range(4,n); allE=set(combinations(I,2)); byA=[]
    for a in range(k+1):
        graphs=set();raw=0;tested=0
        for at in combinations_with_replacement(range(4),a):
            links=[[4+(i-1)%4]+[8+j for j,x in enumerate(at) if x==i]+[4+i] for i in range(4)]
            ring=[x for L in links for x in L[1:]]
            required={edge(ring[j],ring[(j+1)%len(ring)]) for j in range(len(ring))}
            forbid={edge(x,y) for L in links for j,x in enumerate(L) for y in L[j+2:]}
            B=OUT|{edge(i,x) for i,L in enumerate(links) for x in L}
            optional=sorted(allE-required-forbid)
            # Disk with L=4+a boundary, 4+k total vertices: E=3*(4+k)-(4+a)-3.
            add=1+3*k-2*a
            for Q in combinations(optional,add):
                tested+=1; E=B|required|set(Q)
                deg=Counter(v for e in E for v in e)
                if any(deg[v]<4 for v in I):continue
                if not disk(E,n):continue
                raw+=1;graphs.add(canonical(E,k))
        print('k',k,'attached',a,'tested',tested,'labelled',raw,'orbits',len(graphs),flush=True)
        byA.append(sorted(graphs))
    return byA

def profile(E,k):
    adj=[set() for _ in range(8+k)]
    for a,b in E:adj[a].add(b);adj[b].add(a)
    D=[v for v in range(4,8+k) if len(adj[v])==4]
    K=set(range(8));moves=[]
    while True:
        possible=[(v,next(iter(adj[v]-K))) for v in D if v in K and len(adj[v]-K)==1]
        if not possible:break
        v,w=possible[0];K.add(w);moves.append((v,w))
    return len(K)-8,len(D),tuple(moves)

if __name__=='__main__':
    k=int(sys.argv[1]) if len(sys.argv)>1 else 3
    allG=census(k)
    for a,G in enumerate(allG):
        C=Counter((profile(E,k)[0],profile(E,k)[1]) for E in G)
        print('attachment',a,'(recovered extras,degree4 count):',sorted(C.items()))
    import json
    with open('inner_census6_k%d.json'%k,'w') as f:json.dump(allG,f,separators=(',',':'))
