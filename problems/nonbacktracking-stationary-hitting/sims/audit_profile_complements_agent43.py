"""Brute-force small-order check of the profile complement-orbit generator."""
from itertools import combinations, permutations, product
import cap21_profiles109 as profile

generate=profile.complement_graphs

def canonical(edges,n,colors):
    groups={}
    for i,c in enumerate(colors):groups.setdefault(c,[]).append(i)
    ordered=[groups[c] for c in sorted(groups)]
    best=None
    for blocks in product(*(permutations(g) for g in ordered)):
        order=[v for block in blocks for v in block]
        new={old:i for i,old in enumerate(order)}
        sig=tuple(sorted((min(new[u],new[v]),max(new[u],new[v])) for u,v in edges))
        if best is None or sig<best:best=sig
    return best

def brute(n,degree,colors):
    es=list(combinations(range(n),2));orbits=set()
    for mask in range(1<<len(es)):
        d=[0]*n;g=[]
        for i,(u,v) in enumerate(es):
            if (mask>>i)&1:
                d[u]+=1;d[v]+=1;g.append((u,v))
        if tuple(d)==tuple(degree):
            orbits.add(canonical(g,n,colors))
    return orbits

def main():
    cases=[
      (5,(2,2,2,2,2),((0,0),)*5),
      (6,(2,2,2,2,2,2),((0,0),)*6),
      (6,(2,2,2,2,2,2),((0,0),(0,0),(1,0),(1,0),(2,0),(2,0))),
      (6,(3,3,2,2,2,2),((0,0),(0,0),(1,0),(1,0),(1,0),(1,0))),
      (6,(2,2,2,2,1,1),((0,0),(0,0),(0,0),(0,0),(1,0),(1,0))),
      (6,(3,2,2,2,2,1),((0,0),(1,0),(1,0),(1,0),(1,0),(2,0))),
    ]
    reports=[]
    for n,d,c in cases:
        expected=brute(n,d,c)
        got={canonical(es,n,c) for es in generate(tuple(d),tuple(c))}
        assert got==expected,(n,d,c,len(expected),len(got),expected-got,got-expected)
        reports.append((n,d,len(expected)))
    print("PROFILE_COMPLEMENT_ORBITS",reports,"PASS",flush=True)

if __name__=="__main__":main()
