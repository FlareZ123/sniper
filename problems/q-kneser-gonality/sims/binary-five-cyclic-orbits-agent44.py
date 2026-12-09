from itertools import product

def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&8:a^=11
    return c

def image(s,m):
    a,b,c,d=m
    return frozenset((mul(a,x&7)^mul(b,x>>3))|((mul(c,x&7)^mul(d,x>>3))<<3) for x in s)

def rank(xs):
    b={}
    for x in xs:
        while x:
            i=x.bit_length()-1
            if i in b:x^=b[i]
            else:b[i]=x;break
    return len(b)

mat=[(a,b,c,d) for a,b,c,d in product(range(8),repeat=4) if mul(a,d)!=mul(b,c)]
assert len(mat)==3528
spaces={frozenset([0])}; found=[]
for r in range(1,6):
    spaces={s|frozenset(x^v for x in s) for s in spaces for v in range(1,64) if v not in s}
    if r<2:continue
    unseen=set(spaces); reps=[]
    while unseen:
        s=min(unseen,key=lambda s:tuple(sorted(s)))
        orbit={image(s,m) for m in mat};unseen-=orbit
        v=next(x for x in s if x)
        line={mul(v&7,a)|(mul(v>>3,a)<<3) for a in range(8)}
        if not s<=line:reps.append(s)
    print(r,len(spaces),'orbits',len(reps))
    for s in reps:
        basis=[];span={0}
        for v in sorted(s):
            if v not in span:basis.append(v);span|={v^u for u in span}
        row1=[x&7 for x in basis]+[0]*(5-r);row2=[x>>3 for x in basis]+[0]*(5-r)
        u,v=''.join(map(str,row1)),''.join(map(str,row2))
        found.append((u,v));print(u,v)
assert found==[('10000','01000'),('12000','00100'),('10400','01200'),('12400','00010'),('12000','00120'),('12400','00012')]
C={frozenset([0,a,b,a^b]) for a in range(1,32) for b in range(1,32) if a!=b}
assert len(C)==155
expected=[[[1,2],[1,8],[8,16]],[[1,2],[1,4],[1,6],[1,8],[1,12],[1,16],[2,8],[2,9],[2,12],[2,16],[3,12],[3,13],[3,16],[6,11],[6,16]],[[1,2],[1,8],[1,12],[1,16],[1,24],[8,16]]]
for idx,(u,v) in enumerate([found[2],found[4],found[5]]):
    cols=[int(a)|int(b)<<3 for a,b in zip(u,v)]
    r=sum(bool(x) for x in cols); S={0:0}
    for j,x in enumerate(cols[:r]):S.update({a^x:b^(1<<j) for a,b in list(S.items())})
    assert len(S)==1<<r
    kern=[i<<r for i in range(1<<(5-r))]
    basis=[x for x in product(kern,repeat=5-r) if rank(x)==5-r]
    group=[]
    for m in mat:
        q=[next(iter(image({x},m))) for x in cols[:r]]
        if any(x not in S for x in q):continue
        for ks in product(kern,repeat=r):
            for bs in basis:group.append(tuple(S[x]^y for x,y in zip(q,ks))+bs)
    assert len(group)==[2688,96,56][idx]
    unseen=set(C);reps=[]
    while unseen:
        s=min(unseen,key=lambda s:tuple(sorted(s)))
        orbit={frozenset(sum(((a&c).bit_count()%2)<<j for j,c in enumerate(p)) for a in s) for p in group}
        assert orbit<=C
        unseen-=orbit;reps.append(sorted(s)[1:3])
    print(u,v,'stabilizer',len(group),'constant orbits',reps)
    assert reps==expected[idx]
print("PASS")
