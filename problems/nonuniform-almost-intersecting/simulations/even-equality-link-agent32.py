"""Check the local graph lemma up to isomorphism (standard library).
Active complements of max degree two are disjoint unions of paths and cycles.
"""
from itertools import combinations

def parts(total, max_degree, start=(1,0)):
    if total==0:
        yield ()
    else:
        for s in range(start[0],total+1):
            for cyc in [0,1]:
                if (s,cyc)<start or cyc and (s<3 or max_degree<2) or not cyc and s>max_degree+1 and max_degree<2:
                    continue
                for tail in parts(total-s,max_degree,(s,cyc)):
                    yield ((s,cyc),)+tail

def check(n):
    checked=good=0
    for t in range(3):
        for partition in parts(n-t,2-t):
            neighbors=[set() for _ in range(n)]
            for x in range(t):
                neighbors[x]=set(range(n))-{x}
                for y in range(t,n): neighbors[y].add(x)
            pos=t
            for s,cyc in partition:
                for i in range(pos,pos+s-1):
                    neighbors[i].add(i+1);neighbors[i+1].add(i)
                if cyc:neighbors[pos].add(pos+s-1);neighbors[pos+s-1].add(pos)
                pos+=s
            edges=[(a,b) for a,b in combinations(range(n),2) if b not in neighbors[a]]
            if not edges:continue
            checked+=1
            criterion=all(len(neighbors[a]|neighbors[b])==2 for a,b in edges)
            expect=(t==2 and all(s==1 for s,c in partition)) or (t==0 and all(s==2 and not c for s,c in partition))
            assert criterion==expect,(n,t,partition,criterion,expect)
            if criterion:good+=1
    return checked,good

if __name__=='__main__':
    total=0
    for n in range(7,31):
        c,g=check(n);total+=c
        print(n,c,g)
    print('total isomorphism types',total)
