#!/usr/bin/env python3
"""Exact diagnostics for the two-bayonet orientation and packing theorems.
Experiments are tests, not proofs of unbounded statements. Stdlib only.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb
import random
import sys
P,QB=Q(2,3),Q(1,3)

def ud(code):
    C=set(code)
    U={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    seen=set()
    while U:
        if '' in U:return False
        todo=U-seen
        if not todo:return True
        seen |= todo
        U=set()
        for r in todo:
            for w in C:
                if r.startswith(w): U.add(r[len(w):])
                if w.startswith(r): U.add(w[len(r):])
    return True

def factor(code,word):
    """All literal suffix positions of the flower NFA are reachable/coaccessible."""
    C=set(code)
    active={w[i:] for w in C for i in range(len(w))}
    for c in word:
        nxt=set()
        for r in active:
            if r[0]==c:
                if len(r)==1:nxt.update(C)
                else:nxt.add(r[1:])
        active=nxt
        if not active:return False
    return bool(active)

def other(x):return 'b' if x=='a' else 'a'
def spine(x,k,right):return x*k+other(x) if right else other(x)+x*k

def forbidden(left,right):
    a,l=left;b,r=right
    z=other(a);o=other(b)
    s=z*3+a*(l+1)+z*3
    if a!=b:s+=a*3
    return s+b*(r+1)+o*3

def special(x,A):
    z=other(x)
    return z*3+x*4+z*3+x*(A+2)+z*3

def words(K):
    return sorted({x*k+y+x*l for x,y in [('a','b'),('b','a')] for k in range(K) for l in range(K-k) if 1<=k+l<K})

def mass(C,p=P):
    return sum((p**w.count('a')*(1-p)**w.count('b') for w in C),Q(0))

def head(A,B,mask):
    s={spine('a',k,True) for k in range(2,A+1)}|{spine('b',k,True) for k in range(2,B+1)}
    for i,t in enumerate(('ab','ba')):
        if mask>>i&1:s.update([t+'a',t+'b'])
        else:s.add(t)
    return s

def complete_prefix(t,S):
    """Explicit right completion for each proper prefix of a head word."""
    if not t:return (),()
    if len(set(t))==1:
        x=t[0];y=other(x)
        if t+y in S: return (y*3+x,),(t+y,y*2+x)
        assert len(t)==1 and t+y*2 in S
        return (y*4+x,),(t+y*2,y*2+x)
    assert t in ('ab','ba') and t+'a' in S and t+'b' in S
    x=t[0];y=t[1]
    return (x*3+y,),(t+x,x*2+y)

def check_head(C,A,B,mask):
    S=head(A,B,mask)
    assert S<=C and ud(C)
    for w in S:
        for j in range(len(w)):
            t=w[:j];X,Y=complete_prefix(t,S)
            assert all(v in S for v in (*X,*Y)) and t+''.join(X)==''.join(Y)
    assert spine('a',A+1,True) not in C and spine('b',B+1,True) not in C
    groups={'a':[],'b':[]}
    for w in C-S:
        assert min(w.count(x) for x in 'ab')==1
        x='a' if w.count('b')==1 else 'b'
        d=A+1 if x=='a' else B+1
        assert w.count(x)>=d+1,(w,x,A,B)
        groups[x].append(w)
    for x,D in groups.items():
        y=other(x); d=A+1 if x=='a' else B+1
        start=B if x=='a' else A
        E=S|set(D)
        for k in range(start+1,start+7):
            E.add(spine(y,k,True))
            assert ud(E),(x,k,E)
        assert not factor(E,special(x,d-1))
        for p in (Q(1,5),Q(1,3),Q(1,2),Q(2,3),Q(4,5)):
            assert mass(D,p)<= (p if x=='a' else 1-p)**d
    return sum(map(len,groups.values()))

def greedy(r,W):
    s=[0]*(len(r)+1)
    for a,c in enumerate(r):s[a]+=c;s[a+1]+=c
    assert W%2==0 and W<=sum(c<<a for a,c in enumerate(s))-1
    count=0
    for a in range(len(s)-1,-1,-1):
        n=min(s[a],W>>a);s[a]-=n;W-=n<<a;count+=n
    assert W==0 and s[0]==1
    while len(s)>1 and s[-1]==0:s.pop()
    assert all(c>0 for c in s)
    return s,count

def fixed_slack(rows,H,T=None):
    """Exact construction via rank inventories and two-b position counts."""
    n=sum(rows.values());K=max((a+b for a,b in rows),default=0)
    if not n:return 0,1,0
    delta=1-sum((c*P**a*QB**b for (a,b),c in rows.items()),Q(0))
    assert P**H<=delta/2
    ws=Counter(); cheap=Counter(); high=Counter()
    for (a,b),c in rows.items():
        assert min(a,b)==1 and c>0
        ws[a+b]+=c<<a
        if b==1:high[a+b]+=c
        else:cheap[a+b]+=c
    r=[1]; cost=0
    for k in range(1,min(H,K)+1):
        r,c=greedy(r,ws[k]);cost+=c
    if K<H:return cost,1<<(K+1),0
    d=H-(len(r)-1);assert 0<=d<H
    r[-1]-=1
    while len(r)>1 and r[-1]==0:r.pop()
    assert all(c>0 for c in r)
    if T is None:T=max(2*H+2,48*(1<<(H+1)))
    used=0;late=0
    for k in range(H+1,K+1):
        if k<=T:W=ws[k]
        else:
            W=2*cheap[k]
            m=high[k]*(1<<(d+1));used+=m;late+=m
            assert used<=comb(k-H,2),(k,H,T,used)
            assert m*(1<<(k-d-2))==high[k]*(1<<(k-1))
        r,c=greedy(r,W);cost+=c
    return cost+late,1<<(d+1),late

def small():
    V=words(4);assert len(V)==16
    count=0; fc=0
    for mask in range(1<<len(V)):
        C={w for i,w in enumerate(V) if mask>>i&1}
        if not ud(C):continue
        count+=1
        L=[(x,k) for x in 'ab' for k in (2,3) if spine(x,k,False) not in C]
        R=[(x,k) for x in 'ab' for k in (2,3) if spine(x,k,True) not in C]
        for l,r in product(L,R):
            assert not factor(C,forbidden(l,r)),(C,l,r)
            fc+=1
    print('K<=4 UD dictionaries',count,'forbidden-factor checks',fc)

def canonical(n=500):
    rng=random.Random(117);extra=0
    for _ in range(n):
        A=rng.randint(4,12);B=rng.randint(4,12);mask=rng.randrange(4)
        S=head(A,B,mask);C=set(S)
        V2=[w for w in words(max(A,B)+8) if w not in S and w not in (spine('a',A+1,True),spine('b',B+1,True))]
        rng.shuffle(V2)
        for w in V2[:50]:
            if ud(C|{w}):C.add(w)
        extra+=check_head(C,A,B,mask)
    print('canonical-head cases',n,'extra words',extra)

def packing(n=100):
    rng=random.Random(118);late=0
    for _ in range(n):
        rows=Counter()
        for k in rng.sample(range(100,501),rng.randint(2,15)):
            rows[k-1,1]+=rng.randint(1,4)
        for k in rng.sample(range(10,301),rng.randint(1,8)):
            rows[1,k-1]+=rng.randint(1,5)
        c,m,l=fixed_slack(rows,H=2,T=40)
        assert c<=8*sum(rows.values()) and m<=8;late+=l
    print('fixed-slack symbolic constructions',n,'late pair leaves',late)

if __name__=='__main__':
    if not sys.argv[1:] or 'small' in sys.argv:small()
    if not sys.argv[1:] or 'canonical' in sys.argv:canonical()
    if not sys.argv[1:] or 'packing' in sys.argv:packing()
    print('PASS')
