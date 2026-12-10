#!/usr/bin/env python3
"""Exact checks for the binary paired construction; no exhaustive group claim."""
from itertools import product
from math import comb, prod
from check_repeated_simple_tags27 import vp, falling, vectors, cost, cocycles, span


def gl(k):
    return prod(2**k-2**i for i in range(k))


def stabilizer(d, a):
    return 2**(a*(d-a))*gl(d-a)


def make_blocks(d, js, hs):
    j, h = sum(js), sum(hs)
    groups=[]
    for i,(count,pairs) in enumerate(zip(js,hs)):
        groups.extend([(i,True)]*pairs+[(i,False)]*(count-2*pairs))
    assert h and j<=d
    big=next(i for i,(_,paired) in enumerate(groups) if paired)
    start=h; next_lambda=0; blocks=[]
    for i,(prime,paired) in enumerate(groups):
        size=d-j+1 if i==big else 1
        block=sum(1<<q for q in range(start,start+size))
        start+=size
        lam=1<<next_lambda if paired else 0
        next_lambda+=paired
        blocks.append((prime,block,lam))
    assert start==d and next_lambda==h
    return blocks


def param_tuples(blocks):
    # The affine shift psi is in the cocycle image, so it only reindexes rows.
    opts=[]
    for _,block,lam in blocks:
        support=[1<<i for i in range((block|lam).bit_length()) if (block|lam)>>i&1]
        opts.append([(x,x^lam) if lam else (x,) for x in span(support)])
    for vs in product(*opts):
        yield sum(vs,())


def test_modules():
    count=0
    for d in range(3,8):
        n=2**d; sigma=[1<<i for i in range(d)]
        for paired in (False,True):
            for m in range(1,d-int(paired)+1):
                block=(1<<m)-1
                lam=1<<m if paired else 0
                qmask=block|lam
                ui=[x for x in range(n) if x&~qmask]
                ti=sorted(ui+[qmask]+([block] if paired else []))
                cu=cocycles(sigma,ui); ct=cocycles(sigma,ti)
                assert len(cu)==len(ui)
                assert len(ct)-len(cu)==m+int(paired)
                for v in ct:
                    if paired:
                        pos=ti.index(block)
                        assert all(not ((v>>(g*len(ti)+pos))&1) for g in range(d))
                pos=ti.index(qmask)
                labels=span(sum(((v>>(g*len(ti)+pos))&1)<<g for g in range(d)) for v in ct)
                assert labels==span(1<<g for g in range(d) if qmask>>g&1)
                count+=1
    print('exact module cocycle-label checks:',count)


def bitrank(xs):
    basis={}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in basis: x^=basis[h]
            else: basis[h]=x; break
    return len(basis)


def exact_expansion(d, primes, ks, js, hs):
    blocks=make_blocks(d,js,hs)
    j,h=sum(js),sum(hs)
    a=[vp(p-1,2) for p in primes]
    c=comb(d,2)
    b=cost(2,d,ks,a,js)
    assert b<=c
    assert all(cost(2,d,ks,a,ii)>b for ii in vectors(js) if 0<sum(ii)<j)
    slot_prime=sum(([i,i] if lam else [i] for i,_,lam in blocks),[])
    slots=range(j)
    labels=list(param_tuples(blocks))
    assert len(labels)==2**d
    full=sum(bitrank(t)==j for t in labels)
    assert full==2**h*prod(2**bl.bit_count()-1 for _,bl,_ in blocks)
    # Sum over R' exactly using the product of first-bracket terms.
    coeff=0
    for I in range(1<<j):
        idx=[t for t in slots if I>>t&1]
        counts=tuple(sum(slot_prime[t]==i for t in idx) for i in range(len(primes)))
        base=stabilizer(d,len(idx))*prod(falling(k,a) for k,a in zip(ks,counts))*prod(primes[slot_prime[t]]-1 for t in idx)
        num=sum(prod(primes[slot_prime[t]] for t in slots if lab[t])
                for lab in labels if bitrank(lab[t] for t in idx)==len(idx))
        coeff+=base*num
    assert vp(coeff,2)==b+h, (d,primes,ks,js,hs,vp(coeff,2),b+h)
    Q=sum(2**(bl.bit_count()+bool(lam))-(2 if lam else 1) for _,bl,lam in blocks)
    assert Q==2**(d-j+2)+j-4
    r0=(b+1)*2**d-Q
    val=r0-b-h-1+vp(coeff,2)
    assert val==r0-1
    return Q,r0,val


def test_expansions():
    count=0
    for d in range(3,8):
        for primes,ks in [((3,7,11),(2,1,1)),((3,7),(2,2)),((3,7),(3,2)),((3,7,11),(3,2,1)),((3,7,11,19),(2,1,1,1)),((3,7,11),(4,1,1)),((5,7,11,19),(2,2,1,1))]:
            if sum(ks)>d: continue
            weights=tuple(vp(p-1,2) for p in primes)
            b=min(cost(2,d,ks,weights,js) for js in vectors(ks) if sum(js))
            if b>comb(d,2): continue
            for js in vectors(ks):
                if sum(js)<3 or cost(2,d,ks,weights,js)!=b: continue
                if any(cost(2,d,ks,weights,ii)==b for ii in vectors(js) if 0<sum(ii)<sum(js)): continue
                for hs in product(*(range(j//2+1) for j in js)):
                    if not sum(hs): continue
                    Q,r0,val=exact_expansion(d,primes,ks,js,hs)
                    count+=1
                    if d==6 and primes==(3,7,11) and ks==(2,1,1):
                        assert (Q,r0,val)==(16,944,943)
    assert count>0
    print('exact faithful expansion checks:',count)


def test_full_c():
    count=0
    for d in range(4,15):
        for a in range(1,10):
            assert all(cost(2,d,(4,),(a,),(j,))>comb(d,2) for j in range(1,5))
            count+=1
    print('four-tag full-c checks:',count)

if __name__=='__main__':
    test_modules()
    test_expansions()
    test_full_c()
