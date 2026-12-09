from itertools import combinations
from collections import Counter

def words(counts):
    n=sum(counts)
    arr=[]
    def go():
        if len(arr)==n:
            yield tuple(arr);return
        for x,c in enumerate(counts):
            if c:
                counts[x]-=1;arr.append(x)
                yield from go()
                arr.pop();counts[x]+=1
    yield from go()

def occurrences(w,blocks):
    k=sum(blocks);n=len(w); bonds=set()
    start=0
    for b in blocks:
        bonds.update(range(start,start+b-1));start+=b
    return sum(all(w[j]==i for i,j in enumerate(inds)) and all(inds[i+1]==inds[i]+1 for i in bonds) for inds in combinations(range(n),k))

def compositions(k):
    for mask in range(1<<(k-1)):
        sizes=[1]
        for i in range(k-1):
            if mask>>i&1:sizes.append(1)
            else:sizes[-1]+=1
        yield sizes

checks=0
for k in range(3,6):
    for blocks in compositions(k):
        if len(blocks)<2 or max(blocks)==1:continue
        L=min(blocks);j=blocks.index(L);off=sum(blocks[:j]);A=set(range(off,off+L))
        pool=[];off=0
        for b in blocks:pool+=list(range(off,off+b-1));off+=b
        H=set(pool[:L]);assert len(H)==L
        for m in (2,3) if k<=4 else (2,):
            f=Counter(occurrences(w,blocks) for w in words([m if i in A else 1 for i in range(k)]))
            g=Counter(occurrences(w,blocks) for w in words([m if i in H else 1 for i in range(k)]))
            assert f[m]>0 and max(g)<=1
            assert sum(i*c for i,c in f.items())==sum(i*c for i,c in g.items())
            assert f[0]>g[0] and f[1]<g[1]
            checks+=1
print(f'{checks} distinct-letter proper vincular exact comparisons passed')
