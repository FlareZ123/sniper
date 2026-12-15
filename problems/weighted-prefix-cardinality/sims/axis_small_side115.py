#!/usr/bin/env python3
"""Exact finite replay for the small-side charge-rectangle theorem (A115).
The unbounded result is analytic; fixtures check literal UD, the charge
split, rectangle separation and constructed prefix inventories.
"""
from collections import Counter
import random
from axis_core_propagation115 import sp, realizations
from island_pressure115 import prefix_rectangles, first_defect, bnd, p, q


def head(X,Y,e):
    return ['a'*x+'b'+'a'*y for x in X for y in Y if x+y<e]


def decmap(X,Y):
    out={x+y:(x,y) for x in X for y in Y}
    assert len(out)==len(X)*len(Y)
    return out


def tilings(e):
    def walk(X,Y,n):
        if n==e:
            yield X,Y
            return
        sums={x+y for x in X for y in Y}
        if n in sums:
            yield from walk(X,Y,n+1)
        else:
            for i,j in ((X,Y),(Y,X)):
                I=i+[n]
                S={x+y for x in I for y in j}
                if len(S)!=len(I)*len(j): continue
                if i is X: yield from walk(I,j,n+1)
                else: yield from walk(j,I,n+1)
    yield from walk([0],[0],1)


def comparable(a,b):
    return a.startswith(b) or b.startswith(a)


def rho(R,L):
    if not R: return ''
    assert R[0]=='b'
    ex=list(map(len,R.split('b')[1:]))
    assert sum(ex)<=L
    return ''.join('a'*t+'b' for t in ex)


def split(w,e,L,dec):
    ex=list(map(len,w.split('b')))
    assert e<=sum(ex)<=e+L<2*e
    absent=[i for i,n in enumerate(ex) if n not in dec]
    if absent:
        assert len(absent)==1
        j=absent[0]; n=ex[j]; assert n>=e
        left='b'.join('a'*t for t in ex[:j]+[0]) if j else ''
        right='b'.join('a'*t for t in [0]+ex[j+1:]) if j<len(ex)-1 else ''
        assert w==left+'a'*n+right
        assert left.count('a')+right.count('a')<=L
        return 'pure',n,'a'*(n-e)+left[::-1],rho(right,L)
    xy=[dec[n] for n in ex]
    hs=[(j,xy[j][0],xy[j+1][1]) for j in range(len(ex)-1)
        if xy[j][0]+xy[j+1][1]>=e]
    assert len(hs)==1,(w,e,L,dec,hs)
    j,x,y=hs[0]; n=x+y
    left='b'.join('a'*t for t in ex[:j]+[xy[j][1]])
    right='b'.join('a'*t for t in [xy[j+1][0]]+ex[j+2:])
    assert xy[j+1][0]==0
    assert w==left+'a'*x+'b'+'a'*y+right
    assert left.count('a')+right.count('a')<=L
    return 'charge',n,'a'*(n-e)+'b'+left[::-1],rho(right,L)


def pack(C,e,L):
    assert sp(C) and 0<=L<e
    C0=[w for w in C if w.count('a')<e]
    assert all(w.count('b')==1 for w in C0)
    assert sorted(w.count('a') for w in C0)==list(range(e))
    X=sorted(len(w)-1 for w in C0 if w.endswith('b'))
    Y=sorted(len(w)-1 for w in C0 if w.startswith('b'))
    assert X[0]==Y[0]==0
    assert all(x==0 or x>L for x in X)
    assert all(t in Y for t in range(L+1))
    dec=decmap(X,Y)
    assert set(C0)==set(head(X,Y,e))
    assert all(t in dec for t in range(e))
    W=[w for w in C if e<=w.count('a')<=e+L]
    rows=[split(w,e,L,dec) for w in W]
    for i,(tag,n,l,r) in enumerate(rows):
        for tag2,n2,l2,r2 in rows[i+1:]:
            assert not (comparable(l,l2) and comparable(r,r2)), (W,rows)
        if tag=='pure' and l=='a'*(n-e):
            # A missing initial run cannot precede a later represented sum.
            assert not any(n<=t<=e+L for t in dec)
    P=['a'*t+'b' for t in range(e)]
    if rows:
        P+=['a'*e+w for w in prefix_rectangles([(l,r) for _,_,l,r in rows])]
    hist=lambda V:Counter((w.count('a'),w.count('b')) for w in V)
    assert hist(P)==hist(C0+W)
    assert all(w.count('b')>=1 for w in P)
    assert len(P)==len(set(P))
    assert not any(u!=v and v.startswith(u) for u in P for v in P)
    return P,rows


