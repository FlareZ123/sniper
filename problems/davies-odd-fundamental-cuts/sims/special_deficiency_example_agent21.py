import itertools as I,random
R=random.Random(2103)
# Parent 012, all odd m=5. Nonparent high 3,4,5 even m=4.
# Each odd parent's two selected real E ends form a special loop through an even high.
# All 6 loop BCs have unused coordinates 6,7, each of multiplicity 3.
# The remaining real preference edges form one 6-cycle, all interior.
P=[(0,1,2)]+[(i,i+3,y) for i in range(3) for y in (6,7)]

def irreducible(ports):
    n=len(ports); gs=sorted(set(sum((list(p) for p in ports),[]))); allmask=(1<<n)-1
    masks={g:sum(1<<i for i,p in enumerate(ports) if g in p) for g in gs}
    for k in range(4):
        for deleted in I.combinations(gs,k):
            edges=[masks[g] for g in gs if g not in deleted]
            reached=0; best=0
            while reached!=allmask:
                x=(allmask^reached)&-(allmask^reached)
                while True:
                    y=x
                    for e in edges:
                        if x&e: x|=e
                    if x==y:break
                best=max(best,x.bit_count());reached|=x
            if best<n-1:return False
    return True

for attempt in range(100000):
    cycle=list(range(6));R.shuffle(cycle)
    low=[8]*3+[9]*3;R.shuffle(low)
    ports=P+[(a,b,y) for a,b,y in zip(cycle,cycle[1:]+cycle[:1],low)]
    if len(set(map(frozenset,ports)))!=len(ports):continue
    if not irreducible(ports):continue
    print('attempt',attempt,'ports',ports,'cycle',cycle)
    break
else:raise RuntimeError('no example')
# Special loops paths (1,2),(3,4),(5,6), split 1,3 at low6, and 6 at low7.
# At low6 choose 2 distinct repeated labels for the two exceptions; remaining slot free.
for parent in [(1,2,3),(1,1,2),(1,2,1),(1,2,2)]:
    rows=[list(parent)]+[[None,None,None] for _ in range(12)]
    for i,p in enumerate(parent):
        a,b=[c for c in (1,2,3) if c!=p]
        j=2*i+1
        # exception at j for i=0,1, at j+1 for i=2
        mate=b if i<2 else a
        rows[j][:2]=[a,mate]
        rows[j+1][:2]=[b,mate]
    for j in range(7,13):rows[j][:2]=[1,1]
    for y in range(6,10):
        ids=[j for j,p in enumerate(ports) if j and p[2]==y]
        for ls in I.permutations([1,2,3]):
            if any(j in (1,3,6) and l not in rows[j][:2] for j,l in zip(ids,ls)):continue
            for j,l in zip(ids,ls):rows[j][2]=l
            break
        else:raise RuntimeError('repeat failed')
    for g in range(10):
        s=0
        for j,p in enumerate(ports):
            if g in p:s^=rows[j][p.index(g)]
        assert s==0,(g,parent,rows)
    assert [j for j in range(1,13) if rows[j][0]!=rows[j][1]]==[1,3,6]
    print(parent,' '.join(''.join(map(str,r)) for r in rows))
print('deletion tests',sum(__import__('math').comb(10,k) for k in range(4)))
