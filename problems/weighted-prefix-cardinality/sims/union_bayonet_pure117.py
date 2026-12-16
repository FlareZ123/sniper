#!/usr/bin/env python3
"""Exact diagnostics for the min-one + both-pure-markers packing theorem.
No finite test is used as a proof of the analytic compactness or slack lemmas.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb
import random

P,QB=Q(2,3),Q(1,3)

def ud(code):
    C=set(code)
    R={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)}
    seen=set()
    while R:
        if '' in R:return False
        key=frozenset(R)
        if key in seen:return True
        seen.add(key)
        R={y[len(x):] for x in R for y in C if y.startswith(x)}|{x[len(y):] for x in R for y in C if x.startswith(y)}
    return True

def profile(code):
    c,m=Counter(),Counter();h=g=0
    for w in code:
        a,b=w.count('a'),w.count('b');k=len(w)
        if b==0:assert not h;h=k
        elif a==0:assert not g;g=k
        elif b==1:c[k]+=1
        else:assert a==1;m[k]+=1
    return c,m,h,g

def weights(c,m,h,g):
    K=max([h,g,*c,*m,0]);return [0]+[(c[k]+2*(k==h))*2**(k-1)+2*m[k]+(k==g) for k in range(1,K+1)]

def expand(f):
    a=[0]*(len(f)+1)
    for r,n in enumerate(f):a[r]+=n;a[r+1]+=n
    return a

def take(f,W):
    x=[0]*len(f)
    for r in range(len(f)-1,-1,-1):
        x[r]=min(f[r],W>>r);f[r]-=x[r];W-=x[r]<<r
    return x,W

def greedy(W):
    F=[[1]];X=[[]]
    for k in range(1,len(W)):
        f=expand(F[-1]);x,rem=take(f,W[k])
        if rem:return None
        X.append(x);F.append(f)
    return F,X

def mass(c,m,h,g):
    return sum((n*P**(k-1)*QB for k,n in c.items()),Q(0))+sum((n*P*QB**(k-1) for k,n in m.items()),Q(0))+(P**h if h else 0)+(QB**g if g else 0)

def split_check(c,m,h,g,H,T,R):
    W=weights(c,m,h,g);K=len(W)-1
    assert K>H and R<H
    F,X=greedy(W);f=F[H]
    assert sum(f[R+1:])>0
    r=max(i for i in range(R+1,H+1) if f[i]);j=H-r
    U=[n if i<=R else 0 for i,n in enumerate(f)]
    V=[n if i>R else 0 for i,n in enumerate(f)];V[r]-=1
    V[H]=0 # discard other pure-a root, if any
    mid=0
    for k in range(H+1,min(T,K)+1):
        V=expand(V);n=c[k]+2*(k==h);x,rem=take(V,n*2**(k-1));assert rem==0
        mid+=sum(x)
    pairs=0
    for k in range(T+1,K+1):
        n=c[k]+2*(k==h);pairs+=n*2**(j+1)
        assert pairs<=comb(k-H,2)
        assert n*2**(k-1)==n*2**(j+1)*2**(k-j-2)
    S=sum(n-n%2 for k,n in m.items() if k>H)
    low=0
    if S<=H:
        for k in range(H+1,K+1):
            L=2*m[k]+(k==g);assert L<2**(k-1)
            x,rem=take(X[k].copy(),L);assert rem==0
            assert all(not x[i] for i in range(R+1,len(x)))
            low+=sum(x)
        branch='small'
    else:
        assert not g or g>H
        for k in range(H+1,K+1):
            U=expand(U);L=2*m[k]+(k==g)
            for i in range(L.bit_length()):
                if (L>>i)&1:
                    assert U[i]>0;U[i]-=1;low+=1
        branch='large'
    return branch,mid,pairs,low

def factor(C,pat):
    C=tuple(C);starts={(i,0) for i in range(len(C))}
    states={(i,j) for i,w in enumerate(C) for j in range(len(w))}
    for ch in pat:
        nxt=set()
        for i,j in states:
            if C[i][j]==ch:
                if j+1==len(C[i]):nxt.update(starts)
                else:nxt.add((i,j+1))
        states=nxt
        if not states:return False
    return bool(states)

def check():
    rng=random.Random(11720261214)
    # Exhaustive small dyadic residue extractions.
    residues=0
    for k in range(1,8):
        for counts in product(range(4),repeat=k+1):
            total=sum(n<<r for r,n in enumerate(counts));L=total%(2**k)
            x,rem=take(list(counts),L);assert rem==0
            assert sum(n<<r for r,n in enumerate(x))==L
            residues+=1
    # Literal feasible prefix examples exercise both carry-savings branches,
    # with pure-a markers in the early middle and late pair regions.
    branches=Counter();middle=late=cheap=0
    for it in range(240):
        H=10;R=7;T=36;h=rng.randrange(24,100);g=rng.randrange(65,110)
        C={'a'*h,'b'*g}
        ni=rng.randrange(1,min(15,h-2)+1)
        for i in rng.sample(range(2,h),ni):
            k=max(i+1,rng.randrange(22,120));C.add('a'*i+'b'+'a'*(k-i-1))
        # Small savings: one cheap word at each distinct level. Large:
        # clustered demand has many equal-rank binary carries.
        if it%2:
            js=rng.sample(range(2,g),rng.randrange(25,41));k=max(js)+rng.randrange(1,10)
            for j in js:C.add('b'*j+'a'+'b'*(k-j-1))
        else:
            js=rng.sample(range(2,g),rng.randrange(1,9))
            for z,j in enumerate(js):
                k=120+z;C.add('b'*j+'a'+'b'*(k-j-1))
        assert ud(C)
        c,m,h,g=profile(C);assert c[2]+sum(m.values())+(h==1)<=g
        assert sum(c.values())+(g==1)<=h
        br,mi,la,lo=split_check(c,m,h,g,H,T,R);branches[br]+=1;middle+=mi;late+=la;cheap+=lo
    # Nonprefix literal UD tests and all-bias endpoint budgets.
    words=[''.join(t) for k in range(2,9) for t in product('ab',repeat=k) if min(t.count('a'),t.count('b'))==1]
    literal=0;feasible=0
    for it in range(350):
        h=rng.randrange(1,9);g=rng.randrange(1,9);C={'a'*h,'b'*g}
        assert ud(C)
        for w in rng.sample(words,45):
            if ud(C|{w}):C.add(w)
        c,m,h,g=profile(C)
        assert c[2]+sum(m.values())+(h==1)<=g
        assert sum(c.values())+(g==1)<=h
        assert mass(c,m,h,g)<=1
        literal+=1;feasible+=greedy(weights(c,m,h,g)) is not None
    # Near-complete canonical heads with both pure markers; finite opposite
    # spine extensions test the forbidden factor when h>A+2.
    holes=0
    for it in range(100):
        A=rng.randrange(21,32);B=rng.randrange(21,32)
        h=A+rng.randrange(3,30)
        S={'a'*i+'b' for i in range(1,A+1)}|{'b'*i+'a' for i in range(1,B+1)}
        extras=set()
        for i in range(A+2,h):
            if rng.randrange(3)==0:extras.add('a'*i+'b'+'a'*rng.randrange(5))
        C=S|extras|{'a'*h}|{'b'*i+'a' for i in range(B+1,B+9)}
        assert ud(C)
        pat='bbb'+'aaaa'+'bbb'+'a'*(A+2)+'bbb'
        assert not factor(C,pat)
        rel=P**(h-A-1)+sum((P**(w.count('a')-A-1)*QB for w in extras),Q(0))
        assert 1-rel>=P**5*QB**9/24
        holes+=1
    # Exact canonical complete-prefix profiles, including short pure axes
    # and both possible tag refinements. Verify the compactness head bound
    # in this explicit complete family, and forest relative scaling.
    complete=0;forest=0
    for h in range(1,25):
        for g in range(1,25):
            for ta,tb in product(range(2),repeat=2):
                C={'a'*h,'b'*g}|{'a'*i+'b' for i in range(1,h)}|{'b'*i+'a' for i in range(1,g)}
                for t,flag in [('ab',ta),('ba',tb)]:
                    if flag and t in C:C.remove(t);C.update([t+'a',t+'b'])
                c,m,_,_=profile(C);assert mass(c,m,h,g)==1
                assert sum(c.values())+(g==1)==h
                assert c[2]+sum(m.values())+(h==1)==g
                assert max(c,default=0)<=h+6
                assert max(m,default=0)<=g+6
                complete+=1
    for _ in range(3000):
        e=rng.randrange(1,40);k=e+rng.randrange(0,100);s=rng.randrange(1,100)
        assert (2**e)*(s*2**(k-e))==s*2**k;forest+=1
    print('dyadic_residues',residues,'split_branches',dict(branches),'middle_leaves',middle,'late_pair_leaves',late,'cheap_leaves',cheap)
    print('literal_UD',literal,'greedy_feasible',feasible,'forbidden_holes',holes,'complete_profiles',complete,'forest_identities',forest,'PASS')

if __name__=='__main__':check()
