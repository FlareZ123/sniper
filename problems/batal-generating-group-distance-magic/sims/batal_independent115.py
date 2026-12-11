"""Independent fixed-index census and literal certificates, stdlib only."""
from itertools import product
from collections import Counter
from functools import reduce
from operator import xor

R12 = [int(x, 16) for x in '136 509 491 292 42d 851 4a0 44c a03 908 d6 320'.split()]
R16 = [int(x, 16) for x in '48d8 25a4 8a4a 5305 3261 8592 c415 a823 542a 381c 3162 9285 0f18 4692 a149 48e4'.split()]
R32 = [int(x, 16) for x in '5aac2b72 b133d195 4e399c72 91575eb0 c5e4a60f 879a790d 0dbe3985 46e9c74a e14e70e3 94ade499 3947e29c b269d06d 6f14296e 76831771 78d08faa aa5a4e96 b8562e8e 6a55a56a 7c831759 af808be5 7863d06e eb500ad7 16b3cd98 2f4c62f1 5ea8157a 85eab8a5 93cc32f4 81bfd445 c5556e0b 40bffd02 b1367195 5e298b3a'.split()]
C32 = [(int(r,16),int(c,16)) for r,c in (s.split(':') for s in '''e0000001:024e5b17 64000002:07bedba1 a4000004:0e6e14b2 20000008:073d506b 04000010:0fbedda8 64000020:0482578d 40000040:0ac22194 c4000080:06903970 04000100:00561854 64000200:0828f616 04000400:06f82aa5 c4000800:0ee44cae e0001000:00a866c9 80002000:02692604 04004000:04490d0f 64008000:09091b72 04010000:04821766 64020000:037d81b0 e0040000:054880bb 64080000:053812e0 a4100000:05b66d60 c4200000:0311f379 e0400000:0790f8d4 64800000:07efc716 e1000000:0c688e79 66000000:080e5662 28000000:0bb34184 50000000:06dda2f1'''.split())]
C16 = [(int(r,16),int(c,16)) for r,c in (s.split(':') for s in '''4001:3282 8002:209a 4004:162c 8008:34f0 4010:348c 8020:284f c240:41b 280:1414 c300:1010 4400:81f 8800:86e 5000:2ca7 a000:2a64'''.split())]

def label_sum(row,n):
    return sum(i+1 for i in range(n) if row>>i&1)

def verify(rows,k,degree=None):
    n=len(rows)
    assert all(0<=r<1<<n and not (r>>i&1) and label_sum(r,n)==k for i,r in enumerate(rows))
    assert all((rows[i]>>j&1)==(rows[j]>>i&1) for i in range(n) for j in range(n))
    if degree is not None:
        assert all(r.bit_count()==degree for r in rows)
    reach=1
    while True:
        nxt=reach
        for i,r in enumerate(rows):
            if reach>>i&1: nxt|=r
        if nxt==reach:break
        reach=nxt
    assert reach==(1<<n)-1

def rank(rows,p,n):
    a=[[((r>>j&1)-(rows[0]>>j&1))%p for j in range(n)] for r in rows[1:]]
    k=0
    for j in range(n):
        pivot=next((i for i in range(k,len(a)) if a[i][j]),None)
        if pivot is None:continue
        a[k],a[pivot]=a[pivot],a[k]
        inv=pow(a[k][j],-1,p)
        a[k]=[x*inv%p for x in a[k]]
        for i in range(k+1,len(a)):
            c=a[i][j];a[i]=[(x-c*y)%p for x,y in zip(a[i],a[k])]
        k+=1
    return k

def cert(rows,certificate,pivots):
    ds=[r^rows[0] for r in rows[1:]]
    assert len(certificate)==len(pivots)
    for (r,c),j in zip(certificate,pivots):
        assert 0<=c<1<<len(ds)
        assert reduce(xor,(d for i,d in enumerate(ds) if c>>i&1),0)==r
        assert all((r>>i&1)==(i==j) for i in pivots)

def census(n,p):
    # Fixed row order, not MRV: precompute domains for every possible magic sum.
    opts={}
    for r in range(1<<n): opts.setdefault(label_sum(r,n),[]).append(r)
    counts=Counter(); dims=Counter(); nodes=0
    for k in range(n*(n-1)//2+1):
        options=opts.get(k,[])
        def visit(prefix):
            nonlocal nodes
            nodes+=1
            i=len(prefix)
            if i==n:
                assert all(label_sum(r,n)==k and not (r>>j&1) for j,r in enumerate(prefix))
                assert all((prefix[a]>>b&1)==(prefix[b]>>a&1) for a in range(n) for b in range(n))
                counts[k]+=1;dims[n-rank(prefix,p,n)]+=1
                return
            for r in options:
                if not (r>>i&1) and all((r>>j&1)==(s>>i&1) for j,s in enumerate(prefix)):
                    visit(prefix+[r])
        visit([])
    print(n,p,dict(counts),dict(sorted(dims.items())),nodes)
    return dict(counts),min(dims)

if __name__=='__main__':
    verify(R12,25);verify(R16,51,6);verify(R32,264,16)
    cert(R16,C16,[0,1,2,3,4,5,6,7,8,10,11,12,13])
    cert(R32,C32,list(range(26))+[27,28])
    for rows,dim in [(R12,1),(R16,3),(R32,4)]:
        assert len(rows)-rank(rows,2,len(rows))==dim
    for rows,expected in [(R12,[0,0x555]),(R16,[0,0x3c0,0x5555,0x5695,0xa96a,0xaaaa,0xfc3f,0xffff])]:
        ds=[r^rows[0] for r in rows[1:]]
        assert [x for x in range(1<<len(rows)) if all((x&r).bit_count()%2==0 for r in ds)]==expected
    inv=[int(x,16) for x in '30e cdd 53b b57 cce f84 c1a d32 aad d29 2f6 3fa'.split()]
    for j,c in enumerate(inv):assert reduce(xor,(r for i,r in enumerate(R12) if c>>i&1),0)==1<<j
    assert census(4,2)==({0:1,5:1},3)
    assert census(8,2)==({0:1,9:3,18:7,24:3,27:1},5)
    assert census(9,3)==({0:1,18:12,30:9,36:1},5)
    print('PASS: exact witnesses, author certificates, and complete independent census')
