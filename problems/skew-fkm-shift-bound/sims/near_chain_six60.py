#!/usr/bin/env python3
"""Complete defect-six classification, exact (stdlib only).

Dependencies: near_chain60.py and long_row60.py.  The 17 residual witnesses
were discovered numerically but checked only by exact integer multiplication.
No solver or floating arithmetic is used by this verifier.
"""
from collections import Counter
from near_chain60 import (patterns, instantiate, height, quotient, exact_descents,
                          nonaxis, diffs, verify, word, mul)
from long_row60 import qpoly, eval_l, carry, endpoint


def cases(k=6):
    out=[]
    for pat in patterns(k):
        rows,_=pat; B=max(rows);L0=max(5,k+1,2*B)
        P=qpoly(pat)
        for L in (L0,L0+1):
            l,m=instantiate(pat,L)
            assert height(l,m)==L
            assert eval_l(P,L,k)==quotient(exact_descents(l,m,L),L,k)
        for j,q in enumerate(diffs([eval_l(P,L,k) for L in range(L0,L0+k+1)])):
            if any(q):out.append((('tail',k,pat,L0,j),q,L0-1))
        for L in range(max(4,B),L0):
            l,m=instantiate(pat,L)
            if height(l,m)!=L:continue
            out.append((('prefix',k,pat,L),quotient(exact_descents(l,m,L),L,k),L-1))
    out += [x for x in nonaxis(k) if len(x[1])==k+1]
    return out


def try_carry(q,A):
    for a in range(A,1,-1):
        cert=carry(q,a)
        if cert is not None:return cert
    return None


# Case indexes are zero-based in the deterministic cases() order.
RESIDUAL = dict(
[[0,[[66,[0,0,0,5,5,6]],[4,[0,0,4,5,5,6]],[242,[0,1,2,2,4,6]],[199,[0,1,2,3,6,6]],[387,[0,1,3,4,6,6]],[24,[0,1,5,5,5,5]],[1,[1,1,2,6,6,6]],[1,[1,2,2,3,4,6]]]],[1,[[4,[0,0,1,6,6,6]],[1,[0,0,2,6,6,6]],[1,[0,0,3,6,6,6]],[1,[0,0,4,4,6,6]],[1,[0,0,4,5,6,6]],[2,[0,0,5,5,5,5]],[1,[0,0,5,5,6,6]],[25,[0,0,5,6,6,6]],[2,[0,0,6,6,6,6]],[5,[0,1,1,1,1,6]],[2,[0,1,1,2,6,6]],[242,[0,1,1,5,5,6]],[339,[0,1,2,2,5,6]],[3,[0,1,2,3,4,6]],[1,[0,1,3,3,6,6]],[137,[0,2,3,4,4,6]],[22,[0,2,4,4,4,5]],[1,[0,2,5,5,5,5]],[1,[0,3,3,3,4,6]],[1,[0,4,5,5,6,6]]]],[2,[[4,[0,0,0,0,0,6]],[1,[0,0,1,3,6,6]],[1,[0,0,1,4,4,6]],[1,[0,0,2,5,5,6]],[1,[0,0,3,6,6,6]],[6,[0,0,5,5,6,6]],[2,[0,0,5,6,6,6]],[6,[0,0,6,6,6,6]],[2,[0,1,1,1,1,6]],[4,[0,1,1,2,6,6]],[1,[0,1,1,3,3,6]],[131,[0,1,1,5,5,6]],[276,[0,1,2,2,5,6]],[1,[0,2,2,3,3,6]],[56,[0,2,4,4,4,5]],[1,[0,2,4,5,5,5]],[1,[0,4,5,5,6,6]]]],[3,[[33,[0,0,1,2,2,6]],[118,[0,1,1,3,6,6]],[60,[0,1,4,4,4,5]],[8,[0,1,4,4,5,6]],[1,[0,1,4,4,6,6]]]],[4,[[1,[0,0,1,1,6,6]],[1,[0,0,1,2,4,6]],[3,[0,0,1,3,4,6]],[9,[0,0,2,2,5,6]],[1,[0,0,4,4,5,5]],[2,[0,1,1,1,1,6]],[1,[0,1,1,2,6,6]],[22,[0,1,2,4,4,5]],[25,[0,1,2,4,4,6]],[1,[0,4,4,4,4,5]]]],[5,[[1,[0,0,1,1,3,6]],[1,[0,1,1,3,5,6]],[9,[0,1,2,3,5,5]],[1,[0,1,3,3,4,4]]]],[6,[[1,[0,1,2,3,4,5]]]],[13,[[1,[0,0,1,1,1,2]],[2,[0,0,1,2,4,5]],[2,[0,1,1,1,2,6]]]],[14,[[1,[0,0,0,0,0,5]],[894,[0,0,0,1,4,5]],[1,[0,0,0,3,4,4]],[1,[0,0,0,3,4,5]],[1,[0,0,0,3,5,5]],[419,[0,0,0,4,5,5]],[1,[0,0,1,1,1,5]],[1,[0,0,1,1,2,5]],[961,[0,0,2,3,5,5]],[179,[0,1,1,1,1,5]],[19,[0,1,1,1,4,4]],[3,[0,1,1,1,4,5]],[53,[0,1,1,2,5,5]],[1,[0,2,2,2,3,5]],[6,[0,2,4,4,4,4]],[3,[0,3,3,4,4,4]],[6,[0,5,5,5,5,5]],[11,[1,1,1,3,4,5]],[1,[1,1,2,2,3,5]]]],[190,[[1,[0,0,1,1,1,2]],[2,[0,0,1,2,4,5]],[2,[0,1,1,1,2,6]]]],[191,[[1,[0,0,0,0,2,4]],[1,[0,0,1,1,3,4]],[257,[0,0,1,1,4,4]],[1474,[0,0,1,2,3,4]],[2,[0,0,1,2,4,4]],[1,[0,0,2,4,4,4]],[1,[0,1,1,1,1,3]],[241,[0,1,1,1,1,4]],[1,[0,1,1,3,3,4]],[1,[0,1,2,2,2,3]],[1,[0,1,3,3,4,4]],[62,[0,1,3,4,4,4]],[10,[0,4,4,4,4,4]],[1,[1,1,1,1,2,3]],[45,[1,1,1,1,3,4]],[1,[1,1,2,3,3,3]]]],[199,[[1,[0,0,1,1,1,2]],[2,[0,0,1,2,4,5]],[2,[0,1,1,1,2,6]]]],[200,[[692,[0,0,0,1,5,5]],[1,[0,0,1,1,3,5]],[407,[0,0,1,5,5,5]],[202,[0,1,1,1,1,5]],[3,[0,1,1,1,2,3]],[1,[0,1,1,1,4,5]],[506,[0,1,1,4,5,5]],[288,[1,1,1,1,1,5]]]],[335,[[2,[0,0,1,1,2,4]],[1,[0,1,1,1,2,2]],[1,[0,1,1,1,2,3]],[1,[0,1,1,2,5,5]]]],[375,[[2,[0,0,1,1,2,4]],[1,[0,1,1,1,2,2]],[1,[0,1,1,1,2,3]],[1,[0,1,1,2,5,5]]]],[585,[[9,[0,0,0,0,2,6]],[6,[0,0,0,1,1,4]],[2,[0,0,0,1,2,4]],[7,[0,0,0,1,3,3]],[5,[0,0,0,2,4,4]],[4,[0,0,1,1,1,3]],[1,[0,0,1,1,5,6]],[36,[0,0,1,2,5,5]],[2,[0,1,1,1,3,4]]]],[587,[[1,[0,0,0,0,0,5]],[894,[0,0,0,1,4,5]],[1,[0,0,0,3,4,4]],[1,[0,0,0,3,4,5]],[1,[0,0,0,3,5,5]],[419,[0,0,0,4,5,5]],[1,[0,0,1,1,1,5]],[1,[0,0,1,1,2,5]],[961,[0,0,2,3,5,5]],[179,[0,1,1,1,1,5]],[19,[0,1,1,1,4,4]],[3,[0,1,1,1,4,5]],[53,[0,1,1,2,5,5]],[1,[0,2,2,2,3,5]],[6,[0,2,4,4,4,4]],[3,[0,3,3,4,4,4]],[6,[0,5,5,5,5,5]],[11,[1,1,1,3,4,5]],[1,[1,1,2,2,3,5]]]]])
EXCEPTIONS={90,180,425,555,664,895,1067}


