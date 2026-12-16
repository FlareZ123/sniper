#!/usr/bin/env python3
"""Exact prefix transports through common and Cartesian marker pads."""
from collections import Counter, defaultdict
from itertools import product
import random
from forest_prefix76 import guillotine,prefix_free,sp

def suffix_free(xs):return prefix_free([x[::-1] for x in xs])
def parse(w,S):
    p=[i for i,c in enumerate(w) if c not in S]
    return w[:p[0]],tuple(w[i] for i in p),tuple(w[i+1:j] for i,j in zip(p,p[1:])),w[p[-1]+1:]
def core(t,g):return t[0]+''.join(x+y for x,y in zip(g,t[1:]))
def split_short(t,g,long):
    bad=[i for i,v in enumerate(g) if not long(v)]
    assert bad
    i,j=min(bad),max(bad)+1
    return i,j,core(t[i:j+1],g[i:j])
def normalizer(Ls,Rs):
    """Normalize R z L to R reverse(L) z, extend partial bijection by closing chains."""
    Ls=tuple(sorted(Ls));Rs=tuple(sorted(Rs))
    assert suffix_free(Ls) and prefix_free(Rs)
    def decode(g):
        for R,L in product(Rs,Ls):
            if len(g)>=len(R)+len(L) and g.startswith(R) and g.endswith(L):
                return R,g[len(R):len(g)-len(L)],L
        return None
    tags={R+L[::-1]:(R,L) for R,L in product(Rs,Ls)}
    assert len(tags)==len(Ls)*len(Rs) and prefix_free(tags)
    def inv(g):
        for p,(R,L) in tags.items():
            if g.startswith(p):return R+g[len(p):]+L
        return None
    def phi(g):
        dec=decode(g)
        if dec is not None:
            R,z,L=dec;return R+L[::-1]+z
        seen={g};v=g
        while (q:=inv(v)) is not None:
            assert q not in seen;seen.add(q);v=q
        return v
    return decode,phi,tags

def rank_condition(groups,S):
    """For each skeleton prefix, shorter group's least rank reaches first extra short gap.
    Caller uses last-short trimming; hence every longer skeleton ends with another short.
    Sufficient weaker condition: least rank >= entire longer skeleton rank.
    """
    for s,rows in groups.items():
        for t in groups:
            if s!=t and t.startswith(s):
                if min(sum(c not in S for c in w) for w,*_ in rows)<sum(c not in S for c in t):return False
    return True

def product_transport(C,S,T,Ls,Rs):
    C=set(C);S=set(S);T=set(T);Ls=set(Ls);Rs=set(Rs)
    assert Ls and Rs and S<=C and S.isdisjoint(T)
    decode,phi,tags=normalizer(Ls,Rs)
    base={L+t+R for L,t,R in product(Ls,T,Rs)}
    assert base<=C
    out={s:s for s in S};out.update({L+t+R:t+R+L[::-1] for L,t,R in product(Ls,T,Rs)})
    groups=defaultdict(list)
    for w in sorted(C-S-base):
        A,t,g,B=parse(w,S);assert len(t)>=2
        assert all(L.endswith(A) for L in Ls) and all(R.startswith(B) for R in Rs)
        i,j,s=split_short(t,g,decode)
        X=tuple((g[k],t[k]) for k in range(i-1,-1,-1))
        Y=tuple((g[k],t[k+1]) for k in range(j,len(g)))
        groups[s].append((w,X,Y,A+B))
    if not rank_condition(groups,S):raise ValueError('rank/skeleton condition')
    for s,rows in groups.items():
        _,t,g,_=parse(s,S);p=core(t,tuple(phi(x) for x in g))
        for (w,X,Y,ext),Z in zip(rows,guillotine([(r[1],r[2]) for r in rows])):
            out[w]=p+''.join(phi(x)+v for x,v in Z)+ext
    assert set(out)==C and prefix_free(out.values())
    assert all(Counter(w)==Counter(v) for w,v in out.items())
    return out

