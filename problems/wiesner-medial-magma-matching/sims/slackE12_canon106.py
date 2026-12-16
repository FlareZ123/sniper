import sys
from itertools import permutations, product
from collections import defaultdict, Counter
seen=set();ct=Counter()
for l in sys.stdin:
    v=list(map(int,l.split()))
    assert len(v)==100
    H,K,ph,pk,dh,dk,shared=[v[1+7*i:8+7*i] for i in range(7)]
    cs,g=v[50],v[51:];grp=defaultdict(list)
    for i in range(1,7):grp[(H[i],K[i],dh[i],dk[i],shared[i])].append(i)
    def perms():
        for blocks in product(*(permutations(x) for x in grp.values())):
            p=list(range(7))
            for xs,ys in zip(grp.values(),blocks):
                for i,j in zip(xs,ys):p[i]=j
            yield p
    def key(p):
        inv=[p.index(i) for i in range(7)]
        return tuple(inv[ph[p[i]]] for i in range(7))+tuple(inv[pk[p[i]]] for i in range(7))+tuple(g[p[i]*7+p[j]] for i in range(7) for j in range(7))
    c=min(map(key,perms()));k=tuple(H+K+dh+dk+shared+[cs])+c
    if k in seen:continue
    seen.add(k);ct[v[0]]+=1
    print(*([v[0]]+H+K+list(c[:14])+dh+dk+shared+[cs]+list(c[14:])))
print('canonical',len(seen),dict(ct),file=sys.stderr)
