"""Agent59: exact crosscut projection and induced-block extension. Python 3, stdlib.
Requires nci_substitution_agent59.py (first checkpoint).
"""
from functools import lru_cache
from collections import Counter
from nci_substitution_agent59 import chi, columns, replay, bfs, inverse, free_word

TOP=-1

@lru_cache(None)
def complexes(n):
    if n==0: return (frozenset({0}),)
    prev=complexes(n-1); v=1<<(n-1)
    return tuple([*prev,*(D|frozenset(a|v for a in H) for D in prev for H in prev if H<=D)])

@lru_cache(None)
def word(K):
    w=bfs(K)
    assert w is not None, K
    replay(K,w)
    return tuple(w)

def block_word(K,mask):
    A=frozenset(a for a in K if a&mask==a)
    B=frozenset(b for b in K if not b&mask)
    links={b:frozenset(a for a in A if a|b in K) for b in B if b}
    if not all(chi(L)==1 for L in links.values()):return None
    assert chi(A)==chi(K)
    wA=word(A);out=list(wA); expected=len(wA)
    for b,d in free_word(B):
        w=word(links[b]);cross=[(a|b,e) for a,e in w]
        assert all(a!=TOP for a,e in w)
        out.extend(inverse(cross)+[(b,1)] if d==1 else [(b,-1)]+cross)
        expected+=1+len(w)
    assert len(out)==expected
    signed=lambda w,K:all(d*(1-chi(K) if a==TOP else (-1)**(a.bit_count()+1))>0 for a,d in w)
    optimal=signed(wA,A) and all(signed(word(L),L) for L in links.values())
    replay(K,out,polarity=optimal)
    if optimal:assert len(out)==len(K)-1+abs(1-chi(K))
    return optimal,len(out)

def meet_lattices(n):
    U=(1<<n)-1
    for m in range(1<<(U-1)):
        C=[0,U]+[i for i in range(1,U) if m>>(i-1)&1]
        S=set(C)
        if all(a&b in S for i,a in enumerate(C) for b in C[:i]):yield sorted(C,key=lambda a:(a.bit_count(),a))

def mobius(C):
    mu={0:1}
    for x in C[1:]:mu[x]=-sum(v for y,v in mu.items() if y&x==y)
    return mu

def crosscut(C):
    U=C[-1];mu=mobius(C)
    if mu[U]!=0 or any(mu[x]==0 for x in C[1:-1]):return None
    atoms=[a for a in C[1:] if not any(b and b!=a and a&b==b for b in C)]
    def join(s):
        union=0
        for i,a in enumerate(atoms):
            if s>>i&1:union|=a
        return next(x for x in C if x&union==union)
    joins={s:join(s) for s in range(1<<len(atoms))}
    coeff=Counter()
    for s,x in joins.items():coeff[x]+=(-1)**s.bit_count()
    assert all(coeff[x]==mu[x] for x in C)
    K=frozenset(s for s,x in joins.items() if x!=U)
    assert chi(K)==1
    A={x:sum(1<<i for i,a in enumerate(atoms) if a&x==a) for x in C[:-1]}
    assert all(joins[A[x]]==x for x in A)
    w=word(K); rows=C[1:];state=0
    for s,d in w:
        x=joins[s];assert x!=0 and x!=U and mu[x]
        col=sum(1<<i for i,y in enumerate(rows) if x&y==x)
        assert all((s&A[y]==s)==(x&y==x) for y in rows[:-1])
        assert (state&col)==(0 if d==1 else col)
        state^=col
    assert state==(1<<len(rows))-1
    return len(K),len(w), joins[(1<<len(atoms))-1]!=U

def lift_internal_zero(C):
    mu=mobius(C);zeros=[x for x in C[1:] if not mu[x]]
    if len(zeros)!=1:return None
    z=zeros[0];I=[x for x in C if x&z==x];outside=[x for x in C if x&z!=x]
    if not outside:return None
    assert all(mu[x] for x in outside)
    atoms=[a for a in I[1:] if not any(b and b!=a and a&b==b for b in I)]
    def join(s):
        u=0
        for i,a in enumerate(atoms):
            if s>>i&1:u|=a
        return next(x for x in I if x&u==u)
    joins={s:join(s) for s in range(1<<len(atoms))}
    K=frozenset(s for s,x in joins.items() if x!=z)
    assert chi(K)==1
    w=[(joins[s],d) for s,d in word(K)]
    rows=C[1:];bit={x:1<<i for i,x in enumerate(rows)}
    cols={x:sum(bit[y] for y in rows if y&x==x) for x in rows if mu[x]}
    state=0;length=0
    def move(x,d):
        nonlocal state,length
        M=cols[x];assert state&M==(0 if d==1 else M)
        state^=M;length+=1
    def set_single(x,value):
        assert x in outside
        old=bool(state&bit[x]);before=state
        if old==value:return
        upp=[y for y in outside if y!=x and x&y==x]
        for y in upp:set_single(y,old)
        move(x,1 if value else -1)
        for y in upp:set_single(y,bool(before&bit[y]))
        assert state==before^bit[x]
    for x,d in w:
        for y in outside:
            if y&x==x:set_single(y,d==-1)
        move(x,d)
    for y in outside:set_single(y,True)
    assert state==(1<<len(rows))-1
    return length

def main():
    counts=Counter(); maxlen=0
    for n in range(1,6):
        for K in complexes(n):
            if not all(1<<i in K for i in range(n)):continue
            counts['complexes']+=1
            for mask in range(1,(1<<n)-1):
                b=block_word(K,mask)
                if b is not None:
                    counts['block wins']+=1;counts['optimal']+=b[0];maxlen=max(maxlen,b[1])
                    if mask.bit_count()==n-1:counts['vertex additions']+=1
    print(dict(counts),'max word',maxlen,flush=True)
    C=Counter(); maxlen=0; maxinternal=0
    for n in range(1,5):
        for F in meet_lattices(n):
            C['lattices']+=1
            result=crosscut(F);internal=lift_internal_zero(F)
            if internal is not None:
                C['internal-zero lifts']+=1;maxinternal=max(maxinternal,internal)
            if result:
                C['projections']+=1;C['non-atom-generated top']+=result[2];maxlen=max(maxlen,result[1])
    print(dict(C),'max crosscut word',maxlen,'max internal-zero word',maxinternal,flush=True)
if __name__=='__main__':main()
