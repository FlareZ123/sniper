"""Exact finite diagnostics for the return-pair pressure theorem (stdlib)."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb, gcd
from random import Random


def increments(r, s):
    d = r+s
    return [(a-r, comb(d,a)*r**a*s**(d-a)) for a in range(d+1)]


def hit_counts(r, s, m, b, horizon):
    """Integer first-hit masses by time, denominator (r+s)**((r+s)*time)."""
    inc = increments(r,s)
    cap = (1 << (m+1))-1
    target = sum(1 << j for j in range(m-b,m+1))
    states = {(0,1):1}
    hits = [0]
    D = (r+s)**(r+s)
    dead = 0
    for k in range(1,horizon+1):
        nxt = defaultdict(int)
        hit = 0
        for (x,mask), w in states.items():
            v = (mask << 1) & cap
            for dx,c in inc:
                y=x+dx
                if y==0 and v & target:
                    hit += w*c
                else:
                    nxt[y,v | int(y==0)] += w*c
        hits.append(hit)
        dead=dead*D+hit
        assert sum(nxt.values())+dead == D**k
        states=nxt
    return hits, Q(sum(states.values()),D**horizon)


def brute_hits(r,s,m,b,horizon):
    inc=increments(r,s)
    D=(r+s)**(r+s)
    hits=[0]*(horizon+1)
    alive=0
    for seq in product(inc,repeat=horizon):
        h,w=0,1
        roots=[0]
        tau=None
        for j,(dx,c) in enumerate(seq,1):
            h+=dx;w*=c
            if h==0:
                if tau is None and any(m-b<=j-i<=m for i in roots):
                    tau=j
                roots.append(j)
        if tau is None: alive+=w
        else: hits[tau]+=w
    return [hits[j]//D**(horizon-j) for j in range(horizon+1)], Q(alive,D**horizon)


def ud(words):
    # Sardinas--Patterson residual graph; equal strings removed at source.
    words=set(words)
    seen=set()
    stack=[v[len(u):] for u in words for v in words if u!=v and v.startswith(u)]
    while stack:
        x=stack.pop()
        if not x:return False
        if x in seen:continue
        seen.add(x)
        for w in words:
            if w.startswith(x):stack.append(w[len(x):])
            if x.startswith(w):stack.append(x[len(w):])
    return True


def code(r,s,m,rng):
    d=r+s
    words=[]
    for k in range(1,m+1):
        for _ in range(15):
            a=['a']*(r*k)+['b']*(s*k)
            rng.shuffle(a)
            words.append(''.join(a))
    rng.shuffle(words)
    chosen=[]
    for w in words:
        if w not in chosen and ud(chosen+[w]):chosen.append(w)
    return chosen


def moment(r,s,m,h):
    d=r+s
    u=[Q(comb(d*j,r*j)*r**(r*j)*s**(s*j), d**(d*j)) for j in range(m+h+1)]
    mean=u[m]*sum(u[:h+1])
    second=mean+2*sum(u[i]*u[j-i]**2*u[m-(j-i)]
                      for i in range(h+1) for j in range(i+1,h+1))
    return mean, second


def brute_moment(r,s,m,h):
    D=(r+s)**(r+s)
    first=second=0
    for seq in product(increments(r,s),repeat=m+h):
        x=0;roots=[True];w=1
        for dx,c in seq:
            x+=dx;roots.append(x==0);w*=c
        n=sum(roots[i] and roots[i+m] for i in range(h+1))
        first+=w*n;second+=w*n*n
    return Q(first,D**(m+h)),Q(second,D**(m+h))


def run():
    n_dp=n_mom=n_press=0
    for r,s in [(1,1),(2,1),(1,2),(3,2)]:
        for m in range(1,4):
            for b in range(m):
                assert hit_counts(r,s,m,b,5)==brute_hits(r,s,m,b,5)
                n_dp+=1
            h=m//2
            assert moment(r,s,m,h)==brute_moment(r,s,m,h)
            n_mom+=1
    rng=Random(3304203)
    for r,s in [(1,1),(2,1),(1,2),(3,2),(2,3)]:
        d=r+s;D=d**d
        for m in range(1,8):
            for b in range(m):
                horizon=2*m+6
                hits,tail=hit_counts(r,s,m,b,horizon)
                dictionaries=[code(r,s,m,rng) for _ in range(3)]
                for words in dictionaries:
                    assert ud(words)
                    S=[len(w)//d for w in words if len(w)//d<m-b]
                    L=[len(w)//d for w in words if m-b<=len(w)//d<=m]
                    for t in (Q(1,2),Q(2,3),Q(m,m+1)):
                        upper=sum(Q(hits[j],D**j)*t**j for j in range(1,horizon+1))+tail*t**(horizon+1)
                        fs=sum(Q(r**(r*k)*s**(s*k),D**k)*t**k for k in S)
                        fl=sum(Q(r**(r*k)*s**(s*k),D**k)*t**k for k in L)
                        assert fl <= (1-fs)*upper
                        n_press+=1
    print(f'{n_dp} exact DP/brute cells; {n_mom} exact moment cells; {n_press} discounted UD pressure cells PASS')

if __name__=='__main__':run()
