#!/usr/bin/env python3
"""All-order P46 admissible-mask criterion, exact counts, canonical witnesses.

The criterion and count are analytic theorems in the companion manuscript.
The tests below are independent finite diagnostics, not the proof.
"""
from collections import Counter
from math import comb
from random import Random
import argparse


def factors(word):
    """Dyck factors as half-open ranges, treating every non-L as a downstep.
    Return None if a positive-height unfinished Dyck factor remains.
    """
    h=0; start=0; out=[]
    for i,c in enumerate(word):
        if c=='L': h+=1
        elif h: h-=1
        else:
            out.append((start,i)); start=i+1
    if h: return None
    out.append((start,len(word)))
    return out


def data(mask):
    if len(mask)%2 or any(c not in 'LX' for c in mask): return None
    d=len(mask)//2-mask.count('L')
    if d<0: return None
    f=factors(mask)
    if f is None or len(f)!=2*d+1: return None
    return d,f,tuple((b-a)//2 for a,b in f)


def support_case(s):
    """Return (first nonempty after 0, last odd before first even), or None.
    q is used only when r is odd; the no-extra case is (None,None).
    """
    r=next((i for i in range(1,len(s)) if s[i]),None)
    if r is None or r%2==0: return r,r
    q=r
    for i in range(r+1,len(s)):
        if s[i]:
            if i%2==0: break
            q=i
    return r,q


def admissible(mask):
    a=data(mask)
    if a is None: return False
    d,_,s=a
    if d==0: return True
    if s[0]==0: return False
    if s[0]>=2: return True
    r,q=support_case(s)
    return r is None or r%2==0 or (r<d and q<=2*d-r-2)


def catalan_power(m,k):
    if k<0: return 0
    if m==0: return int(k==0)
    return m*comb(2*k+m,k)//(2*k+m)


def mask_count(n,k):
    if not 0<=k<=n: return 0
    if k==0: return int(n==0)
    d=n-k
    f=catalan_power
    ans=f(2*d+1,k)-f(2*d,k)
    ans-=sum(f(j+1,k-1)-f(j,k-1) for j in range(1,d+1,2))
    m=d//2
    for j in range(m):
        p=d-1-2*j
        ans-=(m-j)*(f(p+2,k-1)-2*f(p+1,k-1)+f(p,k-1))
    return ans


def physical(word):
    occupied=set(); colors=[]; n=len(word)//2
    for a in word:
        p=a
        while p in occupied:p+=1
        occupied.add(p)
        colors.append('L' if p==a else 'U' if p<=n else 'H')
    return ''.join(colors)


def project(w): return w.replace('U','X').replace('H','X')


def canonical(w): return 'HU' not in w.replace('L','')


def witness(mask):
    """Construct an actual Stirling permutation whose every insertion stage
    is canonical. Uses the manuscript's explicit reverse schedule (no search).
    """
    if not admissible(mask): return None
    w=mask; ops=[]
    def remove(i,kind):
        nonlocal w
        d=len(w)//2-w.count('L')
        if kind=='A':
            assert w[i:i+2]=='LX' and w[:i].count('X')==d
        else:
            assert w[i:i+2]=='XX' and w[:i].count('X')>=d
        ops.append((kind,i)); w=w[:i]+w[i+2:]
        assert data(w) is not None
    def bmerge(j,middle_only=False):
        d,f,s=data(w); a,b=f[j]
        rj=j+sum(s[:j+1]); assert 0<=j<=2*d-2
        if not middle_only and s[j] and rj>d:
            remove(b-1,'B')
        else:
            assert not s[j+1] and rj+1>d
            remove(b,'B')
    def tail():
        d,f,s=data(w); j=2*d-2
        if not s[j] and s[j+1]: j-=1
        bmerge(j)
    while w:
        d,f,s=data(w)
        if d==0:
            remove(w.index('X')-1,'A'); continue
        assert s[0]>0
        if s[0]>=2:
            if d==1: bmerge(0)
            else: tail()
            continue
        r,q=support_case(s)
        if r is None or r%2==0:
            tail();continue
        assert r<d and q<=2*d-r-2
        m=(q-r)//2; t=d-r-1
        for _ in range(t-m): tail()
        for ell in range(m): bmerge(q-2-2*ell,True)
        d,f,s=data(w); assert d==r+1
        while s[r]:
            a,b=f[r]; i=w.index('X',a,b)-1
            remove(i,'A'); d,f,s=data(w)
        r2,_=support_case(s); assert r2 is None or r2%2==0
    word=[]; color=''
    for m,(kind,i) in enumerate(reversed(ops),1):
        word[i:i]=[m,m]
        h=color.find('H'); h=len(color) if h<0 else h
        if kind=='A':
            assert i<=h
            color=color[:i]+'LH'+color[i:]
        else:
            assert h<i
            color=color[:h]+'U'+color[h+1:]
            color=color[:i]+'HH'+color[i:]
        assert canonical(color)
    assert project(color)==mask and physical(word)==color
    return tuple(word)


def invariant(w):
    f=factors(w); assert f is not None
    s=tuple((b-a)//2 for a,b in f)
    if w.count('L')<2: return
    a=w.index('L',1)-1
    if a%2==0: assert 'H' not in w[1:1+a]
    if s[0]!=1: return
    r,q=support_case(s)
    if r is None or r%2==0: return
    assert 'H' not in w[:f[r][0]] and w[:f[r][0]].count('U')==r+1
    for i in range(r,q+1):
        if s[i]: assert 2*w[f[r][0]:f[i][0]].count('U')>=i-r


def colored_next(w):
    h=w.find('H');h=len(w) if h<0 else h
    for i in range(h+1):yield w[:i]+'LH'+w[i:]
    if h<len(w):
        u=w[:h]+'U'+w[h+1:]
        for i in range(h+1,len(w)+1):yield u[:i]+'HH'+u[i:]


def test(maxn,random_trials):
    from itertools import combinations
    C={''}; W={()}; total_masks=0; total_states=1; total_words=1
    for n in range(1,maxn+1):
        C={v for w in C for v in colored_next(w)}
        full={project(w) for w in C}; total_states+=len(C)
        for w in C: invariant(w); assert admissible(project(w))
        # Every binary mask, including all invalid height/count patterns.
        found=set()
        for k in range(n+1):
            for I in combinations(range(2*n),k):
                w=['X']*(2*n)
                for i in I:w[i]='L'
                w=''.join(w)
                if admissible(w):found.add(w)
        assert found==full,(n,min(found-full,default=None),min(full-found,default=None))
        row=Counter(w.count('L') for w in full)
        assert all(mask_count(n,k)==row[k] for k in range(n+1))
        for m in full: assert witness(m) is not None
        if n<=7:
            W={w[:i]+(n,n)+w[i:] for w in W for i in range(len(w)+1)}
            assert {project(physical(w)) for w in W}==full
            total_words+=len(W)
        total_masks+=len(full)
        print(n,len(C),len(full),[row[k] for k in range(1,n+1)],flush=True)
    rng=Random(137)
    for trial in range(random_trials):
        n=rng.randrange(1,151);w=[]
        for j in range(1,n+1):
            i=rng.randrange(len(w)+1);w[i:i]=[j,j]
        c=physical(w);m=project(c);invariant(c);assert admissible(m);assert witness(m)
    print('PASS',total_states,'colored states',total_words,'literal words',total_masks,'positive masks and witnesses',random_trials,'random literal orders <=150',flush=True)
    print('row n=11', [mask_count(11,k) for k in range(1,12)],'total',sum(mask_count(11,k) for k in range(1,12)),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--test',type=int,default=8);p.add_argument('--random',type=int,default=1000);p.add_argument('--mask');p.add_argument('--row',type=int);a=p.parse_args()
    if a.mask is not None:print(admissible(a.mask),witness(a.mask))
    elif a.row is not None:print([mask_count(a.row,k) for k in range(1,a.row+1)])
    else:test(a.test,a.random)
