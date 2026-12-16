"""Independent literal checks for the prime marked-pair obstructions."""
from itertools import product, combinations

WORDS = [
([0,1,2,3,0,4,1,5,6,7,2,4,8,6,3,5,7,8],260),
([0,1,2,3,0,4,1,5,6,7,2,4,8,7,5,3,6,8],260),
([0,1,2,3,0,4,5,2,6,7,4,1,8,3,7,5,6,8],24),
([0,1,2,3,0,4,5,6,2,7,4,1,8,3,5,7,6,8],24),
([0,1,2,3,9,0,4,1,5,6,7,9,2,4,8,6,3,5,7,8],260),
]

def graph(w):
    n=len(w)//2
    pos=[tuple(i for i,v in enumerate(w) if v==k) for k in range(n)]
    A=[set() for _ in range(n)]
    for i,j in combinations(range(n),2):
        a,b=pos[i]; c,d=pos[j]
        if (a<c<b)!=(a<d<b):
            A[i].add(j); A[j].add(i)
    return A

def canonical(w,T):
    n=len(w); out=[]
    for sign in (-1,1):
        for start in range(n):
            names={}; word=[]; mask=0
            for i in range(n):
                v=w[(start+sign*i)%n]; k=names.setdefault(v,len(names))
                word.append(k)
                if T>>v&1: mask|=1<<k
            out.append((tuple(word),mask))
    return min(out)

def check(w,T):
    A=graph(w); n=len(A); V=set(range(n)); checks=0
    for s in range(1,1<<n,2):
        U={i for i in V if s>>i&1}; W=V-U
        if not W: continue
        rows={frozenset(A[i]&W) for i in U}-{frozenset()}
        assert rows
        if min(len(U),len(W))>=2:
            assert len(rows)>=2
            checks+=1
    counts={}
    for c in product(range(3),repeat=n):
        d=sum((sum(c[i]!=c[j] for j in A[i])%2)<<i for i in V)
        counts[d]=counts.get(d,0)+1
    assert sum(counts.values())==3**n and counts.get(T,0)==0
    bad=[(1<<i)|(1<<j) for i,j in combinations(range(n),2)
         if not counts.get((1<<i)|(1<<j),0)]
    rows=[sum(1<<j for j in a) for a in A]
    L=[a^((len(A[i])%2)<<i) for i,a in enumerate(rows)]
    K=[s for s in range(1<<n) if all((a&s).bit_count()%2==0 for a in L)]
    print(n, 'rows',rows,'cuts',checks,'bad pairs',bad,'kernel',K)
    assert T in bad
    if n==9: assert bad==[T]
    return K

if __name__=='__main__':
    kernels=[check(w,T) for w,T in WORDS]
    assert kernels[0]==[0,63,448,511]
    assert kernels[-1]==[0,273,750,1023]
    canon=[canonical(w,T) for w,T in WORDS[:4]]
    assert len(set(canon))==4
    expected=[(2,1),(3,0),(0,3),(1,2)]
    for i,(w,T) in enumerate(WORDS[:4]):
        got=[]
        for v in range(len(w)//2):
            if not (T>>v&1): continue
            a,b=[j for j,x in enumerate(w) if x==v]
            z=w[:a+1]+w[a+1:b][::-1]+w[b:]
            got.append(canon.index(canonical(z,T)))
        assert tuple(got)==expected[i]
    print('PASS 4 nine-chord and one ten-chord direct assignment checks; marked-LC orbit')
