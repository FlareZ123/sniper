#!/usr/bin/env python3
"""Seeded one-sided gap-swap and rank-four gap-expansion diagnostics."""
from collections import Counter,defaultdict
from itertools import product, permutations
import random
from extended_spine26 import ud,prefix_free,pre


def gaps(w,S):
    pairs=[]
    for c in w:
        if c in S:
            t,g=pairs[-1];pairs[-1]=(t,g+c)
        else:pairs.append((c,''))
    return tuple(pairs)


def words(S,n):
    for k in range(n+1):
        for p in product(sorted(S),repeat=k):yield ''.join(p)


def sp_tuple(C):
    todo=[y[len(x):] for x in C for y in C if x!=y and pre(x,y)]
    seen=set()
    while todo:
        t=todo.pop()
        if t in C:return False
        if t in seen:continue
        seen.add(t)
        for w in C:
            if pre(w,t):todo.append(t[len(w):])
            if pre(t,w):todo.append(w[len(t):])
    return True


def swap(C,S,N):
    M=defaultdict(set);O=set()
    for w in C-S:
        p=gaps(w,S)
        if len(p)==1:M[p[0][0]].add(p[0][1])
        if len(p)==2:
            (t,g),(u,r)=p
            for x in words(S,N-len(g)-len(r)):
                z=(t,u,g,r+x);assert z not in O;O.add(z)
    covered=lambda t,g:any(g.startswith(m) for m in M[t])
    dest=set();moved=Counter()
    for t,u,g,f in O:
        q=(t,u,g,f)
        if covered(t,g):
            assert not covered(u,f)
            q=(u,t,f,g)
            assert q not in O
            moved['same' if t==u else 'distinct']+=1
        assert q not in dest and not covered(q[0],q[2])
        assert Counter(q[0]+q[1]+q[2]+q[3])==Counter(t+u+g+f)
        dest.add(q)
    return moved


def stock(C,A,N):
    """Literal count recursion; compare full type histogram at every level."""
    target=Counter(tuple(w.count(a) for a in A) for w in C)
    cur={(0,)*len(A):1}
    for k in range(N+1):
        nxt=defaultdict(int)
        for typ,s in cur.items():
            r=s-target[typ];assert r>=0,(typ,r,C)
            for i in range(len(A)):
                q=typ[:i]+(typ[i]+1,)+typ[i+1:]
                nxt[q]+=r
        cur=nxt


def counterexample():
    S=set('abcd')
    C=S|set('abchd abchdh abhc ah ahbch ahh bcdhah bcdhh cdhabh chhda dabhhc dha dhabch hbhcd hchda'.split())
    assert ud(C)
    scores=[]
    for p in permutations('bcd'):
        X='a'+''.join(p);s=0
        for w in C-S:
            f=w.replace('h','');d=len(f)
            for i in range(4):
                if (X*2)[i:i+d]==f:s+=5-d if w.count('h')==1 else 1
        scores.append(s)
    assert scores==[21,5,8,5,5,5]
    print('local cycle barrier',scores)


def main():
    rng=random.Random(262441);stats=Counter();witness=None
    for trial in range(2500):
        S=set('ab' if trial%3 else 'abc');T='hk' if trial%2 else 'h';A=''.join(sorted(S))+T
        C=set(S)
        for _ in range(rng.randrange(10,45)):
            r=rng.randrange(1,5);w=''.join(rng.choice(T)+''.join(rng.choices(sorted(S),k=rng.randrange(4))) for _ in range(r))
            if w not in C and ud(C|{w}):C.add(w)
        m=swap(C,S,5);stats.update(m)
        stats['cases']+=1
        stats['rank4']+=any(sum(a in T for a in w)==4 for w in C)
        if m and witness is None:witness=sorted(C)
        if trial<100:
            E=set()
            for w in C-S:
                p=gaps(w,S);t,g=p[-1]
                for x in words(S,2-sum(len(v) for _,v in p)):
                    q=p[:-1]+((t,g+x),);assert q not in E;E.add(q)
            assert sp_tuple(E);stats['expanded_SP']+=1
        if trial<500:
            stock(C,A,8);stats['stock_replays']+=1
    print(dict(stats));print('swap witness',witness)
    counterexample()

if __name__=='__main__':main()
