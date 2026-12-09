from itertools import combinations
from collections import Counter

def span(xs):
    s={0}
    for x in xs:
        if x not in s:s|={x^y for y in s}
    return frozenset(s)
def rank(xs):return len(span(xs)).bit_length()-1
def basis(s):
    S={0};b=[]
    for x in sorted(s):
        if x not in S:
            b.append(x);S|={x^y for y in S}
    return b
def subspaces(n,d):
    S={frozenset({0})}
    for _ in range(d):
        S={s|frozenset(x^y for y in s) for s in S for x in range(1,1<<n) if x not in s}
    return S
def tensor(x,v):return sum(v<<(6*i) for i in range(3) if x>>i&1)
def check_family(K):
    piv={}
    for x,sub in enumerate(K,1):
        for v in basis(sub):
            a=tensor(x,v)
            while a:
                i=a.bit_length()-1
                if i in piv:a^=piv[i]
                else:piv[i]=a;break
    def red(a):
        for i in sorted(piv,reverse=True):
            if a>>i&1:a^=piv[i]
        return a
    qdim=18-len(piv)
    if qdim<4:return False
    bad=set()
    for x,sub in enumerate(K,1):
        im=[red(tensor(x,v)) for v in range(64)]
        if {v for v in range(64) if im[v]==0}!=sub:return False
        bad|=set(im)-{0}
    if qdim==4:return True
    coords=[i for i in range(18) if i not in piv]
    allowed={sum(1<<coords[i] for i in range(qdim) if a>>i&1) for a in range(1,1<<qdim)}-bad
    def rec(S,depth,start):
        if depth==0:return True
        for a in sorted(allowed):
            if a<start or a in S:continue
            new={a^x for x in S}
            if new<=allowed and rec(S|new,depth-1,a+1):return True
        return False
    return rec({0},qdim-4,1)

C=[u|((((u&3) if (u&12).bit_count()%2 else 0))<<4) for u in range(16)]
DIFF={x^y for x in C for y in C if x!=y}
KS=sorted({frozenset({0,a,b,a^b}) for a,b in combinations(range(1,64),2) if not {a,b,a^b}&DIFF},key=lambda s:tuple(sorted(s)))
assert len(KS)==24
K0=frozenset({0,16,32,48});A=KS.index(K0)
tri={(a,b):[c for c in range(len(KS)) if c!=a and c!=b and KS[a]&KS[c]==KS[a]&KS[b]==KS[b]&KS[c]] for a in range(len(KS)) for b in range(len(KS)) if a!=b}
FAM=[]
for b in range(len(KS)):
    if b==A:continue
    for c in tri[A,b]:
        if c<=b:continue
        for d in range(b+1,len(KS)):
            if d in (A,c):continue
            for e in tri[A,d]:
                if e<=d or e in (b,c):continue
                for f in tri[b,d]:
                    if f<=d or f in (A,c,e) or f not in tri[c,e]:continue
                    for g in tri[c,d]:
                        if g<=d or g in (A,b,e,f) or g not in tri[b,e] or g not in tri[A,f]:continue
                        K=[KS[i] for i in (A,b,c,d,e,f,g)]
                        if set.intersection(*(set(k) for k in K))!={0}:continue
                        if check_family(K):FAM.append(K)
assert len(FAM)==49
UNIONS={frozenset.union(*K) for K in FAM}
assert len(UNIONS)==15 and all(len(U)==16 for U in UNIONS)
assert all((v&12).bit_count()%2==0 for U in UNIONS for v in U)
print('families',len(FAM),'unions',len(UNIONS))
W=lambda v:(v&3)|((v>>2&1)<<2)|((v>>4)<<3)
Wfam=[[frozenset(W(v) for v in K) for K in fam] for fam in FAM]
W0=span([1,2,4]);W1=span([9,18,4]);p=4
assert all(not ((frozenset.union(*K)-{0})&(W0|W1)) for K in Wfam)
SUB={d:subspaces(5,d) for d in (3,4,5)}
assert [len(SUB[d]) for d in (3,4,5)]==[155,31,1]
def ann(l,x):return (l&x).bit_count()%2==0
stats=Counter()
assert all(rank(frozenset.union(*K))==5 for K in Wfam)
for K in Wfam:
    disj={B for S in SUB.values() for B in S if all(len(B&k)==1 for k in K)}
    assert disj=={W0,W1}
    for l in range(32):
        cand={B for S in SUB.values() for B in S if all(ann(l,v) for v in B) and all(len(B&k)==(2 if all(ann(l,v) for v in k) else 1) for k in K)}
        for B in cand:
            assert p in B and B==span((B&W0)|(B&W1))
            stats[(l==0,sum(all(ann(l,v) for v in k) for k in K),rank(B),rank(B&W0),rank(B&W1))]+=1
        if l==0:
            assert len(cand)==6 and all(sorted([rank(B&W0),rank(B&W1)])==[2,3] for B in cand)
        elif not ann(l,p):assert not cand
        elif all(ann(l,v) for v in W0):assert cand=={W0}
        elif all(ann(l,v) for v in W1):assert cand=={W1}
        else:
            expect=span({v for v in W0|W1 if ann(l,v)})
            assert cand=={expect} and rank(expect)==3
    r1=[v for v in range(1,32) if sum(v in k for k in K)==3]
    r2=[v for v in range(1,32) if sum(v in k for k in K)==1]
    J=span(r1)
    assert len(r1)==3 and len(r2)==12 and len(J)==4 and J in K
    assert all(len(k&J)==2 for k in K if k!=J)
    q=lambda a:min(a^j for j in J)
    cs=[next(iter(set(q(x) for x in k)-{0})) for k in K if k!=J]
    assert len(set(cs))==6
print('geometry keys',len(stats))
for k,v in sorted(stats.items()):print(k,v)
print('all structural assertions passed')
