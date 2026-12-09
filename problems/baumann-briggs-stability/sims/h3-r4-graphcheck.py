import itertools
from pathlib import Path
L = Path(__file__).with_name('h3-r4-exceptional.g6').read_text().split()
counts = {}
for g in L:
    counts[ord(g[0])-63] = counts.get(ord(g[0])-63, 0) + 1
def edges(g):
    n = ord(g[0])-63
    return n, sum((((ord(g[1+k//6])-63)>>(5-k%6))&1)<<k for k in range(n*(n-1)//2))
for n in range(1,6):
    ps = sorted(itertools.combinations(range(n),2),key=lambda x:(x[1],x[0]))
    inds = {e:i for i,e in enumerate(ps)}
    perms = [tuple(inds[tuple(sorted((p[i],p[j])))] for i,j in ps) for p in itertools.permutations(range(n))]
    def canon(mask):
        return min(sum(((mask>>j)&1)<<i for i,j in enumerate(perm)) for perm in perms)
    K4 = [sum(1<<inds[e] for e in itertools.combinations(S,2)) for S in itertools.combinations(range(n),4)]
    Ms = [m for m in range(1<<len(ps)) if all(m&k!=k for k in K4)]
    reps = {canon(m) for m in Ms}
    repo = {canon(m) for g in L for k,m in [edges(g)] if k==n}
    assert reps==repo and len(repo)==counts[n]
    def c(m,k):
        E = [e for i,e in enumerate(ps) if m>>i&1]
        return min(sum(a[u]==a[v] for u,v in E) for a in itertools.product(range(k),repeat=n))
    assert max(c(m,2) for m in reps)<=2 and max(c(m,3) for m in reps)==0
    print(n,len(Ms),len(reps),max(c(m,2) for m in reps))
