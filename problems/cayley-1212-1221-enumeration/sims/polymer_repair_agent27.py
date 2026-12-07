"""Exact targeted-component factorization of the 1221 repair preimage gas.
Run from the same directory as moderate_repair_agent27.py (or check_moderate.py).
Default through k=6; ordered triples through k=5, literal minimum insertion for k=6.
No external dependencies. Tests ALL endpoint side sets for each observed tree,
including empty preimages, not only observed valid diagrams.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import prod
import sys
try:
    from moderate_repair_agent27 import diagrams,literal_valid,repair,data
except ImportError:
    from check_moderate import diagrams,literal_valid,repair,data


def endpoint_positions(w):
    f={};l={}
    for i,b in enumerate(w):f.setdefault(b,i);l[b]=i
    return f,l


def words_to_triples(w):
    f,l=endpoint_positions(w)
    ans=[]
    for i,b in enumerate(w):
        if i==f[b]:ans.append((b,0))
        elif i==l[b]:ans.append((b,2))
        else:
            a=max((a for a in f if a<b and f[a]<i<l[a]),key=l.get)
            ans.append((a,1))
    assert len(set(ans))==3*len(f)-1
    return tuple(ans)


def minimum_insert(words):
    """All saturated words by inverse deletion of the minimum and its marker."""
    out=set()
    for w in words:
        f,l=endpoint_positions(w);L=len(w)
        for i in range(1,L):
            p=min(a for a in f if f[a]<i<=l[a]);S=set()
            for lo in range(i,0,-1):
                if lo<i:
                    c=w[lo]
                    if c==p or c in S:break
                    S.add(c)
                T=set(S)
                for hi in range(i,L):
                    if hi>i:
                        c=w[hi-1]
                        if c==p or c in T:break
                        T.add(c)
                    v=w[:lo]+(0,)+w[lo:i]+(p,)+w[i:hi]+(0,)+w[hi:]
                    out.add(tuple(a+1 for a in v))
    return out


def triple_to_word(v):
    q={tok:i for i,tok in enumerate(v)};k=max(a for a,s in v)
    p={a:next(b for b in range(a+1,k+1)
              if q[b,0]<q[a,0]<q[a,2]<q[b,2]) for a in range(1,k)}
    return tuple(a if s!=1 else p[a] for a,s in v)


def components(E,edges):
    """Components of all selected source-target edges, retaining side flags."""
    p={v:v for e in E for v in (e[0],edges[e][0])}
    def root(v):
        while p[v]!=v:v=p[v]
        return v
    for e in E:p[root(e[0])]=root(edges[e][0])
    C={}
    for e in E:C.setdefault(root(e[0]),[]).append(e)
    return [tuple(x) for x in C.values()]


def check(k,C):
    trees={T for T,E in C};total=nonzero=nontrivial=several=0
    for T in trees:
        G,edges=data(T);assert C[T,()]==G
        es=list(edges)
        for j in range(len(es)+1):
            for E in combinations(es,j):
                Cs=components(E,edges)
                # Direct literal count with ONLY that component active;
                # all other subtrees ordinary. No guessed component formula.
                expected=G*prod(Fraction(C[T,P],G) for P in Cs)
                assert expected.denominator==1
                assert C[T,E]==expected,(k,T,E,C[T,E],expected,Cs)
                total+=1;nonzero+=C[T,E]>0
                nontrivial+=len(Cs)>1
                several+=len(Cs)>1 and C[T,E]>0
    return len(trees),total,nonzero,nontrivial,several


def main(N=6):
    words=None;tot=[0]*5;literal=0
    for k in range(1,N+1):
        C=Counter();current=set()
        if k<=5:
            for v in diagrams(k):
                if literal_valid(v,k):
                    C[repair(v,k)]+=1;current.add(triple_to_word(v))
        else:
            current=minimum_insert(words)
            for w in current:
                v=words_to_triples(w);assert literal_valid(v,k)
                C[repair(v,k)]+=1
        words=current
        assert sum(C.values())==len(words)
        stats=check(k,C);tot=[a+b for a,b in zip(tot,stats)];literal+=len(words)
        print(k,'literal',len(words),'trees/all-side-sets/nonzero/multicomponent/positive-multicomponent',stats,flush=True)
    print('PASS',literal,'literal words;',tot,'totals',flush=True)

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 6)
