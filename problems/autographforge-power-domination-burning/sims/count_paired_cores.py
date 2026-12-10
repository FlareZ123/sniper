from itertools import combinations, permutations

def count(n, min_degree_for_two):
    edges=list(combinations(range(n),2)); index={e:i for i,e in enumerate(edges)}
    maps=[([index[tuple(sorted((p[i],p[j])))] for i,j in edges],p) for p in permutations(range(n))]
    def move(mask,pi):
        return sum(((mask>>j)&1)<<k for j,k in enumerate(pi))
    unseen=set(range(1<<len(edges)))
    rows=[]
    while unseen:
        m=min(unseen)
        orbit={move(m,pi) for pi,p in maps}; unseen.difference_update(orbit)
        ns=[set() for _ in range(n)]
        for k,(i,j) in enumerate(edges):
            if m>>k&1:ns[i].add(j);ns[j].add(i)
        seen={0}; todo=[0]
        while todo:
            for j in ns[todo.pop()]-seen:seen.add(j);todo.append(j)
        if len(seen)!=n or max(map(len,ns))<min_degree_for_two:continue
        aut=[p for pi,p in maps if move(m,pi)==m]
        color_orbits={min(sum(((c>>j)&1)<<p[j] for j in range(n)) for p in aut) for c in range(1<<n)}
        # Independent Burnside count of color orbits.
        fixed=sum(sum(all(((c>>j)&1)==((c>>p[j])&1) for j in range(n)) for c in range(1<<n)) for p in aut)
        assert fixed==len(aut)*len(color_orbits)
        rows.append((m,len(aut),len(color_orbits)))
    return rows

if __name__=='__main__':
    for n in (3,5):
        rows=count(n,n-2)
        print(n, 'eligible cores', len(rows),'colored cores',sum(r[2] for r in rows), 'rows',rows)
        assert (len(rows),sum(r[2] for r in rows))==({3:(2,10),5:(19,326)}[n])
