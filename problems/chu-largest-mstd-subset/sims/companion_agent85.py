from itertools import product, combinations
from collections import Counter

def excess(n,holes):
    p=set(range(n))-set(holes)
    return len({a+b for a in p for b in p})-len({a-b for a in p for b in p})

# Tight short-difference matchings, for n>=19 with seven holes.
exceptional=[]
for n in range(19,22):
    for d in range(1,(n-1)//2+1):
        pairs=[(x,x+d) for x in range(n-d) if (x//d)%2==0]
        assert len(set(sum((list(p) for p in pairs),[])))==2*len(pairs)
        assert len(pairs)>=7
        if len(pairs)==7:
            exceptional.append((n,d))
            good=[]
            for holes in product(*pairs):
                s=set(range(n))-set(holes)
                if 0 not in s or n-1 not in s: continue
                if any(a+d in s for a in s): continue
                good.append(holes)
                assert excess(n,holes)<=0
            print(n,d,len(good),'admissible non-MSTD covers')
assert exceptional==[(19,6),(19,7),(20,7),(21,7)]

# Missing difference n-7 forces one hole in each of seven disjoint pairs.
def trunc(a,b):
    return {i+j for i in a for j in b if i+j<=6}
positives=[]
for bits in product((0,1), repeat=5):
    l={0}|{i+1 for i,b in enumerate(bits) if b}
    r={0}|{5-i for i,b in enumerate(bits) if not b}
    score=len(trunc(l,l))+len(trunc(r,r))-2*len(trunc(l,r))
    if score>0:
        positives.append((sorted(set(range(1,7))-l), sorted(set(range(1,7))-r),score))
print('positive fringe patterns:',positives)
assert set((tuple(l),tuple(r),e) for l,r,e in positives)=={
    ((3,4,6),(1,4,5,6),1),((1,4,5,6),(3,4,6),1),
    ((3,5,6),(2,4,5,6),1),((2,4,5,6),(3,5,6),1)}

# Three small sizes: independent direct enumeration by integer bitset convolution.
for n in range(16,19):
    hist=Counter()
    for holes in combinations(range(n),7):
        a=set(range(n))-set(holes)
        b=sum(1<<x for x in a)
        r=sum(1<<(n-1-x) for x in a)
        s=d=0
        for x in a:
            s|=b<<x
            d|=r<<x
        e=s.bit_count()-d.bit_count()
        if e>0: hist[e]+=1
    print(n,dict(hist))
    assert hist=={16:Counter({1:6}),17:Counter({1:10}),18:Counter({1:6,2:2})}[n]
