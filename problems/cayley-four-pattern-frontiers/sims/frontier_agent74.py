"""Exact fixed-alphabet automata for length-four Cayley patterns of maximum 3 or 4.
Run without arguments for independent exhaustive checks. No external packages.
"""
from collections import defaultdict, Counter
from itertools import product, combinations


def standard(w):
    m = {x:i+1 for i,x in enumerate(sorted(set(w)))}
    return tuple(m[x] for x in w)


def orbit(p):
    q = tuple(max(p)+1-x for x in p)
    return {p,p[::-1],q,q[::-1]}

# Representatives chosen for simple temporal pair summaries; reversal/complement
# preserve counts over every alphabet and each maximum stratum.
REP = {q:p for p in ((1,1,2,3),(1,1,3,2),(1,2,1,3),(1,2,2,3),
    (1,2,3,1),(1,2,3,2),(2,1,3,1),(2,2,1,3),(2,1,1,3),(2,1,3,2))
    for q in orbit(p)}
assert len(REP)==36


def make(p,k):
    if max(p)==4:
        if p[0]>p[1]: p=tuple(5-x for x in p)
        a,b,c,d=p
        l,h=sorted((c,d))
        zones=(int(a>l)+int(a>h),int(b>l)+int(b>h))
        kind={(0,0):'minB',(0,1):'F',(0,2):'G',(1,1):'J',
              (1,2):'L',(2,2):'maxA'}[zones]
    else:
        p=REP[p]
        if p[0]==p[1]: kind='D'
        elif p in ((1,2,1,3),(1,2,3,1)): kind='N'
        elif p in ((2,1,1,3),(2,1,3,1)): kind='H'
        elif p in ((1,2,2,3),(1,2,3,2)): kind='P'
        elif p==(2,1,3,2): kind='R'
        else: raise AssertionError(p)
    K=k+1
    initial = (K,)*k if kind in ('F','J','N','H') else (0,)*k if kind in ('G','L') else K if kind=='minB' else 0
    def members(s): return [i for i in range(1,k+1) if s>>(i-1)&1]
    def add(s,x): return s | (1<<(x-1))
    def step(state,x):
        s,b,q=state
        if b>>(x-1)&1: return None
        ss=members(s)
        # Third symbol x; compute every forbidden next symbol y using only old pairs.
        for y in range(1,k+1):
            if kind in ('minB','F','G','J','L','maxA'):
                if (x<y)!=(p[2]<p[3]) or x==y: continue
                lo,hi=sorted((x,y))
                yes={'minB':lambda:q<lo,'F':lambda:q[lo-1]<hi,
                     'G':lambda:q[lo-1]>hi,'J':lambda:q[lo-1]<hi,
                     'L':lambda:q[hi-1]>lo,'maxA':lambda:q>hi}[kind]()
            elif kind=='D':
                yes=any(standard((a,a,x,y))==p for a in members(q))
            elif kind in ('N','H'):
                if p in ((1,2,1,3),(2,1,1,3)): yes=q[x-1]<y
                else: yes=q[y-1]<x
            elif kind=='P':
                if p==(1,2,2,3): yes=bool(q>>(x-1)&1) and x<y
                else: yes=bool(q>>(y-1)&1) and y<x
            elif kind=='R': yes=bool(q>>(y-1)&1) and y<x
            else: raise AssertionError(kind)
            if yes: b=add(b,y)
        # New first pair ends at x; only letters of old prefix qualify.
        lower=[a for a in ss if a<x]
        higher=[a for a in ss if a>x]
        if kind=='D':
            if x in ss: q=add(q,x)
        elif kind=='P':
            if lower: q=add(q,x)
        elif kind=='R':
            for a in higher: q=add(q,a)
        elif kind=='N':
            z=list(q)
            for a in lower: z[a-1]=min(z[a-1],x)
            q=tuple(z)
        elif kind=='H':
            if higher:
                z=list(q);z[x-1]=min(z[x-1],min(higher));q=tuple(z)
        elif lower:
            if kind=='minB': q=min(q,x)
            elif kind=='maxA': q=max(q,max(lower))
            else:
                z=list(q)
                for t in range(1,k+1):
                    if kind=='F' and min(lower)<t<x: z[t-1]=min(z[t-1],x)
                    elif kind=='G' and min(lower)<t: z[t-1]=max(z[t-1],x)
                    elif kind=='J' and max(lower)>t: z[t-1]=min(z[t-1],x)
                    elif kind=='L' and t<x:
                        z[t-1]=max([z[t-1]]+[a for a in lower if a<t])
                q=tuple(z)
        return add(s,x),b,q
    return (0,0,initial),step


def counts(p,k,n):
    init,step=make(p,k); dp={init:1}; a=[1]; states=1
    cache={}
    for i in range(n):
        nd=defaultdict(int)
        for st,c in dp.items():
            if st not in cache: cache[st]=[step(st,x) for x in range(1,k+1)]
            for t in cache[st]:
                if t is not None: nd[t]+=c
        dp=nd;a.append(sum(dp.values()));states=max(states,len(dp))
    return a,states


def brute_all(k,n):
    pats=[p for p in product(range(1,5),repeat=4) if max(p)>=3 and standard(p)==p]
    result={p:[1] for p in pats}
    std={q:standard(q) for q in product(range(1,k+1),repeat=4)}
    for m in range(1,n+1):
        bad=Counter(); pos=list(combinations(range(m),4))
        for w in product(range(1,k+1),repeat=m):
            bad.update({std[tuple(w[i] for i in ix)] for ix in pos})
        for p in pats: result[p].append(k**m-bad[p])
    return result


if __name__=='__main__':
    checked=0;worst=0
    for k in range(1,5):
        ref=brute_all(k,7)
        for p,b in ref.items():
            a,s=counts(p,k,7)
            assert a==b,(k,p,a,b)
            checked+=len(a);worst=max(worst,s)
    print('frontier coefficient checks:',checked,'max live layer states:',worst)
