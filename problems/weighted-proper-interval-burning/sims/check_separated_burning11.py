#!/usr/bin/env python3
"""Exact diagnostics for the separated-heavy promise-hardness construction.

The proof is analytic; this script checks literal periodic arms, phase
packing and forced guard, separators, and complete compressed YES covers.
No third-party packages. Indices of path vertices are zero-based.
"""
from bisect import bisect_left
from collections import Counter
from itertools import product
from random import Random


def periodic_count(l, r, G):
    return 0 if r < l else r // G - (l - 1) // G


def periodic_legal(p, k, t, G):
    return (periodic_count(p + 1, p + k, G) <= t
            and periodic_count(p + k, p + 2*k - 1, G) <= t)


def capable_order(a, b, G):
    """All period-G-capable slots in an order starting at phase 1."""
    d = b - a
    h = G // 2
    assert G == 2*h and h >= 2
    order, lower_middle, upper_middle, final = [], [], [], []
    for s in range(a):
        t = s // d
        # k < Gt: 2t complete h-blocks, all phases legal.
        for start in range(0, G*t, h):
            for j in range(h//2):
                order += [(start+j, s), (start+h-1-j, s)]
            if h % 2:
                lower_middle.append((start+h//2, s))
    assert len(lower_middle) % 2 == 0
    order += lower_middle
    for s in range(a):
        t = s // d
        base = G*t
        # phase 1 -> 0 -> 1.
        order += [(base+h-1, s), (base+h, s)]
        for j in range(1, h-1):
            jp = h-1-j
            if j < jp:
                order += [(base+j, s), (base+jp, s)]
            elif j == jp:
                upper_middle.append((base+j, s))
        final.append((base, s))
    order += upper_middle  # pairs, then possibly one unmatched middle
    order += final        # all phase-flexible
    expected = {(k,s) for s in range(a)
                for k in range(G*(s//d)+h+1)}
    assert len(order) == len(expected) and set(order) == expected
    p = 1
    for k,s in order:
        assert periodic_legal(p,k,s//d,G)
        p += 2*k+1
    P0 = sum((G*(s//d)+h+1)**2 for s in range(a))
    assert p == P0+1
    # Reflect the entire order: the next start has phase zero.
    p = -P0
    for k,s in reversed(order):
        assert periodic_legal(p,k,s//d,G)
        p += 2*k+1
    assert p == 0
    return list(reversed(order)), P0


def count(heavy, l, r):
    return 0 if r < l else bisect_left(heavy,r+1)-bisect_left(heavy,l)


def legal(heavy, p, k, t):
    return (count(heavy,p+1,p+k)<=t
            and count(heavy,p+k,p+2*k-1)<=t)


def build(a,b,g,X,Y,Z):
    """Compressed instance. X,Y,Z positive, distinct, balanced, and
    listed in a YES matching order X[i]+Y[i]=Z[i]."""
    assert len(X)==len(Y)==len(Z) and len(X)>0
    assert all(x+y==z for x,y,z in zip(X,Y,Z))
    assert len(set(X+Y+Z))==3*len(X)
    X,Y,Z = [[4*v for v in A] for A in (X,Y,Z)]
    d=b-a; T=(a-1)//d; q=a-d*T
    h=2*T*g+g+5; G=2*h; K=G*T+h+1
    U=G*(2*T+1)
    assert 2*K+1==U+3
    prefix,P0=capable_order(a,b,G)
    guard=(K,d*T)
    P=max(X+Y+Z); D=4*(P+1); C=4*(D+P+K+g+1)
    L=2*C+D+P+2
    top=[(k,s) for k in range(K,L) for s in range(d*T,a)
         if (k,s)!=guard]
    Q=q*(L-K)-1; V=q*(L*L-K*K)-(2*K+1)
    assert len(top)==Q and sum(2*k+1 for k,s in top)==V
    wanted=[(C+x,d*T) for x in X]+[(C+D+y,d*T) for y in Y]
    assert len(set(wanted))==2*len(X) and set(wanted)<=set(top)
    filler=[r for r in top if r not in set(wanted)]
    blocks=[]
    for x,y,z in zip(X,Y,Z):
        slots=[(C+x,d*T),(C+D+y,d*T)]
        length=2*(2*C+D+z)+2
        assert sum(2*k+1 for k,s in slots)==length
        blocks.append((length,True,slots))
    blocks += [(2*k+1,False,[(k,s)]) for k,s in filler]
    assert sum(length for length,_,_ in blocks)==V
    core=P0+2*K+1
    # Initial run: phase zero at P0; last three guard vertices light.
    heavy=list(range(P0%G,P0+U,G))
    p=core; nominal_cuts=[]
    for length,var,_ in blocks:
        heavy += [p+j*g for j in range(T+1)]
        if var and T:
            heavy.append(p+2*C)
        heavy += [p+length-j*g for j in range(T,0,-1)]
        p+=length
        nominal_cuts.append(p)
    pad=p
    heavy += [pad+j*g for j in range(T+1)]
    assert len(heavy)==len(set(heavy)) and heavy==sorted(heavy)
    assert all(y-x>=g for x,y in zip(heavy,heavy[1:]))
    E=(d+a-1)//a
    M=max(L+1,E*len(heavy))
    n=a*M*M
    assert n>pad+T*g and n-pad>=2*L+1
    assert 2*E*len(heavy)<=2*M+1
    # Literal departure tests of every prefix and core slot.
    used=set()
    p=0
    for k,s in prefix+[guard]:
        assert legal(heavy,p,k,s//d)
        assert (k,s) not in used
        used.add((k,s)); p+=2*k+1
    assert p==core
    for length,_,slots in blocks:
        start=p
        for k,s in slots:
            assert legal(heavy,p,k,s//d)
            assert (k,s) not in used
            used.add((k,s)); p+=2*k+1
        assert p==start+length
    assert p==pad
    firstpad=(L,d*T)
    assert legal(heavy,p,L,T) and firstpad not in used
    used.add(firstpad); p+=2*L+1
    assert p>heavy[-1]
    # The rest of the padding is all light. Verify exact remaining
    # capacity without expanding it or enumerating its O(M) slots.
    assert sum(2*k+1 for k,s in used)==p
    assert n-p==a*M*M-sum(2*k+1 for k,s in used)
    assert all(0<=k<M and 0<=s<a for k,s in used)
    return dict(a=a,b=b,g=g,G=G,T=T,K=K,P0=P0,L=L,M=M,n=n,
                heavy=heavy,core=core,pad=pad,tiles=len(used),
                cuts=nominal_cuts)


def compressed_sweep(a,b,n,heavy,H):
    """Literal greedy using binary searches and prefix mass formula."""
    def t(i):
        return a*i+(b-a)*bisect_left(heavy,i)
    def ub(v):
        # largest prefix index i in [0,n] with t(i)<=v
        lo,hi=0,n+1
        while hi-lo>1:
            m=(lo+hi)//2
            if t(m)<=v: lo=m
            else: hi=m
        return lo
    p=0
    for r in range(H):
        c=ub(t(p+1)+r)-1
        e=min(n,ub(t(c)+r)+1)
        assert e>p
        p=e
        if p==n: return True
    return False


def main():
    phase_tests=0
    for G in range(4,42,2):
        h=G//2
        for t in range(7):
            for k in range(G*(t+1)+2):
                j=k-G*t
                for p in range(G):
                    expect=(j<=0 or (0<j<=h and p<=G-2*j))
                    assert periodic_legal(p,k,t,G)==expect
                    phase_tests+=1
    packs=packed_tiles=0
    for a in range(1,11):
        for b in range(a+1,a+8):
            for G in range(4,40,2):
                slots,P0=capable_order(a,b,G)
                packs+=1;packed_tiles+=len(slots)
    guards=separators=0
    for T in range(5):
        for g in range(2,11):
            h=2*T*g+g+5; G=2*h; K=G*T+h+1; U=G*(2*T+1)
            # Guard's continuation and first marker of the next core.
            heavy=list(range(-2*G,U,G))+[U+3]
            # Every purported last-run-covering noncapable tile with
            # start in the last two periods of the prefix (or at 0).
            # Earlier starts have even more internal marks.
            for p in sorted(set(range(-min(2*G,12),1)) | {-G,-2*G,-G+1,-G-1}):
                for t in range(T+1):
                    lo=max(G*t+h+1,(U-1-p+1)//2)
                    # Beyond this upper endpoint the first core mark
                    # is internal, and no new legal possibility exists.
                    hi=max(lo,K+G)
                    for k in sorted({lo,hi,K-1,K,K+1} | set(range(lo,min(hi,lo+15)+1))):
                        if k<lo or k>hi or p+2*k<U-1: continue
                        assert legal(heavy,p,k,t)==(p==0 and k==K and t==T)
                        guards+=1
            # Separator: all marks from -Tg to Tg, cuts strictly
            # between the light endpoints -Tg-1 and Tg+1.
            marks=list(range(-T*g,T*g+1,g))
            for cut in range(-T*g,T*g+2):
                left=count(marks,-T*g,cut-2) # exclude left endpoint
                right=count(marks,cut+1,T*g) # exclude right start
                for tl,tr in product(range(T+1),repeat=2):
                    assert (left<=tl and right<=tr)==(cut in (0,1) and tl==tr==T)
                    separators+=1
    rng=Random(471102)
    builds=used_tiles=marks=sweeps=0
    for a,b in [(1,2),(2,3),(3,4),(4,5),(5,7),(6,11),(2,9),(1,7)]:
        for g in [2,3,7,17]:
            for m in [1,2,4]:
                while True:
                    X=rng.sample(range(1,30),m)
                    Y=rng.sample(range(31,90),m)
                    Z=[x+y for x,y in zip(X,Y)]
                    if len(set(X+Y+Z))==3*m: break
                I=build(a,b,g,X,Y,Z)
                builds+=1;used_tiles+=I["tiles"];marks+=len(I["heavy"])
                if a==1 and b==2 and m==1 and g<=3:
                    assert compressed_sweep(a,b,I["n"],I["heavy"],a*I["M"]+1)
                    sweeps+=1
    print("PASS",phase_tests,"literal phase/capability tests;",
          packs,"phase packs;",packed_tiles,"capable slots;",
          guards,"forced-guard tests;",separators,"separator tests;",
          builds,"compressed complete YES covers;",used_tiles,
          "prefix/core/pad-first tiles;",marks,"separated heavy marks;",
          sweeps,"literal compressed B+1 sweeps")

if __name__=="__main__":
    main()
