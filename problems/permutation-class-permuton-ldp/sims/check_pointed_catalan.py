from itertools import permutations, product
from math import comb
from functools import lru_cache

@lru_cache(None)
def avoids231(p):
    return not any(p[k] < p[i] < p[j] for i in range(len(p)) for j in range(i+1,len(p)) for k in range(j+1,len(p)))
def std(p):
    ranks={x:i for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)
def pointed(p, sign):
    q=std(p[:-1])
    return avoids231(q if sign=='+' else tuple(len(q)-1-x for x in q))
def indecomp(p):
    return not any(max(p[:k])==k-1 for k in range(1,len(p)))
def cat(n): return comb(2*n,n)//(n+1)
def inv(p): return sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def dyck(p):
    if not p: return ''
    k=p.index(len(p)-1)
    return 'U'+dyck(std(p[k+1:]))+'D'+dyck(std(p[:k]))
def height_area(s):
    h=a=0
    for c in s:
        if c=='U': a+=h; h+=1
        else: h-=1
        assert h>=0
    assert h==0
    return a
def insert(p,j): return tuple(x+(x>=j) for x in p)+(j,)
def ds(ps):
    out=(); offset=0
    for p in ps: out+=tuple(x+offset for x in p); offset+=len(p)
    return out

def compositions(n,j):
    if j==1:
        if n>0: yield (n,)
    else:
        for k in range(1,n-j+2):
            for tail in compositions(n-k,j-1): yield (k,)+tail

counts=[0,0,0,0]
indeps={}
for n in range(1,9):
    allp=list(permutations(range(n)))
    av=[p for p in allp if avoids231(p)]
    assert len(av)==cat(n)
    for p in av:
        assert inv(p)==height_area(dyck(p)); counts[0]+=1
    for sign in '+-':
        pts=[p for p in allp if pointed(p,sign)]
        assert len(pts)==n*cat(n-1)
        ip=[p for p in pts if indecomp(p)]
        indeps[n,sign]=ip
        if n>=2: assert len(ip)>=(n-1)*cat(n-2)
        for p in pts:
            for i in range(n): assert pointed(std(p[:i]+p[i+1:]),sign); counts[1]+=1
        for p in av:
            q=p if sign=='+' else tuple(n-1-x for x in p)
            if indecomp(q):
                for j in range(n): assert indecomp(insert(q,j)); counts[2]+=1
for word in ['-','--','-+-','-+--','-+-+-']:
    for n in range(len(word),9):
        seen=set(); expected=0
        for lens in compositions(n,len(word)):
            sets=[indeps[m,s] for m,s in zip(lens,word)]
            for ps in product(*sets):
                p=ds(ps); assert p not in seen; seen.add(p); expected+=1
        assert len(seen)==expected; counts[3]+=expected
print('PASS: Dyck inversion identities, pointed deletion checks, rank-insertion indecomposability, injective direct sums:', counts)
