#!/usr/bin/env python3
"""Exact diagnostics for weighted live-anchor merge trees.
No computation is needed by the asymptotic proof, except the optional
rational numerical lower bound R_100^(2) > (23/10)^100.
"""
from fractions import Fraction
from math import factorial, comb
from random import Random

def pop_sequences(h):
    def visit(i, depth, xs):
        if i==h:
            if depth==1:yield xs
            return
        for a in range(depth+1):
            yield from visit(i+1,depth+1-a,xs+(a,))
    yield from visit(0,1,())

def tree_from_pops(pops):
    stack=[(0,())]
    for i,a in enumerate(pops,1):
        children=tuple(stack[-a:]) if a else ()
        if a:del stack[-a:]
        stack.append((i,children))
    assert len(stack)==1
    return stack[0]

def tree_weight(tree,ell):
    i,children=tree
    if i==0:return 0,True,Fraction(1)
    stats=[tree_weight(t,ell) for t in children]
    special=any(b for _,b,_ in stats)
    assert not special or stats[0][1]
    w=Fraction(1)
    for _,_,v in stats:w*=v
    rest=stats[1:] if special else stats
    total=sum(n for n,_,_ in rest)
    for n,_,_ in rest:
        w*=Fraction(n,total)**ell
        total-=n
    return 1+sum(n for n,_,_ in stats),special,w

def recurrence(ell,N):
    F=[Fraction(1)];R=[Fraction(1)]
    for n in range(1,N+1):
        F.append(sum(Fraction(j,n)**ell*F[j-1]*F[n-j] for j in range(1,n+1)))
        R.append(sum(R[j]*F[n-1-j] for j in range(n)))
    return F,R

def direct_macro(blocks,pops,ell,zeros):
    # The binary prefix gives a pool 2..K of legal fresh ranks. The
    # root's one/two anchors are fresh maximal ranks and dominate it.
    K=sum(map(len,blocks))+1
    root=tuple(range(K+1,K+1+ell))
    word=list((0,1)*K)+list(root)
    stack=[root]
    for fresh,a in zip(blocks,pops):
        if len(fresh)<ell:return None
        popped=stack[-a:] if a else []
        if a:del stack[-a:]
        run=sorted(list(fresh)+[v for pair in popped for v in pair])
        if stack and run[-1]>=stack[-1][0]:return None
        if zeros:word.append(0)
        elif run[0]>=word[-1]:return None
        word.extend(run)
        stack.append(tuple(run[-ell:]))
    assert stack==[root]
    return tuple(word)

def check_word(w,pattern):
    asc=0; used={0}; first={0:0}
    for j in range(1,len(w)):
        x=w[j]
        assert 0<=x<=1+asc
        if x in first:
            if pattern=='0120':
                larger=[v for v in w[first[x]+1:j] if v>x]
                assert not any(a<b for a,b in zip(larger,larger[1:]))
            else:
                assert not x or all(v<=x for v in w[first[x]+1:j])
        else:first[x]=j
        asc+=w[j-1]<x
        used.add(x)
    if pattern=='pair':
        posmax=0;rise=False
        for x in w:
            if not x:assert not rise
            elif x>posmax:
                if posmax:rise=True
                posmax=x
    return 1+asc-(len(used)-1)

def main():
    for ell in (1,2):
        F,R=recurrence(ell,100)
        checks=0
        for h in range(1,9):
            ps=list(pop_sequences(h))
            assert len(ps)==comb(2*h,h)//(h+1)
            v=sum(tree_weight(tree_from_pops(p),ell)[2] for p in ps)
            assert v==R[h]
            checks+=len(ps)
        if ell==1:
            assert all(R[n]==Fraction(n**n,factorial(n)) for n in range(1,101))
        else:
            assert R[3]==Fraction(17,4)
            assert R[100]>Fraction(23,10)**100
            print('R_100^(2) floor',R[100].numerator//R[100].denominator)
        print('ell',ell,'exact weighted tree checks',checks)
    rng=Random(2832);good=0;attempts=0
    for h in range(1,7):
        for trial in range(40):
            lens=[rng.randrange(2,7) for _ in range(h)]
            labels=list(range(2,2+sum(lens)));rng.shuffle(labels)
            blocks=[];k=0
            for s in lens:blocks.append(labels[k:k+s]);k+=s
            for pat,ell,zeros in [('0120',2,False),('0121',1,True),('pair',1,False)]:
                words=set()
                for ps in pop_sequences(h):
                    attempts+=1
                    w=direct_macro(blocks,ps,ell,zeros)
                    if w is None:continue
                    assert w not in words
                    words.add(w)
                    U=check_word(w,pat)
                    K=sum(lens)+1
                    assert U==K+(0 if pat=='pair' else h)
                    good+=1
    print('PASS',attempts,'direct merge attempts,',good,'distinct valid macro words')

if __name__=='__main__':main()
