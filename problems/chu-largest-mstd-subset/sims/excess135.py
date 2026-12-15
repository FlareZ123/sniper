#!/usr/bin/env python3
"""Exact regression for the fixed-hole excess exponent and four-digit family.

No random sampling; tests are finite diagnostics, not the proof of the theorem.
"""
from itertools import combinations, product


def sum_mask(A, B):
    mask = sum(1 << z for z in B)
    out = 0
    for a in A:
        out |= mask << a
    return out


def digit_sets(a, b, c, d):
    """L uses adjacent digit pairs; R uses outer and inner pairs."""
    H = a*b*c*d
    L = set(range(a*b)) | {a*b*i for i in range(c*d)}
    R = {i+a*b*c*j for i in range(a) for j in range(d)} | {a*i for i in range(b*c)}
    P = {x+a*y+a*b*z+a*b*c*w for x in range(1,a) for y in range(1,b)
         for z in range(1,c) for w in range(1,d)}
    return H, L, R, P


def check_radices(a, b, c, d):
    H,L,R,P = digit_sets(a,b,c,d)
    full = (1 << H)-1
    assert len(L) == a*b+c*d-1
    assert len(R) == a*d+b*c-1
    assert sum_mask(L,L)&full == full
    assert sum_mask(R,R)&full == full
    assert sum_mask(L,R)&full == full ^ sum(1 << z for z in P)
    h=2*H-len(L)-len(R)
    assert len(P)==(a-1)*(b-1)*(c-1)*(d-1)
    if a==b==c==d:
        r=a
        assert h==2*(r*r-1)**2
        assert h-2*len(P)==8*r*(r-1)**2
    return H,L,R,P,h


def fringe_data(n, A):
    lo=min(A); hi=max(A); A={a-lo for a in A}; N=hi-lo+1; h0=N-len(A)
    full=(1 << (2*N-1))-1
    S=sum_mask(A,A)
    D=sum_mask(A,{N-1-a for a in A})
    s=(full ^ S).bit_count()
    P={N-1-d for d in range(1,N) if not (D >> (N-1+d)&1)}
    c=len(P)
    h=n-len(A); E=S.bit_count()-D.bit_count(); delta=h-E
    assert E==2*c-s and 2*c<=h0
    assert delta>0 and 80**4*delta**4>=h**3
    if not P:
        return E
    m=max(P)
    assert m<h0 and 4*h0<=N
    L={x for x in A if x<=m};R={N-1-x for x in A if N-1-x<=m}
    LR=sum_mask(L,R)
    B=L&R; C={i for i in range(m+1) if LR>>i&1}; U=C-B
    assert P==set(range(m+1))-C
    assert len(U)<=h0-2*c
    inv=[sum(b+p<=m and b+p not in B for b in B) for p in range(m+1)]
    LL=sum_mask(L,L)
    sL=sum(not (LL>>p&1) for p in range(m+1))
    assert sL<=s
    for p,v in enumerate(inv):
        if LL>>p&1:
            assert v<=2*len(U)
    assert sum(inv)<=(2*len(U)+sL)*(m+1)<=2*delta*h
    # The finite sumset lemma, on the actual prefix chosen by the proof.
    if c>=2:
        j=c//2;k=sorted(P)[j-1];t=k//2
        X={x for x in L if x<=t};Y={y for y in R if y<=t}
        xy=sum_mask(X,Y).bit_count(); xx=sum_mask(X,X).bit_count(); yy=sum_mask(Y,Y).bit_count()
        assert xy**2>=xx*len(Y) and xy**2>=yy*len(X)
        assert xy<=len({z for z in C if z<=k})
        assert len({z for z in B if z<=k})*(c-j)<=sum(inv)
    return E


def family(h, n):
    assert h>=256 and n>=4*h
    r=2
    while 2*(r*r-1)**2<h:r+=1
    H,L,R,P=digit_sets(r,r,r,r)
    m=0;holes=0
    while m<H:
        step=2-(m in L)-(m in R)
        if holes+step>h:break
        holes+=step;m+=1
    pad=h-holes
    assert 0<=pad<=1 and holes>=m
    L={x for x in L if x<m}|set(range(m,2*h))
    R={x for x in R if x<m}|set(range(m,2*h))
    if pad:L.remove(2*m)
    assert 4*h-len(L)-len(R)==h
    A=L|{n-1-x for x in R}|set(range(2*h,n-2*h))
    assert len(A)==n-h
    e=fringe_data(n,A)
    assert sum_mask(A,A).bit_count()==2*n-1
    assert e==2*sum(z<m for z in P)
    assert h-e<=8*r*(r-1)**2+1
    assert (h-e)**4<=7**4*h**3
    return e,r,m,pad


def critic_witness():
    m=295; X={0,2,3,5,6,9,11,12,14};Y={0,1,3,5}
    L={i for i in range(m+1) if i%15 in (8,12) or i in X}
    R={i for i in range(m+1) if i%3==0 or i in Y}
    h=2*(m+1)-len(L)-len(R);n=4*h
    A=L|set(range(m+1,n-1-m))|{n-1-i for i in R}
    def miss(A,B):
        M=sum_mask(A,B)
        return {i for i in range(m+1) if not (M>>i&1)}
    assert miss(L,L)=={1} and not miss(R,R)
    P=miss(L,R)
    assert P=={i for i in range(22,296) if i%15 in (1,4,7,10)} and len(P)==74
    assert (h,n,fringe_data(n,A))==(444,1776,147)
    return h,n


def main():
    radices=0
    for a,b,c,d in product(range(2,7),repeat=4):
        check_radices(a,b,c,d);radices+=1
    print('mixed-radix identities:',radices,flush=True)
    # Full literal finite sets, including omitted endpoints.
    subsets=0
    for h in range(1,5):
        n=4*h
        for holes in combinations(range(n),h):
            fringe_data(n,set(range(n))-set(holes));subsets+=1
    print('literal exhaustive inversion regressions:',subsets,flush=True)
    # Every padding parity on a contiguous band, plus exact radix boundaries.
    hs=set(range(256,701))
    for r in range(4,10):
        center=2*(r*r-1)**2
        hs.update(range(center-2,center+3))
    padcases=0
    for h in sorted(hs):
        e,r,m,pad=family(h,4*h);padcases+=pad
        if h in (256,450,451,700):
            assert family(h,4*h+7)==(e,r,m,pad)
    print('all-hole family cases:',len(hs),'single-hole padding cases:',padcases,flush=True)
    print('Critic witness:',critic_witness())
    print('PASS: exact arithmetic and literal sets; unbounded exponent is analytic')

if __name__=='__main__':main()