def single_transport(C,S,T,L,R,mode='uniform'):
    C=set(C);S=set(S);T=set(T);assert S<=C
    decode,phi,tags=normalizer({L},{R});tag=R+L[::-1];pL=tag[::-1]
    base={L+t+R for t in T};assert base<=C
    out={s:s for s in S};out.update({L+t+R:t+tag for t in T})
    groups=defaultdict(list)
    for w in sorted(C-S-base):
        A,t,g,B=parse(w,S);assert len(t)>=2
        assert A.endswith(L) or L.endswith(A)
        assert B.startswith(R) or R.startswith(B)
        EA=A[:-len(L)] if len(A)>len(L) and L else A if not L else ''
        EB=B[len(R):] if len(B)>len(R) else ''
        ext=A[len(EA):]+B[:len(B)-len(EB)]
        i,j,s=split_short(t,g,decode)
        X=''.join(decode(g[k])[1][::-1]+t[k] for k in range(i-1,-1,-1))+EA[::-1]
        Y=''.join(decode(g[k])[1]+t[k+1] for k in range(j,len(g)))+EB
        def insert(z,p):return p+''.join(c+(p if c in T else '') for c in z)
        if mode=='antichain':X=insert(X,pL)[len(pL):];Y=insert(Y,tag)[len(tag):]
        if mode=='guard':assert A.endswith(L) and B.startswith(R)
        groups[s].append((w,tuple(X),tuple(Y),ext))
    if mode=='uniform':assert len({sum(c in T for c in w) for w in C-S-base})<=1
    elif mode=='antichain':
        if not prefix_free(groups):raise ValueError('skeleton antichain')
    elif mode=='guard':
        if not rank_condition(groups,S):raise ValueError('rank/skeleton condition')
    else:raise ValueError(mode)
    for s,rows in groups.items():
        _,t,g,_=parse(s,S);p=core(t,tuple(phi(x) for x in g))
        for (w,X,Y,ext),Z in zip(rows,guillotine([(r[1],r[2]) for r in rows])):
            z=''.join(Z)
            if mode=='uniform':
                r='';i=0
                for j,c in enumerate(z):
                    if c in T:r+=tag+z[i:j+1];i=j+1
                out[w]=p+r+z[i:]+ext
            elif mode=='antichain':out[w]=p+z+ext
            else:
                assert Counter(ext)==Counter(tag)
                out[w]=p+insert(z,tag)
    assert set(out)==C and prefix_free(out.values())
    assert all(Counter(w)==Counter(v) for w,v in out.items())
    return out

def diagnostic():
    rng=random.Random(76121446);S=set('ab');T=set('tu');F=['','a','b','aa','ab','ba','bb','aba','bab'];counts=Counter()
    for Ls,Rs in [({'ab'},{'ba'}),({'ab','bb'},{'a','ba'}),({''},{'ab','b'}),({'a','ab'},{''})]:
        dec,phi,tags=normalizer(Ls,Rs)
        for k in range(8):
            W=[''.join(w) for w in product('ab',repeat=k)];P=[phi(w) for w in W]
            assert set(P)==set(W) and all(Counter(w)==Counter(v) and bool(dec(w))==any(v.startswith(p) for p in tags) for w,v in zip(W,P));counts['normalization']+=len(W)
    for trial in range(12000):
        L,R=rng.choice(F),rng.choice(F)
        if not (L or R):continue
        base={L+t+R for t in T};C=S|base
        mode=('uniform','antichain','guard')[trial%3];d=rng.randint(2,7)
        for _ in range(rng.randint(1,7)):
            k=d if mode=='uniform' else rng.randint(2,7)
            t=rng.choices(sorted(T),k=k)
            g=[R+rng.choice(F)+L if rng.random()<.45 else rng.choice(F) for i in range(k-1)]
            if mode=='guard' or rng.random()<.5:A=rng.choice(F)+L
            else:A=L[rng.randrange(len(L)+1):]
            if mode=='guard' or rng.random()<.5:B=R+rng.choice(F)
            else:B=R[:rng.randrange(len(R)+1)]
            C.add(A+core(t,g)+B)
        if sp(C) is None:continue
        counts['single_UD']+=1
        try:P=single_transport(C,S,T,L,R,mode)
        except ValueError:counts['condition_fail']+=1;continue
        counts[mode]+=1;counts['single_words']+=len(P)
    for trial in range(7000):
        Ls=rng.choice([{'a','b'},{'ab','bb'},{'ab','ba','aa'},{'ba','aba'}]);Rs=rng.choice([{'a','b'},{'a','ba'},{'aa','ab','ba'},{'ba','ab'}])
        if not suffix_free(Ls) or not prefix_free(Rs):continue
        C=S|{L+t+R for L,t,R in product(Ls,T,Rs)};d=rng.randint(2,7)
        As=[a for a in F if all(L.endswith(a) for L in Ls)];Bs=[b for b in F if all(R.startswith(b) for R in Rs)]
        for _ in range(rng.randint(1,8)):
            k=d if trial%2 else rng.randint(2,7);t=rng.choices(sorted(T),k=k)
            g=[rng.choice(sorted(Rs))+rng.choice(F)+rng.choice(sorted(Ls)) if rng.random()<.55 else rng.choice(F) for i in range(k-1)]
            C.add(rng.choice(As)+core(t,g)+rng.choice(Bs))
        if sp(C) is None:continue
        counts['product_UD']+=1
        try:P=product_transport(C,S,T,Ls,Rs)
        except ValueError:counts['product_condition_fail']+=1;continue
        counts['product']+=1;counts['product_words']+=len(P)
    print(dict(counts))
    C=set('ab')|{'atb','aub','tua','abatbautb'}
    print('sample',sorted(C),'UD',sp(C) is not None)

if __name__=='__main__':diagnostic()
