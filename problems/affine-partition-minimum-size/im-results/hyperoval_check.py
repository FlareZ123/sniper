from itertools import product

def verify(q, modulus):
    def mul(a,b):
        x=0
        while b:
            if b&1:x^=a
            a<<=1
            if a&q:a^=modulus
            b>>=1
        return x
    def power(a,b):
        x=1
        while b:
            if b&1:x=mul(x,a)
            a=mul(a,a);b>>=1
        return x
    def trace(a):
        t=0
        for _ in range(q.bit_length()-1):t^=a;a=mul(a,a)
        assert t in (0,1)
        return t
    B=[a for a in range(q) if trace(a)==0]
    c=next(a for a in range(q) if trace(a)==1)
    lines=[]
    H=set()
    for a in range(q):
        u=a if q==2 else mul(c,mul(a,a)) if q==4 else power(a,q-2) if a else 0
        P=[(x,mul(a,x)^mul(a,a)) for x in range(q)]
        H.update(P)
        for b in B:lines.append(frozenset((x,y,mul(u,x)^b) for x,y in P))
    H.update((0,y) for y in range(q))
    for b in B:lines.append(frozenset((0,y,c^b) for y in range(q)))
    for x,y in product(range(q),repeat=2):
        if (x,y) not in H:lines.append(frozenset((x,y,z) for z in range(q)))
    assert len(lines)==q*q
    assert len(set.union(*map(set,lines)))==q**3
    assert sum(map(len,lines))==q**3
    anchors=sum(len({(x,y) for x,y,z in L})==1 for L in lines)
    assert anchors==q*(q-1)//2
    normals=[v for v in product(range(q),repeat=3) if any(v) and next(a for a in v if a)==1]
    for v in normals:
        for b in range(q):
            plane=frozenset(p for p in product(range(q),repeat=3) if mul(v[0],p[0])^mul(v[1],p[1])^mul(v[2],p[2])==b)
            assert len(plane)==q*q
            assert sum(L<=plane for L in lines)<q, (q,v,b)
    print(q, 'lines',len(lines),'anchors',anchors,'planes tested',len(normals)*q,'PASS')
for q,mod in [(2,0b11),(4,0b111),(8,0b1011)]:verify(q,mod)
