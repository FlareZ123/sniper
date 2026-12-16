"""Independent rooted enumeration by global edge-subset masks (not degree recursion)."""
from itertools import combinations, permutations
from collections import Counter
from pathlib import Path
import sys

def blocks():
    yield (1, (), (0,0), False)
    for n in range(3,8):
        E=list(combinations(range(n),2)); index={e:i for i,e in enumerate(E)}
        full=(1<<len(E))-1
        inc=[sum(1<<j for j,e in enumerate(E) if u in e) for u in range(n)]
        cuts=[sum(1<<j for j,(u,v) in enumerate(E) if ((S>>u)^(S>>v))&1) for S in range(2,1<<n,2)]
        # Every nonempty proper cut or its complement avoids 0. Bridgeless+connected iff every such cut has >=2 edges.
        relabel=[]
        for p in permutations(range(1,n)):
            p=(0,)+p
            relabel.append(tuple(1<<index[tuple(sorted((p[u],p[v])))] for u,v in E))
        seen=set()
        for mask in range(full+1):
            if mask in seen or (mask&inc[0]).bit_count()!=2:continue
            deg=[(mask&i).bit_count() for i in inc]
            if any(d not in (2,3) for d in deg):continue
            if any((mask&i).bit_count()<2 for i in cuts):continue
            chosen=tuple(j for j in range(len(E)) if mask>>j&1)
            # Exact rooted orbit under all permutations fixing 0.
            for row in relabel:seen.add(sum(row[j] for j in chosen))
            edges=tuple(E[j] for j in chosen);ports=tuple(i for i in range(1,n) if deg[i]==2)
            cycle=len(ports)==n-1
            if cycle:
                adj=[[] for _ in range(n)]
                for u,v in edges:adj[u].append(v);adj[v].append(u)
                path=[];prev=0;u=min(adj[0]);
                while u!=0:
                    path.append(u);prev,u=u,next(v for v in adj[u] if v!=prev)
                assert set(path)==set(ports);ports=tuple(path)
            yield n,edges,ports,cycle

def main():
    rows=[line.split() for line in (Path(__file__).parent/'profiles.txt').read_text().splitlines()]
    print(len(rows))
    for r,*A in rows:
        print(r,len(A))
        for a in A: print(a.replace(',',' '))
    B=list(blocks()); counts=Counter((n,len(ports)+1) for n,edges,ports,sym in B if n>1)
    print('types',sorted(counts.items()),'total',len(B),file=sys.stderr)
    B.sort(key=lambda t:(t[0],len(t[2]),t[1]))
    assert len(B)==53 and B[-1][3] and B[-1][0]==7
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 0; hi=int(sys.argv[2]) if len(sys.argv)>2 else len(B)
    print(hi-lo)
    for j in range(lo,hi):
        n,E,ports,sym=B[j];print(j,n,len(ports),len(E),int(sym));print(*(x for e in E for x in e));print(*ports)
if __name__=='__main__':main()
