#!/usr/bin/env python3
"""Exact diagnostics for compressed run/category marking and terminal tight chains."""
from bisect import bisect_left
from collections import Counter, defaultdict
from itertools import permutations
from math import comb
from random import Random


def standard(w):
    p = {x:i for i,x in enumerate(sorted(w))}
    return tuple(p[x] for x in w)


def runs(w):
    out = []
    for x in w:
        if not out or out[-1][-1] > x:
            out.append([])
        out[-1].append(x)
    return out


def anchors(w, A):
    return sorted(set(w[:A]) | set(w[len(w)-A:])) if A else []


def mark(w, K, A):
    """Return canonical marked run skeleton, ordered rank-label strings."""
    rs, aa = runs(w), anchors(w, A)
    mr, unl = [], []
    for r, row in enumerate(rs):
        if len(row) <= 2*K:
            mr.append(row[:]); continue
        m = row[:K]; counts = Counter()
        for y in row[K:-K]:
            c = bisect_left(aa, y)
            if counts[c] < K-1:
                m.append(y); counts[c] += 1
            else:
                unl.append((y, r))
        mr.append(m + row[-K:])
    ms = sorted(y for row in mr for y in row)
    idx = {y:i for i,y in enumerate(ms)}
    skel = tuple(tuple(idx[y] for y in row) for row in mr)
    labs = [[] for _ in range(len(ms)+1)]
    for y,r in sorted(unl):
        labs[bisect_left(ms,y)].append(r)
    return skel, tuple(map(tuple,labs))


def word(skel):
    return tuple(y for row in skel for y in row)


def eligible(skel, K, A):
    """Intervals j contain values j-1/2 relative to marked ranks 0,...,P-1."""
    p = len(word(skel)); aa = anchors(word(skel), A)
    out = [[] for _ in range(p+1)]
    for r,row in enumerate(skel):
        if len(row) <= 2*K: continue
        extra = defaultdict(list)
        for y in row[K:-K]: extra[bisect_left(aa,y)].append(y)
        assert all(len(v) <= K-1 for v in extra.values())
        for j in range(p+1):
            # Exact half-integral inequalities by scaling with 2.
            if not (row[K-1] < j <= row[-K]): continue
            c = bisect_left(aa,j)
            marks = extra[c]
            if len(marks) == K-1 and marks[-1] < j:
                out[j].append(r)
    return tuple(map(tuple,out))


def reconstruct(skel, labs):
    p = len(word(skel)); assert len(labs) == p+1
    owner = {x:r for r,row in enumerate(skel) for x in row}
    dest = [[] for _ in skel]; v=0
    for j,ls in enumerate(labs):
        for r in ls: dest[r].append(v); v+=1
        if j<p: dest[owner[j]].append(v); v+=1
    return tuple(y for row in dest for y in row)


def mak(w):
    return sum(1+sum(y<x for y in w[i+2:])+sum(y<z for y in w[:i])
               for i,(x,z) in enumerate(zip(w,w[1:])) if x>z)


def eval_h(w, terms):
    n=len(w); total=0
    for l,m,r,tab in terms:
        if l+m+r>n: continue
        head=w[:l]; tail=w[n-r:] if r else ()
        if m==0:
            total+=tab[standard(head+tail)]; continue
        for i in range(l,n-r-m+1):
            total+=tab[standard(head+w[i:i+m]+tail)]
    return total


def random_terms(K,A,rng):
    ts=[]
    for _ in range(8):
        l=rng.randrange(A+1); r=rng.randrange(A+1)
        if l+r>=K: continue
        m=rng.randint(1,K-l-r)
        ts.append((l,m,r,{p:rng.randint(-3,3) for p in permutations(range(l+m+r))}))
    for l,r in [(K,0),(0,K),(1,1)]:
        ts.append((l,0,r,{p:rng.randint(-3,3) for p in permutations(range(l+r))}))
    return ts


def slopes(skel, K,A,F):
    es=eligible(skel,K,A); b=F(word(skel)); out=[]
    for j,labels in enumerate(es):
        row={}
        for r in labels:
            ls=[() for _ in es]; ls[j]=(r,)
            row[r]=F(reconstruct(skel,ls))-b
        out.append(row)
    return b,tuple(out)


def crossing_charge(skel,j,r,s):
    return sum(skel[i][-1]>=j>skel[i+1][0] for i in range(r,s))


