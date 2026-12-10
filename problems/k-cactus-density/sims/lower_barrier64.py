#!/usr/bin/env python3
"""Exact lower-boundary candidate comparisons (no effective cutoff assumed)."""
from itertools import combinations, combinations_with_replacement
from math import comb
from functools import lru_cache
from clique_gap64 import Template, edge
from clique_gap_fast64 import signature, anchored, block_words, u_values
from alpha_boundary64 import triangular, clique, F as clique_cost


def low_shapes(C,M):
    """Ordinary C-matching, and all signed max-degree-sum-two candidates."""
    b=M+2
    if 2*C<=b:
        yield ('ordinary',),Template(b,0,tuple((2*i,2*i+1) for i in range(C)))
    for a,d in combinations_with_replacement(range(3),2):
        L=C+1
        k=L-a-d
        if k<0 or 2+a+d+2*k>b:continue
        J=tuple((0,2+i) for i in range(a))+tuple((1,2+a+i) for i in range(d))
        j=2+a+d
        J+=tuple((j+2*i,j+2*i+1) for i in range(k))
        yield ('signed',a,d),Template(b,0,J,(0,1))


@lru_cache(None)
def qs(M):
    Q=[1]
    for j in range(1,M+1):Q.append(1+j*Q[-1])
    return Q[::-1]


@lru_cache(None)
def forest(M,i,a):
    # j=i+a forced labels; a detached path components; include empty
    # base path for j=0, as in the compressed forest count.
    if i+a==0:return qs(M)[0]
    q=qs(M)
    if i+2*a>M:return 0
    return (1<<a)*sum((-1)**v*comb(a,v)*q[i+a+v] for v in range(a+1))


def low_anchor(T,s,t):
    """Grouped exact complete-base forest count (independent of gap recurrence)."""
    assert T.q==0 and T.adj(s,t)
    if s==T.b or t==T.b:return low_anchor(T,*T.p)
    M=T.b-2
    p=T.p if T.p and edge(s,t)!=edge(*T.p) else None
    mark=set(T.p)|{s,t}
    F=[f for f in T.J if mark.intersection(f)]
    k=len(T.J)-len(F)
    out=0 if T.p and edge(s,t)==edge(*T.p) else -1
    for mask in range(1<<len(F)):
        chosen=[f for i,f in enumerate(F) if (mask>>i)&1]
        sign=(-1)**len(chosen)
        for b in range(1+bool(p)):
            fs=chosen+([p] if b else [])
            sig=signature(T,s,t,fs)
            if sig is None:continue
            if sig is True:
                out+=sign;continue
            a=sig[3];i=len(fs)-a
            out+=sign*sum((-1)**j*comb(k,j)*forest(M,i,a+j) for j in range(k+1))
    return out


def low_cap(T):
    return max(low_anchor(T,s,t) for s,t in T.anchor_reps())


def test():
    c=0
    for M in range(4,10):
        for C in range(2,(M+2)//2+1):
            for label,T in low_shapes(C,M):
                for s,t in T.anchor_reps():
                    a=low_anchor(T,s,t)
                    b=anchored(T,s,t)
                    assert a==b==T.literal(s,t),(C,M,label,s,t,a,b)
                    c+=1
    print('PASS',c,'low-template complete-sieve/gap/literal anchor comparisons')

def low_label(C,M):
    delta=2*C-M
    if delta<=-2:return ('signed',0,0)
    if delta==-1:return ('signed',0,1)
    if delta==0:return ('signed',1,1)
    if delta<=2:return ('ordinary',)
    return None


def values(C,M):
    label=low_label(C,M)
    L=None
    if label is not None:
        T=next(T for l,T in low_shapes(C,M) if l==label)
        L=low_cap(T)
    V=clique(C,M)
    forest.cache_clear();qs.cache_clear();block_words.cache_clear();u_values.cache_clear()
    return label,L,V


def more_tests():
    from low_polynomial64 import compare
    expected={(None,None):(1,-8,31,-74),(0,0):(1,-8,27,-34),
              (0,1):(1,-8,29,-56),(0,2):(1,-8,31,-74),
              (1,1):(1,-8,31,-76),(1,2):(1,-8,32,-80),(2,2):(1,-8,32,-78)}
    for t,p in expected.items():
        assert compare(*t)[0][0][:4]==p,(t,p,compare(*t)[0])
    print('PASS 7 low-template maximum polynomial prefixes')
    count=0
    for C in list(range(10,31))+[50,100,200]:
        for delta in (-4,-3,-2,-1,0,1,2):
            M=2*C-delta
            vals=[(low_cap(T),L) for L,T in low_shapes(C,M)]
            v=min(x for x,l in vals)
            assert [l for x,l in vals if x==v]==[low_label(C,M)],(C,delta,vals)
            count+=1
        forest.cache_clear();qs.cache_clear()
    print('PASS',count,'exact low-degree cap comparisons')
    # Diagnostic of the leading crossover, deliberately away from the
    # O(1) integer window; test both sides when the low shape is feasible.
    checked=0
    for h in range(8,19):
        for m in sorted(set((0,1,2,h//4,h//2,h-1,h))):
            C=h*(h+1)//2+m
            center=h*(clique_cost(0.5,h,m)-7/6)
            for delta in (int(center)-8,int(center)+8):
                if delta>2:continue
                _,L,V=values(C,2*C-delta)
                assert L!=V and ((L<V)==(delta<center)),(h,m,delta,center)
                checked+=1
    print('PASS',checked,'exact lower crossover tests away from the comparison center')


def main():
    import argparse
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('C',nargs='?',type=int)
    ap.add_argument('M',nargs='?',type=int)
    ap.add_argument('--test',action='store_true')
    a=ap.parse_args()
    if a.test:test();more_tests();return
    if a.C is None or a.M is None:ap.error('supply C M or --test')
    label,L,V=values(a.C,a.M)
    print('winner:', 'signed-clique' if L is None or V<L else label if L<V else ('tie',label,'signed-clique'))
    print('low-degree cap:',L,'clique cap:',V)


if __name__=='__main__':main()