def main():
    cs=cases();counts=Counter();used=set();bad=set()
    for i,(key,q,A) in enumerate(cs):
        cert=try_carry(q,A)
        if cert is not None:
            verify(q,A,cert);counts[key[0],'carry']+=1
            continue
        if i in RESIDUAL:
            cert=RESIDUAL[i];verify(q,A,cert);used.add(i)
            counts[key[0],'residual']+=1
            continue
        assert i in EXCEPTIONS and key[0]=='prefix' and A==3,(i,key,q,A)
        # Every nonnegative generator has nonnegative transformed coefficients.
        # The leading coefficient of H_A(T_L*Q) is negative: H_A(T_L) has
        # degree L-1 and positive leading coefficient; H_A(Q) has degree k
        # and leading coefficient (-1)^k Q(-A)=Q(-A)<0.
        qneg=sum(c*(-A)**j for j,c in enumerate(q));assert qneg<0
        l,m=instantiate(key[2],key[3]);assert height(l,m)==A+1
        f=mul(word(range(A+1)),q)
        H=endpoint({(0,j):v for j,v in enumerate(f)},len(f)-1,A)
        assert H[0,max(j for _,j in H)]<0
        cert=carry(q,A+1);assert cert is not None;verify(q,A+1,cert)
        bad.add(i);counts['prefix','sharp_exception']+=1
        print('EXCEPTION',i,'lambda',l,'mu',m,'h',A+1,'Q(-3)',qneg,flush=True)
    assert used==set(RESIDUAL) and bad==EXCEPTIONS
    assert len(cs)==1604 and len(patterns(6))==158
    print('PASS cases',len(cs),'pattern classes',len(patterns(6)),sorted(counts.items()))
    print('PASS sharp cap h-1 except listed seven marked-row rotation representatives; there cap h is exact')
if __name__=='__main__':main()
