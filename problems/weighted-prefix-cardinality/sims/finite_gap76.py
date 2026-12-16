#!/usr/bin/env python3
"""Finite cell quotient of A26's one-/two-sided gap expansion.
Exact finite automata, tuple SP, and integer Parikh-stock test.
"""
from collections import defaultdict,deque,Counter
from itertools import product
from math import factorial
import random
from forest_prefix76 import sp,prefix_free
from common_pad76 import parse,core

def split_gap(g,V):
    """Unique Q L decomposition by right peeling of suffix code V."""
    q=g;l=''
    while True:
        v=next((v for v in V if q.endswith(v)),None)
        if v is None:return q,l
        q=q[:-len(v)];l=v+l

def compatible(A,B,V):
    return split_gap(A,V)[0]=='' and not any(v.startswith(B[i:]) for i in range(len(B)) for v in V)

def signatures(S,V,cones,exact,left):
    """Enumerate all nonempty cells of L=V* (left) or Q=no V suffix.
    Signatures record membership in all cones and exact strings.
    Read left strings backwards; domain recognizers and test trie finite.
    """
    S=tuple(sorted(S));V=tuple(sorted(V));cones=tuple(sorted(cones));exact=tuple(sorted(exact))
    cv=tuple(v[::-1] if left else v for v in cones);ev=tuple(v[::-1] if left else v for v in exact)
    tests=set(cv)|set(ev);P={v[:i] for v in tests for i in range(len(v)+1)}|{''}
    def sig(p):return (tuple(i for i,v in enumerate(cv) if p.startswith(v)),tuple(i for i,v in enumerate(ev) if p==v))
    def ts(p,c):
        if not isinstance(p,str):return p
        q=p+c
        return q if q in P else (sig(q)[0],())
    if left:
        W={v[::-1] for v in V};D={v[:i] for v in W for i in range(len(v))}|{''}
        def ds(p,c):
            q=p+c
            return '' if q in W else q if q in D else None
        def accept(p):return p==''
    else:
        D={v[:i] for v in V for i in range(len(v)+1)}|{''}
        def ds(p,c):return max((u for u in D if (p+c).endswith(u)),key=len)
        def accept(p):return not any(p.endswith(v) for v in V)
    todo=deque([('','','')]);seen={('','')};cells={}
    while todo:
        d,t,w=todo.popleft()
        if accept(d):
            s=sig(t) if isinstance(t,str) else t
            if s not in cells:cells[s]=w[::-1] if left else w
        for c in S:
            dn=ds(d,c)
            if dn is None:continue
            tn=ts(t,c)
            if (dn,tn) not in seen:seen.add((dn,tn));todo.append((dn,tn,w+c))
    return [(frozenset(cones[i] for i in a),frozenset(exact[i] for i in b),v) for (a,b),v in sorted(cells.items())]

def tuple_ud(C):
    C=set(C);R={y[len(x):] for x in C for y in C if len(x)<len(y) and y[:len(x)]==x};todo=list(R)
    while todo:
        r=todo.pop()
        for c in C:
            if r==c:return False
            z=r[len(c):] if r[:len(c)]==c else c[len(r):] if c[:len(r)]==r else None
            if z is not None and z not in R:R.add(z);todo.append(z)
    return True

def quotient(C,S,V):
    C=set(C);S=set(S);V=tuple(sorted(V));assert not V or (all(V) and prefix_free([v[::-1] for v in V]))
    T=sorted(set(''.join(C))-S);assert S<=C
    rows=[];U=set();Bset=set();EL=set();ER=set()
    for w in sorted(C-S):
        A,t,g,B=parse(w,S);assert compatible(A,B,V)
        gl=[split_gap(z,V) for z in g];U.add(A);Bset.add(B)
        EL.update(l for q,l in gl);ER.update(q for q,l in gl)
        rows.append((w,A,t,gl,B))
    LC=signatures(S,V,U,EL,True);RC=signatures(S,V,Bset,ER,False)
    Z=list(product(T,range(len(LC)),range(len(RC))));ids={z:i for i,z in enumerate(Z)}
    E=set();families={}
    for w,A,t,g,B in rows:
        slots=[]
        for i,v in enumerate(t):
            left=[j for j,(co,eq,_) in enumerate(LC) if A in co] if i==0 else [j for j,(co,eq,_) in enumerate(LC) if g[i-1][1] in eq]
            right=[j for j,(co,eq,_) in enumerate(RC) if B in co] if i==len(t)-1 else [j for j,(co,eq,_) in enumerate(RC) if g[i][0] in eq]
            slots.append(tuple(ids[v,l,r] for l,r in product(left,right)))
        assert all(slots)
        W=set(product(*slots));assert E.isdisjoint(W),'source families overlap (non-UD)'
        E.update(W);families[w]=W
    reps={i:LC[l][2]+t+RC[r][2] for i,(t,l,r) in enumerate(Z)}
    return E,reps,(LC,RC),families

