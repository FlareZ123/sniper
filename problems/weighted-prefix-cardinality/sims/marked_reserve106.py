"""Exact clipped-state marked-lineage optimizer for dyadic prefix stocks.

Stdlib only. Run with --test for independent finite checks, or
  python marked_reserve106.py 0,0,18,4 --d 1 --m 2
A histogram witness is returned, not an exponentially expanded literal code.
"""
from __future__ import annotations
from itertools import product
from math import comb
from collections import defaultdict
import argparse
import random


def mass(c):
    return sum(v << r for r, v in enumerate(c))


def cumulative(c):
    a, out = 0, []
    for r, v in enumerate(c):
        a += v << r
        out.append(a)
    return tuple(out)


def expand(c, q=1):
    out = [0] * (len(c) + q)
    for i in range(q + 1):
        b = comb(q, i)
        for r, v in enumerate(c):
            out[r + i] += b * v
    return tuple(out)


def greedy(c, w):
    """Ordinary descending exact selection; return residual or None."""
    out = list(c)
    for r in range(len(c) - 1, -1, -1):
        x = min(out[r], w >> r)
        out[r] -= x
        w -= x << r
    return tuple(out) if w == 0 else None


def suffix_formula(c, w):
    """All cumulative residual masses, including arbitrary gaps."""
    a = cumulative(c)
    u = a[-1] - w
    ans = [u] * len(a)
    for r in range(len(a) - 2, -1, -1):
        u = min(u, a[r] - (w % (1 << (r + 1))))
        ans[r] = u
    return tuple(ans) if ans[0] >= 0 else None


