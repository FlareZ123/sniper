"""Exact finite profile/transversal certificates for K_{2,2,2} and K_{a,1,1,1}, 4<=a<=8."""
from itertools import permutations, combinations
from functools import lru_cache
from random import Random

def profiles(D,k,quotient=False):
    def rec(m,rem,counts):
        if m==1<<k:
            if not any(rem): yield counts
            return
        kmax=min(rem[i] for i in range(k) if (m>>i)&1)
        for t in range(kmax+1):
            yield from rec(m+1,tuple(rem[i]-t*((m>>i)&1) for i in range(k)),counts+(t,))
    maps=[[sum((1<<p[i]) for i in range(k) if (m>>i)&1)-1 for m in range(1,1<<k)] for p in permutations(range(k))] if quotient else []
    for C in rec(1,(D,)*k,()):
        if all(C<=tuple(C[m] for m in mp) for mp in maps):yield C

def lists_from_profile(counts,k):
    L=[[] for _ in range(k)];j=0
    for m,c in enumerate(counts,1):
        for _ in range(c):
            for i in range(k):
                if (m>>i)&1:L[i].append(j)
            j+=1
    return L

def blocks(L,R):
    L,R=set(L),set(R);C=sorted(L&R);A=sorted(L-R);B=sorted(R-L)
    common=tuple(1<<c for c in C)
    for pp in permutations(B):
        yield common+tuple((1<<a)|(1<<b) for a,b in zip(A,pp))

def goodsets222(L):
    for P in blocks(*L[:2]):
        for Q in blocks(*L[2:]):
            for q in permutations(Q):
                if any(a&b for a,b in zip(P,q)): continue
                C=[a|b for a,b in zip(P,q)]
                if any((a&b).bit_count()>=3 for a,b in combinations(C,2)):continue
                yield frozenset(a for a in C if a.bit_count()==4)

def test222(L):
    it=goodsets222(L);first=next(it,None)
    if first is None:return False
    if not first:return True
    remaining={w:None for w in first}
    for S in it:
        for w in list(remaining):
            if w not in S:
                R=remaining[w]
                R=S if R is None else R&S
                if not R:del remaining[w]
                else:remaining[w]=R
        if not remaining:return True
    return False

def goodsets_split(L,rng,limit):
    D=len(L[0]);A,B,C=[list(map(lambda x:1<<x,li)) for li in L];cap=D//3
    for _ in range(limit):
        rng.shuffle(B);rng.shuffle(C)
        if any(a==b or b==c or c==a for a,b,c in zip(A,B,C)):continue
        cols=[a|b|c for a,b,c in zip(A,B,C)]
        if cap<3:
            paircount={};ok=True
            for a,b,c in zip(A,B,C):
                for p in (a|b,a|c,b|c):
                    paircount[p]=paircount.get(p,0)+1
                    if paircount[p]>cap:ok=False;break
                if not ok:break
            if not ok:continue
        yield frozenset(cols)

def hitting(F,k):
    F=sorted(set(F),key=lambda E:(len(E),tuple(sorted(E))))
    if not F:return ()
    if not F[0]:return None
    U=set();n=0
    for E in F:
        if not U&E:
            U.update(E);n+=1
            if n>k:return None
    cov={}
    for i,E in enumerate(F):
        for x in E:cov[x]=cov.get(x,0)|(1<<i)
    allmask=(1<<len(F))-1
    @lru_cache(None)
    def rec(mask,k):
        if not mask:return ()
        if not k:return None
        U=set();n=0;mm=mask
        while mm:
            lsb=mm&-mm;mm-=lsb;E=F[lsb.bit_length()-1]
            if not E&U:
                U.update(E);n+=1
                if n>k:return None
        first=(mask&-mask).bit_length()-1
        if max((v&mask).bit_count() for v in cov.values())*k<mask.bit_count():return None
        xs=sorted(F[first],key=lambda x:((cov[x]&mask).bit_count(),-x),reverse=True)
        for x in xs:
            ret=rec(mask&~cov[x],k-1)
            if ret is not None:return (x,)+ret
        return None
    return rec(allmask,k)

def test_split(L,seed):
    D=len(L[0]);k=D-2;rng=Random(seed);F=[];hit=()
    for E in goodsets_split(L,rng,40000):
        if not set(hit)&E:
            F.append(E);hit=hitting(F,k)
            if hit is None:return len(F)
    raise AssertionError((L,F,hit))

if __name__=='__main__':
    n=0
    for co in profiles(4,4):
        n+=1;assert test222(lists_from_profile(co,4)),co
    assert n==4079
    print('K222:',n,'exact profiles')
    for D,expected in [(6,80),(7,120),(8,175),(9,245),(10,336)]:
        n=0;maxf=0
        for co in profiles(D,3,True):
            n+=1;maxf=max(maxf,test_split(lists_from_profile(co,3),12345+n))
        assert n==expected
        print('D',D,':',n,'exact transversal certificates; max family',maxf)
