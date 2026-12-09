#!/usr/bin/env python3
"""Independent exact threshold oracle and regression for weighted chains.

For every cheap cut at least one shore must contain no egg. Branch on
these choices, discarding impossible eggs. At each node every (k-1)-set
must still miss a surviving egg. No unresolved cut plus all hitting tests
means the entire remaining family is a valid scramble. No use of the
compression lemmas in the oracle.
"""
from itertools import combinations, product
from functools import lru_cache
from random import Random
import argparse

def threshold(n, edges, k, retained=None):
    if n < k: return False
    if k <= 1: return bool(n)
    full = (1 << n) - 1
    adj = [0] * n
    for u,v,w in edges:
        assert 0<=u<n and 0<=v<n and u!=v and w>0
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    def connected(s):
        reached = frontier = s & -s
        while frontier:
            bit=frontier & -frontier
            frontier ^= bit
            new=adj[bit.bit_length()-1] & s & ~reached
            reached |= new; frontier |= new
        return reached==s
    # Larger eggs cannot witness any (k-1)-set's hitting constraint.
    eggs=[s for s in range(1,full+1)
          if s.bit_count()<=n-k+1 and connected(s) and
             (retained is None or s&retained)]
    all_eggs=(1<<len(eggs))-1
    def inside(s):
        return sum(1<<i for i,e in enumerate(eggs) if e&~s==0)
    hits=[inside(full^sum(1<<v for v in h))
          for h in combinations(range(n),k-1)]
    if not all(hits): return False
    cuts=[]
    for s in range(1,full):
        if not s&1: continue
        cost=sum(w for u,v,w in edges if bool(s&(1<<u))!=bool(s&(1<<v)))
        if cost<k:
            a,b=inside(s),inside(full^s)
            if a and b: cuts.append((a,b))
    cuts.sort(key=lambda ab:min(ab[0].bit_count(),ab[1].bit_count()),reverse=True)
    @lru_cache(None)
    def go(allowed):
        if any(not (h&allowed) for h in hits): return False
        choice=None; best=-1
        for a,b in cuts:
            x,y=allowed&a,allowed&b
            if not x or not y: continue
            ax,ay=allowed^x,allowed^y
            fx=any(not (h&ax) for h in hits)
            fy=any(not (h&ay) for h in hits)
            if fx and fy: return False
            if fx: return go(ay)
            if fy: return go(ax)
            score=min(x.bit_count(),y.bit_count())
            if score>best: best,choice=score,(ax,ay)
        if choice is None: return True
        x,y=choice
        if x.bit_count()<y.bit_count(): x,y=y,x
        return go(x) or go(y)
    return go(all_eggs)

def base_components(n,edges):
    adj=[[] for _ in range(n)]
    for u,v,_ in edges:
        adj[u].append(v);adj[v].append(u)
    seen=set(); comps=[]
    for u in range(n):
        if u in seen: continue
        seen.add(u); st=[u]; c={u}
        while st:
            for v in adj[st.pop()]:
                if v not in seen:
                    seen.add(v);c.add(v);st.append(v)
        comps.append(c)
    return comps

def attach(n,edges,w):
    p=[0]+list(range(n,n+len(w)-1))+[1]
    return n+len(w)-1,edges+[(u,v,a) for u,v,a in zip(p,p[1:],w)]

def compress_low(w,exterior_connected):
    ones=[i for i,a in enumerate(w) if a==1]
    if not ones: return (2,)
    if len(ones)==1:
        return (2,)*(ones[0]>0)+(1,)+(2,)*(ones[0]<len(w)-1)
    a,b=ones[0],ones[-1]
    middle=(1,2,1) if exterior_connected and 2 in w[a+1:b] else (1,)
    return (2,)*(a>0)+middle+(2,)*(b<len(w)-1)

def check_low(seed,trials):
    rng=Random(seed)
    stats=dict(uniform=0,mixed=0,positive=0,negative=0,disconnected_exterior=0)
    for test in range(trials):
        n=rng.randrange(2,7); ed=[]
        prob=rng.choice((.15,.35,.65,.95))
        for u,v in combinations(range(n),2):
            if rng.random()<prob: ed.append((u,v,rng.choice((1,1,1,2,3))))
        comps=base_components(n,ed)
        if any(not ({0,1}&c) for c in comps): continue
        exterior=len(comps)==1
        k=rng.choice((5,5,6,7))
        if test%3==0:
            w=rng.choice([w for w in (1,2,3) if 2*w<k])
            word=(w,)*rng.randrange(2,6); out=(w,); category="uniform"
        else:
            word=tuple(rng.choice((1,2)) for _ in range(rng.randrange(2,6)))
            out=compress_low(word,exterior); category="mixed"
        if len(out)>=len(word): continue
        a=threshold(*attach(n,ed,word),k)
        b=threshold(*attach(n,ed,out),k)
        assert a==b,(n,ed,word,out,k,a,b)
        stats[category]+=1;stats["positive" if a else "negative"]+=1
        stats["disconnected_exterior"]+=not exterior
    return stats