def random_checks():
    rng=Random(1707122026)
    ntests=naffine=nslopes=ncross=ncat=0
    for K in range(2,6):
      for A in range(K):
        terms=random_terms(K,A,rng)
        def F(w): return mak(w)+eval_h(w,terms)
        for _ in range(150):
            n=rng.randint(2*K+1,55)
            R=rng.randint(1,min(5,n))
            v=list(range(n)); rng.shuffle(v)
            cuts=[0]+sorted(rng.sample(range(1,n),R-1))+[n]
            w=tuple(y for lo,hi in zip(cuts,cuts[1:]) for y in sorted(v[lo:hi]))
            sk,ls=mark(w,K,A); es=eligible(sk,K,A)
            assert all(set(a)<=set(b) for a,b in zip(ls,es))
            assert reconstruct(sk,ls)==w
            assert len(word(sk)) <= (2*K+(K-1)*(2*A+1))*len(sk)
            assert mark(word(sk),K,A)==(sk,tuple(() for _ in es))
            b,ss=slopes(sk,K,A,F)
            assert F(w)==b+sum(ss[j][r] for j,lsj in enumerate(ls) for r in lsj)
            ntests+=1; naffine+=1
            aa=anchors(word(sk),A); cat={}
            for j,row in enumerate(ss):
                for r,z in row.items():
                    # Contribution to MAK from extra letter (descent boundaries fixed).
                    mq=sum(sk[i][-1]>=j for i in range(r))+sum(sk[i][0]>=j for i in range(r+1,len(sk)))
                    h=z-mq; c=bisect_left(aa,j)
                    if c in cat: assert cat[c]==h; ncat+=1
                    cat[c]=h; nslopes+=1
                keys=list(row)
                for ir,r in enumerate(keys):
                    for s in keys[ir+1:]:
                        assert row[s]-row[r]==crossing_charge(sk,j,r,s)>=1
                        ncross+=1
            for _ in range(2):
                L=[[] for _ in es]
                cells=[(j,r) for j,rs in enumerate(es) for r in rs]
                if cells:
                    for _ in range(rng.randint(1,35)):
                        j,r=rng.choice(cells); L[j].append(r)
                L=tuple(map(tuple,L)); ww=reconstruct(sk,L)
                assert mark(ww,K,A)==(sk,L)
                assert F(ww)==b+sum(ss[j][r] for j,lsj in enumerate(L) for r in lsj)
                naffine+=1
    print('random signed skeletons',ntests,'affine identities',naffine,'slopes',nslopes,'crossings',ncross,'same-category',ncat)


def gf_check(N=8):
    K,A=2,1
    def F(w):
        n=len(w)
        if n<2:return mak(w)
        return mak(w)+sum(2 if x<y else 1 for x,y in zip(w,w[1:]))+sum(y<w[0] for y in w[1:])+2*sum(y>w[-1] for y in w[:-1])+3*(w[0]<w[-1])
    target=Counter(); actual=Counter(); skeletons=0
    for p in range(N+1):
        for w in permutations(range(p)):
            target[p,len(runs(w)),F(w)]+=1
            sk,ls=mark(w,K,A)
            if len(word(sk))!=p:continue
            b,ss=slopes(sk,K,A,F); skeletons+=1
            # multiply geometric series for each interval over (extra length,extra score)
            dp=Counter({(0,0):1}); room=N-p
            for row in ss:
                if not row:continue
                f=Counter({(0,0):1}); prev=Counter({0:1})
                for a in range(1,room+1):
                    nxt=Counter()
                    for s,c in prev.items():
                        for z in row.values():nxt[s+z]+=c
                    for s,c in nxt.items():f[a,s]=c
                    prev=nxt
                nd=Counter()
                for (a,s),c in dp.items():
                    for (aa,ss0),cc in f.items():
                        if a+aa<=room:nd[a+aa,s+ss0]+=c*cc
                dp=nd
            for (a,s),c in dp.items():actual[p+a,len(sk),b+s]+=c
    assert target==actual
    print('rational-series literal words',sum(target.values()),'canonical skeletons',skeletons,'histogram cells',len(target))


def mak_terminal_check():
    # Generic dominant one-descent word: bottom=0; L=k-1 low letters in second run,
    # well separated from first-run endpoint marks and each other.
    checked=0
    for K in range(2,9):
      A=0
      # all increasing: unique b=0 tight class, no competitor
      w=tuple(range(5*K+5)); sk,_=mark(w,K,A); b,ss=slopes(sk,K,A,mak)
      assert b==0 and sum(0 in v.values() for v in ss)==1
      assert sum(0 in v.values() and 1 in v.values() for v in ss)==0
      terminal=None
      for k in range(1,4*K+2):
        low=[5*K*(i+1) for i in range(k-1)]
        m=5*K*(k+1); n=m+5*K
        ls=set(low)
        w=tuple(x for x in range(1,m+1) if x not in ls)+(0,)+tuple(low)+tuple(range(m+1,n))
        assert mak(w)==k
        sk,_=mark(w,K,A); b,ss=slopes(sk,K,A,mak)
        t=sum(0 in v.values() for v in ss); s=sum(0 in v.values() and 1 in v.values() for v in ss)
        assert t==b+1 and b==min(k,2*K-1)
        assert s==(k>=2*K-1)
        if k>=2*K-1:
            if terminal is None:terminal=sk
            assert sk==terminal
        checked+=1
    print('explicit MAK terminal-chain identities',checked,'K=2..8 terminal b=2K-1')


if __name__=='__main__':
    random_checks(); gf_check(); mak_terminal_check(); print('PASS')