def first_type_pressure(C,e,X,Y):
    assert first_defect(C)==(e,1)
    dec=decmap(X,Y)
    if e in dec:
        x,y=dec[e]; assert x>0 and y>0
        u='a'*x+'b'+'a'*y; j=1
    else:
        u='a'*e; j=0
    assert realizations(C,u)==0
    delta=1-sum(p**w.count('a')*q**w.count('b') for w in C)
    assert delta>=bnd(e)*p**e*q**j/324
    if not any('bb' in w.strip('b') for w in C):
        assert delta>=bnd(e)*p**e*q**j/36
    return j


def candidates(e,L):
    for r in (1,2):
        for A in range(e,e+L+1):
            if r==1:
                for i in range(A+1): yield 'a'*i+'b'+'a'*(A-i)
            else:
                for i in range(A+1):
                    for j in range(A-i+1):
                        yield 'a'*i+'b'+'a'*j+'b'+'a'*(A-i-j)


def run():
    rng=random.Random(11523)
    count=noncanonical=mixed=real_large=represented=unrepresented=0
    large_example=None
    for e in range(3,13):
        ts=list(tilings(e))
        for L in range(1,min(5,e-1)+1):
            available=[(X,Y) for X,Y in ts if all(x==0 or x>L for x in X)]
            if not available: continue
            U=list(candidates(e,L))
            for _ in range(45):
                X,Y=rng.choice(available); C=head(X,Y,e)
                assert sp(C)
                for w in rng.sample(U,min(50,len(U))):
                    if sp(C+[w]): C.append(w)
                P,rows=pack(C,e,L)
                count+=1
                noncanonical+=bool(len(X)>1 and len(Y)>1)
                mixed+=len(set(tag for tag,*_ in rows))==2
                # Delete degree-e words to test actual first defect e.
                D=[w for w in C if w.count('a')!=e]
                j=first_type_pressure(D,e,X,Y)
                represented+=j; unrepresented+=1-j
    for m in range(18,27):
        for e,L in ((m+1,16),(2*m,13)):
            X=[0,m];Y=list(range(m));C0=head(X,Y,e)
            assert sp(C0)
            for _ in range(5):
                C=C0[:]
                for _ in range(35):
                    A=rng.randint(e+1,e+L);r=rng.choice((1,2))
                    cuts=sorted(rng.randrange(A+1) for _ in range(r))
                    I=[0]+cuts+[A];w='b'.join('a'*(j-i) for i,j in zip(I,I[1:]))
                    if w not in C and sp(C+[w]): C.append(w)
                j=first_type_pressure(C,e,X,Y)
                represented+=j; unrepresented+=1-j
                P,rows=pack(C,e,L)
                real_large+=1
                if len(C)>e and large_example is None: large_example=(e,C[e:])
    assert bnd(5)/972>=p**17 and bnd(7)/324>=p**14
    assert bnd(4)/108>=p**12 and bnd(4)/36>=p**9
    # Naive projections and raw right prefix order can fail.
    assert sp(head([0,3],[0,1,2],5)+['abaaabaa','aaaabaab'])
    assert sp(head([0,2],[0,1],3)+['aabab','aababa'])
    print('small fixtures',count,'packed',count,'noncanonical',noncanonical,'mixed',mixed)
    print('large noncanonical actual-first-defect fixtures',real_large,'example',large_example)
    print('first-defect pressure fixtures',represented,'represented',unrepresented,'unrepresented')
    print('PASS: charge and pure splits, exact Parikh prefix outputs')

    # Arbitrary-rank near-window theorem, distinct from rank-two pressure.
    rng2=random.Random(1155);count2=high=0
    for e in range(3,13):
        for L in range(1,min(4,e-1)+1):
            ts=[(X,Y) for X,Y in tilings(e) if all(x==0 or x>L for x in X)]
            for _ in range(8):
                X,Y=rng2.choice(ts); C=head(X,Y,e)
                for _ in range(40):
                    A=rng2.randint(e,e+L);r=rng2.randint(1,5)
                    cuts=sorted(rng2.randrange(A+1) for _ in range(r))
                    I=[0]+cuts+[A];w='b'.join('a'*(j-i) for i,j in zip(I,I[1:]))
                    if w not in C and sp(C+[w]): C.append(w)
                P,rows=pack(C,e,L);count2+=1
                high+=sum(w.count('b')>2 for w in C)
                D=[w for w in C if w.count('a')!=e]
                d=max(w.count('b') for w in D);j=int(e in decmap(X,Y))
                delta=1-sum(p**w.count('a')*q**w.count('b') for w in D)
                assert delta>=p**e*q**(2*d+2+j)
    assert count2==296 and high==268
    print('arbitrary high rank fixtures',count2,'words with B>2',high)


if __name__=='__main__': run()