def event_plan(w):
    """Events are occupied levels and final depth (possibly zero)."""
    k = len(w)
    if k < 1 or any(x < 0 for x in w):
        raise ValueError('positive depth and nonnegative demands required')
    events = [0] + [j for j in range(1, k + 1) if w[j-1] or j == k]
    residual = [1]
    for j in range(1, k+1):
        residual.append(3 * residual[-1] - w[j-1])
    # caps[j] stores ranks 0,...,j-1; the total at j is known exactly.
    caps = {k: (0,) * k}
    needs = {}
    for p, j in reversed(list(zip(events, events[1:]))):
        q = j-p
        mx = 0
        s = []
        for r, cap in enumerate(caps[j]):
            mx = max(mx, cap)
            s.append(w[j-1] % (1 << (r+1)) + mx)
        needs[j] = tuple(s)
        t = [0] * p
        for i in range(q+1):
            coeff = comb(q,i) << i
            for r in range(p):
                if r+i < j:
                    t[r] = max(t[r], (s[r+i] + coeff-1)//coeff)
        caps[p] = tuple(t)
    return events, residual, caps, needs


def allowed_marks(c, d, m, final=False):
    """At most m designated descendants, each with <=d b's."""
    j = len(c)-1
    lo = max(0, j-d)
    a = [0]*(j+1)
    def go(r, remaining):
        if r == j+1:
            total = m-remaining
            if total and (not final or remaining == 0):
                yield tuple(a)
            return
        for x in range(min(c[r],remaining)+1):
            a[r] = x
            yield from go(r+1,remaining-x)
        a[r] = 0
    yield from go(lo,m)


def clipped_step(p, j, wj, residual, caps, needs, oldmark, oldclip, newmark, markexp):
    """Exact quotient transition using only clipped low cumulative masses."""
    q = j-p
    arr = tuple(x-y for x,y in zip(markexp,newmark))
    if min(arr) < 0:
        return None
    ac = cumulative(arr)
    ext_total = residual[p] - mass(oldmark)
    total_after = residual[j] - mass(newmark)
    if ext_total < 0 or total_after < 0:
        return None
    coeff = [comb(q,i) << i for i in range(q+1)]
    def cv(t):
        return 0 if t < 0 else ext_total if t >= p else oldclip[t]
    adjusted = []
    for r, s in enumerate(needs[j]):
        # All potentially clipped summands have been capped high enough
        # that replacing them by their caps cannot affect this minimum.
        z = ac[r] + sum(c * cv(r-i) for i,c in enumerate(coeff))
        z = min(z,s) - (wj % (1 << (r+1)))
        if z < 0:
            return None
        adjusted.append(z)
    v = total_after
    out = [0]*j
    for r in range(j-1,-1,-1):
        v = min(v, adjusted[r])
        out[r] = min(caps[j][r],v)
    return tuple(out)


def reconstruct(w, events, mark_history):
    """Recover an actual rank-count witness by fixed-lineage greedy."""
    ext = (0,)
    selected = []
    for p,j,old,new in zip(events,events[1:],mark_history,mark_history[1:]):
        mexp = expand(old,j-p)
        x = tuple(u+v-z for u,v,z in zip(expand(ext,j-p),mexp,new))
        assert min(x) >= 0
        nxt = greedy(x,w[j-1])
        assert nxt is not None
        selected.append((j,tuple(a-b for a,b in zip(x,nxt))))
        ext = nxt
    return {'events':events, 'marks':mark_history, 'leaves':selected,
            'free':tuple(a+b for a,b in zip(ext,mark_history[-1]))}


def solve(w, d, m, *, witness=False, stats=None):
    """Whether m distinct free depth-K prefixes with B<=d are possible.

    Search only marked histogram histories at occupied depths; merge exact
    clipped-exterior states. No all-even, contiguity or UD assumption.
    """
    w = tuple(w)
    k = len(w)
    if not (0 <= d <= k and m >= 1):
        raise ValueError('require 0<=d<=K and m>=1')
    if m > sum(comb(k,b) for b in range(d+1)):
        return None if witness else False
    events,residual,caps,needs = event_plan(w)
    if min(residual) < 1:
        return None if witness else False
    root = ((1,), ())
    states = {root:None}
    layers = [states]
    if stats is not None:
        stats['layers'] = [1]
        stats['transitions'] = 0
    for p,j in zip(events,events[1:]):
        nxt = {}
        for key in states:
            old,clip = key
            mexp = expand(old,j-p)
            for new in allowed_marks(mexp,d,m,final=(j==k)):
                if stats is not None:
                    stats['transitions'] += 1
                c = clipped_step(p,j,w[j-1],residual,caps,needs,old,clip,new,mexp)
                if c is not None:
                    nxt.setdefault((new,c),key)
        states = nxt
        if witness:
            layers.append(states)
        if stats is not None:
            stats['layers'].append(len(states))
        if not states:
            return None if witness else False
    if not witness:
        return True
    key = next(iter(states))
    hist = []
    for layer in reversed(layers):
        hist.append(key[0]); key = layer[key]
    hist.reverse()
    return reconstruct(w,events,hist)


def minimum_b(w):
    """Agent 76's exact single-threshold recursion, for a fast first stage."""
    k=len(w)
    stocks=[(1,)]
    for target in w:
        g=greedy(expand(stocks[-1]),target)
        if g is None or not any(g):return None
        stocks.append(g)
    tops=[max(r for r,x in enumerate(g) if x) for g in stocks]
    def test(d):
        p=(1,)
        for j,target in enumerate(w,1):
            a=max(0,j-d)
            if a<=tops[j]:p=stocks[j];continue
            x=list(expand(p))
            if not x[a]:return False
            x[a]-=1
            g=greedy(x,target)
            if g is None:return False
            x=list(g);x[a]+=1;p=tuple(x)
        return True
    lo,hi=0,k
    while lo<hi:
        mid=(lo+hi)//2
        if test(mid):hi=mid
        else:lo=mid+1
    return lo


def optimum_marker(w):
    """Exact sufficiently-long marker-only optimum, not short+marker cost."""
    k = len(w)
    d=minimum_b(w)
    if d is None:return None
    lo,hi=1,min(1<<d,comb(k,d))
    while lo < hi:
        mid=(lo+hi+1)//2
        if solve(w,d,mid):lo=mid
        else:hi=mid-1
    return d,lo,(1<<(d+1))-lo


# Independent small-stock oracle, retaining all literal-free histograms.
def full_next(x, w=None):
    z=expand(x)
    for rem in product(*(range(v+1) for v in z)):
        v=mass(rem)
        if w is None or v==w:
            yield v,tuple(a-b for a,b in zip(z,rem))


def test(depth=4):
    # Verify the suffix minimum identity on inventories with arbitrary gaps,
    # including infeasible targets and targets larger than all stock.
    count=0
    for c in product(range(3),repeat=5):
        for w in range(mass(c)+4):
            g=greedy(c,w)
            assert suffix_formula(c,w)==(None if g is None else cumulative(g)),(c,w)
            count+=1
    print('arbitrary-stock suffix formula:',count,flush=True)
    # All positive-residual weighted profiles, not just profiles drawn from
    # the greedy state or the marked solver itself.
    fam={():{(1,)}}
    calls=profiles=0
    for j in range(1,depth+1):
        nf=defaultdict(set)
        for p,ss in fam.items():
            for x in ss:
                for w,y in full_next(x):
                    if any(y):nf[p+(w,)].add(y)
        fam=nf
        for w,ss in fam.items():
            profiles+=1
            for d in range(j+1):
                h=max(sum(x[j-d:]) for x in ss)
                for m in {1,max(1,h),h+1}:
                    ans=solve(w,d,m,witness=True)
                    assert (ans is not None)==(m<=h),(w,d,m,h)
                    if ans:
                        assert sum(ans['free'][j-d:])>=m
                        assert all(mass(z)==w[r-1] for r,z in ans['leaves'])
                    calls+=1
            d=min(d for d in range(j+1) if any(sum(x[j-d:]) for x in ss))
            h=min(1<<d,max(x[j-d] for x in ss))
            assert optimum_marker(w)==(d,h,(1<<(d+1))-h),(w,d,h)
        print('depth',j,'profiles',len(fam),'histograms',sum(map(len,fam.values())),flush=True)
    print('all-profile checks:',profiles,calls,flush=True)
    rng=random.Random(10620261214)
    # Random exact cap-transition checks against fully retained exterior
    # histograms, even when the mark histories themselves are infeasible.
    count=0
    for _ in range(3000):
        k=rng.randrange(1,26)
        w=[0]*k
        # Use a random actual marked trajectory for a feasible witness.
        marks=(1,); ext=(0,); p=0; d=rng.randrange(k+1); m=rng.randrange(1,7)
        events=sorted(set(rng.sample(range(1,k+1),rng.randrange(1,min(6,k)+1))+[k]))
        hist=[marks]; exts=[ext]; ev=[0]
        for j in events:
            ex=expand(marks,j-p)
            new=[0]*(j+1)
            valid=[r for r in range(max(0,j-d),j+1) if ex[r]]
            if not valid:break
            want=rng.randint(1,min(m,sum(ex[r] for r in valid)))
            for _ in range(want):
                r=rng.choice(valid);new[r]+=1
                if new[r]==ex[r]:valid.remove(r)
            new=tuple(new)
            av=tuple(a+b-c for a,b,c in zip(expand(ext,j-p),ex,new))
            target=sum(rng.randrange(v+1)<<i for i,v in enumerate(av))
            w[j-1]=target
            ext=greedy(av,target)
            marks=new; p=j; hist.append(marks); exts.append(ext); ev.append(j)
        if p!=k:continue
        # A randomly generated zero target can disappear from the event plan;
        # for this direct transition test keep only cases with matching plan.
        ee,rr,cc,nn=event_plan(w)
        if ee!=ev:continue
        for p,j,old,new,ex,nx in zip(ev,ev[1:],hist,hist[1:],exts,exts[1:]):
            cl=tuple(min(t,a) for t,a in zip(cc[p],cumulative(ex)))
            got=clipped_step(p,j,w[j-1],rr,cc,nn,old,cl,new,expand(old,j-p))
            assert got==tuple(min(t,a) for t,a in zip(cc[j],cumulative(nx)))
            count+=1
        # Every marked witness in this construction is valid under the
        # final b-count cap; the exact solver must find some witness too.
        if k<=8 and len(ev)<=4 and d<=3:
            assert solve(w,d,sum(marks))
    print('random exact event transitions:',count,flush=True)
    print('PASS',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('profile',nargs='?')
    p.add_argument('--d',type=int)
    p.add_argument('--m',type=int,default=1)
    p.add_argument('--test',action='store_true')
    p.add_argument('--depth',type=int,default=4)
    a=p.parse_args()
    if a.test:test(a.depth)
    elif a.profile:
        w=list(map(int,a.profile.split(',')))
        print(optimum_marker(w) if a.d is None else solve(w,a.d,a.m,witness=True))
    else:p.error('give a profile or --test')
