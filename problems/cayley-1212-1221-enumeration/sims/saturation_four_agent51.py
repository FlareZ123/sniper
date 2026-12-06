#!/usr/bin/env python3
"""Exhaustive clean max-insertion enumeration of saturated regular 4 words."""
from collections import Counter
import sys
from exposed_growth_agent51 import gaps, insert, avoids, spans
from uniform_growth_agent51 import skeleton, free_counts

def clean_insertions(w,m):
    A=gaps(w)
    eligible=[i for i in range(len(A)) if not A[i] or (0<i<len(w) and w[i-1]==w[i])]
    def rec(start,left,used,loc):
        if not left:
            yield tuple(loc)
            return
        for t in range(start,len(eligible)):
            g=eligible[t]
            if not used.intersection(A[g]):
                yield from rec(t,left-1,used|A[g],loc+[g])
    yield from rec(0,m,frozenset(),[])

def clean_words_target(m,k):
    def rec(w,F,j):
        if j==k:
            if F==3*k-2:yield w
            return
        A=gaps(w)
        for loc in clean_insertions(w,m):
            bfree=len({i for i in loc if not A[i]})
            c=sum(bool(A[i]) for i in loc)
            Fp=F+bfree+c
            if Fp+m*(k-j-1)<3*k-2: continue
            yield from rec(insert(w,j+1,loc),Fp,j+1)
    yield from rec((),0,0)

def bound_check(w):
    v=skeleton(w); S=spans(v); k=len(S)
    e=len(v)-(4*k-3)
    E=set()
    for b,(f,l) in S.items():
        if any(a<b and (x<f<y or x<l<y) for a,(x,y) in S.items()):
            E.add(b)
    assert len(E)<=e<=3
    F=[i for i,b in enumerate(v) if not any(a<b and f<i<l for a,(f,l) in S.items())]
    d=Counter(); g=Counter(); markers=[]
    # Normal free-down chains and free-gap counts.
    for i,j in zip(F,F[1:]):
        x,y=v[i],v[j]
        if x>y and x not in E and y not in E:
            assert S[y][0]==j and S[x][0]<j<S[y][1]<S[x][1]
            parents=[a for a,(f,l) in S.items() if f<S[y][0] and S[y][1]<l]
            assert min(parents)==x
            d[x]+=1
        if x==y:
            assert j==i+2
            g[x]+=1
            if S[v[i+1]][0]<i+1<S[v[i+1]][1]:
                markers.append(i+1)
    assert all(n<=1 for n in d.values())
    chains=k-len(E)-sum(d.values())
    assert chains<=1+4*len(E)
    for x in S:
        assert g[x]<= (3 if x in E else 3-2*d[x])
    assert len(markers)==k-1
    for y,(f,l) in S.items():
        if y in E or y==k:continue
        contained={x for x,(a,b) in S.items() if f<=a<=b<=l}
        slots=sum(f<i<l for i in markers)
        assert slots<=len(contained)+2*(chains+len(E))

def main():
    maximum=int(sys.argv[1]) if len(sys.argv)>1 else 5
    for k in range(1,maximum+1):
        cnt=Counter()
        for w in clean_words_target(4,k):
            assert avoids(w) and all(c==4 for c in Counter(w).values())
            v=skeleton(w)
            assert sum(free_counts(w).values())==3*k-2
            e=len(v)-(4*k-3)
            assert 0<=e<=3
            bound_check(w)
            cnt[e]+=1
        assert cnt[0]==6**(k-1)
        assert cnt[1]==(3*(12**(k-2)-4**(k-2))//2 if k>=3 else 0)
        print(k,tuple(cnt[i] for i in range(4)),flush=True)
    print("PASS",flush=True)

if __name__=="__main__":
    main()