def multi(c):
    k=factorial(sum(c.values()))
    for v in c.values():k//=factorial(v)
    return k

def stocks(E):
    """Exact stock positivity on occupied types; minimal negative is occupied."""
    H=Counter(tuple(sorted(w)) for w in E);types=[(Counter(w),n) for w,n in H.items()]
    for a,_ in types:
        value=multi(a)
        for b,n in types:
            if b<=a:value-=n*multi(a-b)
        if value<0:return a,value
    return None

def skeleton(E):
    F={w[0] for w in E if len(w)==1};B={tuple(x for x in w if x not in F) for w in E if len(w)>1}
    assert () not in B
    return B

def antichain(B):return all(not(y[:len(x)]==x) for x in B for y in B if x!=y)

def diagnostic():
    rng=random.Random(76121455);S=set('ab');T='tu';F=['','a','b','aa','ab','ba','bb','aba','bab'];cnt=Counter();examples=[]
    for V in [(),('a',),('ab',),('ab','bb'),('a','ab')]:
        if V and not prefix_free([v[::-1] for v in V]):continue
        for left in [False,True]:
            W=[''.join(x) for k in range(9) for x in product('ab',repeat=k)];D=[w for w in W if (split_gap(w,V)[0]=='' if left else split_gap(w,V)[1]=='')]
            cones=set(rng.sample(D,min(7,len(D))));ex=set(rng.sample(D,min(6,len(D))))
            cells=signatures(S,V,cones,ex,left);ss={(co,eq) for co,eq,r in cells}
            def sg(w):return (frozenset(v for v in cones if (w.endswith(v) if left else w.startswith(v))),frozenset(v for v in ex if v==w))
            assert all(sg(w) in ss for w in D)
            assert all(sg(w)==(co,eq) and (split_gap(w,V)[0]=='' if left else split_gap(w,V)[1]=='') for co,eq,w in cells)
            cnt['automata_words']+=len(D)
    for trial in range(3200):
        V=rng.choice([(),('a',),('ab',),('ab','bb')]);A=[w for w in F if split_gap(w,V)[0]==''];B=[w for w in F if compatible('',w,V)];C=set(S)
        for _ in range(rng.randint(2,7)):
            d=rng.choice([1,1,2,3,4,5,6,7]);t=rng.choices(T,k=d);g=[rng.choice(F) for i in range(d-1)]
            C.add(rng.choice(A)+core(t,g)+rng.choice(B))
        is_ud=sp(C) is not None;cnt['all']+=1
        try:E,reps,cell,fam=quotient(C,S,V)
        except AssertionError as ex:
            assert 'source families overlap' in str(ex) and not is_ud;cnt['overlap']+=1;continue
        z=tuple_ud(E);assert z==is_ud
        if not z:cnt['quotient_nonUD']+=1;continue
        cnt['UD']+=1;cnt['quotient_UD']+=1
        bad=stocks(E)
        if bad is None:cnt['positive']+=1
        else:cnt['quotient_negative']+=1
        Bsk=skeleton(E)
        if Bsk and antichain(Bsk):
            assert bad is None;cnt['skeleton_antichain']+=1
        ranks={len([x for x in w if x not in S]) for w in C-S}
        if bad is None and V and max(ranks)>4 and len(ranks-{1})>1 and not prefix_free(C) and not prefix_free([w[::-1] for w in C]):
            cnt['mixed_two_sided']+=1
            if any(w[0] in S for w in C-S) and any(w[-1] in S for w in C-S):examples.append((sum(map(len,C)),sorted(C),V,len(E),len(reps)))
    print(dict(cnt))
    print('mixed two-sided examples',sorted(examples)[:5])
    for m in range(1,21):
        C={'a','b','atbb','aatab'}
        for i in range(1,m+1):
            d=i+3;k=i+1
            C.add('atbb'+'a'*k+'tbat'+('bbat'*(d-3))+'bb')
        E,reps,_,_=quotient(C,S,('a',))
        assert tuple_ud(E) and sp(C) is not None
        assert {len(w) for w in skeleton(E)}=={1} and stocks(E) is None
    print('non-Cartesian unbounded mixed-rank family m=1..20 PASS')

if __name__=='__main__':diagnostic()