def cycle_formula(w,k):
    n=len(w)
    if n<k: return False
    if k<=2: return True
    if k==3:
        s=[x>=2 for x in w]
        return sum(s)>=3 or any(a and b for a,b in zip(s,s[1:]+s[:1]))
    m=min(w)
    if 2*m>=k: return True
    weak=[i for i,x in enumerate(w) if x+m<k]
    for i,j in zip(weak,weak[1:]+[weak[0]+n]):
        size=j-i
        if size>=k or (size==k-1 and w[i]+w[j%n]>=k): return True
    return False

def check_cycles():
    c=pos=0
    for n in range(4,8):
        for w in product(range(1,4),repeat=n):
            ed=[(i,(i+1)%n,x) for i,x in enumerate(w)]
            for k in range(4,min(n+1,7)):
                a=threshold(n,ed,k);b=cycle_formula(w,k)
                assert a==b,(n,w,k,a,b)
                c+=1;pos+=a
    return c,pos

def check_cycles3():
    checked=0
    for n in range(3,9):
        for w in product((1,2),repeat=n):
            ed=[(i,(i+1)%n,x) for i,x in enumerate(w)]
            assert threshold(n,ed,3)==cycle_formula(w,3),(n,w)
            checked+=1
    return checked

def reduce_word(w,k):
    if not w: return ()
    w=tuple(min(x,k) for x in w)
    m=min(w); i=w.index(m); j=len(w)-1-w[::-1].index(m)
    middle=(m,) if m>=2 or i==j or all(x==1 for x in w[i:j+1]) else (1,2,1)
    return reduce_word(w[:i],k)+middle+reduce_word(w[j+1:],k)

def check_directional(seed,trials):
    rng=Random(seed); done=positive=unrestricted=0
    for _ in range(trials):
        n=rng.randrange(2,7);k=rng.randrange(4,8)
        ed=[(u,v,rng.randrange(1,k+1)) for u,v in combinations(range(n),2)
            if rng.random()<.45]
        if any(not ({0,1}&c) for c in base_components(n,ed)): continue
        w=tuple(rng.randrange(1,k+1) for i in range(rng.randrange(2,8)))
        r=reduce_word(w,k)
        if len(r)>=len(w): continue
        a=attach(n,ed,w); b=attach(n,ed,r)
        R=rng.randrange(1,1<<n)
        x=threshold(*a,k,retained=R); y=threshold(*b,k,retained=R)
        assert x==y,(a,b,k,R,x,y)
        if threshold(*b,k):
            assert threshold(*a,k),(a,b,k)
            unrestricted+=1
        done+=1;positive+=x
    return done,positive,unrestricted

def check_shield(seed,trials=500):
    rng=Random(seed); checked=positive=unrestricted=0
    for _ in range(trials):
        k=rng.randrange(4,7); n=rng.randrange(k,min(k+2,7))
        ed=[(u,v,rng.randrange(1,k+1)) for u,v in combinations(range(n),2)
            if rng.random()<.5]
        if any(not ({0,1}&c) for c in base_components(n,ed)): continue
        m=rng.randrange(2,min(k,4)+1); a,b=n,n+1
        def block(u,v,capacity,nextv):
            if rng.randrange(2):
                return [(u,v,capacity)],nextv
            w=rng.randrange(1,capacity);z=nextv
            return [(u,v,w),(u,z,capacity-w+rng.randrange(3)),
                    (z,v,capacity-w)],nextv+1
        left,nn=block(0,a,m,n+2);right,nn=block(b,1,m,nn)
        mid=[];start=a;capacity=k
        rblocks=rng.randrange(1,4)
        for i in range(rblocks):
            end=b if i==rblocks-1 else nn
            if end!=b: nn+=1
            c=rng.randrange(m,k+1)
            bb,nn=block(start,end,c,nn);mid+=bb
            capacity=min(capacity,c);start=end
            if end==b: break
        if all(u in (a,b) and v in (a,b) for u,v,w in mid):
            mid=[(a,nn,capacity),(nn,b,capacity)];nn+=1
        old=ed+left+mid+right;keep=ed+left+right+[(a,b,capacity)]
        nr=max(max(u,v) for u,v,w in keep)+1
        R=(1<<n)-1
        x=threshold(nn,old,k,retained=R);y=threshold(nr,keep,k,retained=R)
        assert x==y,(nn,old,keep,k,R,x,y)
        if threshold(nr,keep,k):
            assert threshold(nn,old,k),(nn,old,keep,k)
            unrestricted+=1
        checked+=1;positive+=x
    return checked,positive,unrestricted

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--seed",type=int,default=48)
    p.add_argument("--trials",type=int,default=1000)
    a=p.parse_args()
    print("low-weight",check_low(a.seed,a.trials),flush=True)
    print("cycles >=4",check_cycles(),flush=True)
    print("cycles 3",check_cycles3(),flush=True)
    print("directional",check_directional(a.seed,a.trials),flush=True)
    print("shielded middle",check_shield(a.seed),flush=True)
