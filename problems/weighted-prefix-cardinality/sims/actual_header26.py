#!/usr/bin/env python3
"""Exact witnesses for actual-header lifting and the no-merging obstruction."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb


def sp(words):
    C = set(words)
    R = {v[len(u):] for u in C for v in C if u != v and v.startswith(u)}
    seen = set()
    while R - seen:
        assert '' not in R, 'non-UD'
        seen |= R
        R = {v[len(u):] for r in R for c in C for u, v in [(r,c),(c,r)] if v.startswith(u)}
    return seen


def stock(words, k, j):
    return comb(k,j) - sum(comb(k-len(w), j-w.count('b')) for w in words
        if len(w)<=k and 0<=j-w.count('b')<=k-len(w))


def prefix_free(words):
    return all(not(u.startswith(v) or v.startswith(u)) for u,v in combinations(words,2))


def header_data(C):
    P = {w for w in C if not any(w!=u and w.startswith(u) for u in C)}
    parent = {w:max((u for u in C if w!=u and w.startswith(u)),key=len) for w in C-P}
    gap = {w:w[len(u):] for w,u in parent.items()}
    G=set(gap.values())
    T={t for t in G if not any(t!=s and t.startswith(s) for s in G)}
    records={p:(p,(),()) for p in P}
    for w in sorted(C-P,key=lambda w:(len(w),w)):
        p,ts,zs=records[parent[w]]
        tags=[t for t in T if gap[w].startswith(t)]
        assert len(tags)==1
        t=tags[0]
        records[w]=(p,ts+(t,),zs+(gap[w][len(t):],))
    fibers=defaultdict(list)
    for w,(p,ts,zs) in records.items():
        fibers[(p,ts)].append(''.join(zs))
    assert all(prefix_free(U) for U in fibers.values())
    return P,T,fibers


def lifted(C):
    P,T,fibers=header_data(C)
    H={key: ''.join(key[1])+key[0] for key in fibers}
    assert prefix_free(list(H.values()))
    out=[H[key]+u for key,U in fibers.items() for u in U]
    assert prefix_free(out)
    counts=lambda words:Counter((len(w),w.count('a')) for w in words)
    assert counts(out)==counts(C)
    return P,T,H,out


def factor_trace(C,y):
    P={''}|{w[:i] for w in C for i in range(1,len(w))}
    S=P; trace=[len(S)]
    for a in y:
        V={u+a for u in S}
        S=V&P
        if V&set(C): S.add('')
        trace.append(len(S))
    assert not S
    return trace


def main():
    B={'aaab','ba','baaab','baab','baaba','baabbb'}
    assert sp(B)==set('a aab ab aba abbb bb'.split())
    assert sp({w[::-1] for w in B})==set('aaa aaab aab b bbaab'.split())
    assert sp(B|{'a'*13}) is not None
    for m in range(0,7):
        V=product(('baaab','baaba'),repeat=m) if m else []
        C=B|{'ba'+'a'*13+''.join(v) for v in V}
        sp(C)
        P,T,H,out=lifted(C)
        assert set(H.values())=={'ba','aaab','aba','aaba','abbba'}
        assert stock(list(P)+list(T),4,1)<0
        P2,T2,_=header_data({w[::-1] for w in C})
        assert stock(list(P2)+list(T2),4,2)<0
        assert all('b' in w for w in out)
    print('actual-header family m=0..6: exact UD, bidirectional compression defects, prefix and Parikh checks PASS')

    D=set('b baaa baab aaaab aabab babaa babab babba aabaab abaaab ababab aaaabab aababab ababaab aababaab abaaabab babaaaab bababaaa babbaaaa bbaaaaab bbaabaaa'.split())
    assert len(D)==21
    assert sp(D)==set('aaa aaaaab aaab aaabab aab aabaaa ab abaa abaaaab abaab abab ababaaa abba abbaaaa baaaaab baabaaa'.split())
    assert stock(D,8,3)==-1
    assert all('b' in w for w in D)
    y='aabbabbb'
    assert all(y[:i]!=y[-i:] for i in range(1,len(y)))
    trace=factor_trace(D,y)
    assert trace==[46,34,22,7,3,3,2,1,0]
    d=1-sum(Q(1,2**len(w)) for w in D)
    assert d==Q(31,256)
    t=Q(1,256); eps=t; r=126; L=19711
    assert d*(1-t/d)**r<eps/2
    assert d*d*len(y)/t*(1-t)**((L+1)//len(y))<eps/2
    print('completion witness: negative stock, unbordered absent marker, exact strict cutoff inequalities PASS')
    print('finite completion word-length bound:',r*len(y)+(r-1)*L)


if __name__=='__main__':
    main()
