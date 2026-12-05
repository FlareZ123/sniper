#!/usr/bin/env python3
"""Exact diagnostics for common-depth gates on S_(1,m,m), Agent43.
No finite computation is a proof premise. All arithmetic is integer.
"""
from itertools import product
from random import Random
from collections import Counter


def moments(p,q,c,r,l):
    m=len(p)
    a=[0]; b=[0]; h=[0]
    for x,y,z in zip(p,q,c):
        a.append(a[-1]+x); b.append(b[-1]+y); h.append(h[-1]+z)
    k=[0]*(2*m+3); rr=[0]*(2*m+3)
    kh=[0]*(2*m+3); rh=[0]*(2*m+3)
    for i in range(m+1):
        for j in range(i+1,m+1):
            d=(a[j]-a[i])*(b[j]-b[i])
            k[i+j]+=d; rr[j-i]+=d
            kh[i+j]+=(h[i]+h[j])*d
            rh[j-i]+=(h[j]-h[i])*d
    two=rr[:]; three=rh[:]
    for i in range(2*m):
        two[i+1]+=k[i]; two[i+2]+=k[i]
        three[i+1]+=kh[i]+r*k[i]
        three[i+2]+=kh[i]+(r+l)*k[i]
    return two,three,k,kh,a,b,h


def literal(p,q,c,r,l):
    m=len(p)
    out=[]
    for sg in (1,-1):
        left=[x+y+sg*z for x,y,z in zip(c,p,q)]
        right=[x-y-sg*z for x,y,z in zip(c,p,q)]
        hist2=[0]*(2*m+3); hist3=[0]*(2*m+3)
        for arm in (left,right):
            for i in range(m):
                t=0
                for j in range(i,m):
                    t+=arm[j]; hist2[j-i+1]+=t*t; hist3[j-i+1]+=t*t*t
        a=[0]; b=[0]
        for x,y in zip(left,right):
            a.append(a[-1]+x);b.append(b[-1]+y)
        for i in range(m+1):
            for j in range(m+1):
                for e in (0,1):
                    t=a[i]+b[j]+r+e*l; n=i+j+1+e
                    hist2[n]+=t*t; hist3[n]+=t*t*t
        hist2[1]+=l*l;hist3[1]+=l*l*l
        out.append((hist2,hist3))
    return ([x-y for x,y in zip(out[0][0],out[1][0])],
            [x-y for x,y in zip(out[0][1],out[1][1])])


def degree(f):
    return max((i for i,x in enumerate(f) if x),default=-1)


def order(f):
    return next((i for i,x in enumerate(f) if x),len(f))


def gates(p,q,c,r,l,stats):
    m=len(p);two,three,K,KH,a,b,h=moments(p,q,c,r,l)
    if not any(p) or not any(q) or any(two): return
    stats['second-collisions']+=1
    u=max(i for i,x in enumerate(p,1) if x);v=max(i for i,x in enumerate(q,1) if x)
    if u>v:
        u,v=v,u; p,q=q,p; a,b=b,a
    d=u+v-m-2; t=m-v
    W=[(x-a[-1])*(y-b[-1]) for x,y in zip(a,b)]
    assert degree(W)==d>=0 and W[d]==p[u-1]*q[v-1]
    assert sum(q[u:])==0 and sum(x!=0 for x in q[u:])>=2
    assert p[d] or q[d]
    high=not any(three[m+1:])
    window=(sum(c[u-t-1:u-1])==sum(c[v:])) # check slice: depths u-t .. u-1
    # In 0-based indexing start is u-t-1; end is u-1 exclusive.
    loc=(c[m-1]+(c[d-1] if d else 0)==c[u-2]+c[v-2])
    if high:
        stats['high-third-collisions']+=1
        assert window and loc
        if t and abs(sum(c[v:]))==t:
            assert all(x==c[-1] for x in c[u-t-1:u-1])
    act=[i for i,x in enumerate(c,1) if not x]
    s=act[0]-1; v0=act[-1]
    if act==list(range(s+1,v0+1)):
        stats['contiguous-second-collisions']+=1
        if v0<m:
            stats['contiguous-terminal-second-collisions']+=1
            assert not (high and three[3]==0)
        elif s and not any(three):
            C=[x*y for x,y in zip(a,b)]
            aa=next(i for i,x in enumerate(p,1) if x)
            bb=next(i for i,x in enumerate(q,1) if x)
            assert any(K) and any(C)
            assert order(C)==aa+bb+s
            assert abs(C[order(C)])==abs(r+2*h[s])
            assert m>=2*s+aa+bb+1
    if t and not window: stats['window-separations']+=1
    elif t and not loc: stats['local-separations']+=1


def check():
    rng=Random(43); stats=Counter()
    choices=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
    # Direct subtree sums, independent of prefix-moment formulas.
    for _ in range(1500):
        m=rng.randrange(2,35); p,q,c=map(list,zip(*(rng.choice(choices) for _ in range(m))))
        r,l=rng.choice((-1,1)),rng.choice((-1,1))
        two,three,*_=moments(p,q,c,r,l); a,b=literal(p,q,c,r,l)
        assert a==[8*x for x in two] and b==[24*x for x in three]
        stats['literal-comparisons']+=1
    # Exhaustive profiles through m=7; only signed second-moment collisions
    # require enumerating common labels and the center/pendant signs.
    steps=((0,0),(1,0),(-1,0),(0,1),(0,-1))
    for m in range(2,8):
        for pq in product(steps,repeat=m):
            p,q=map(list,zip(*pq))
            if not any(p) or not any(q):continue
            # Independent sign flips and exchange preserve all collision tests.
            ip=next(i for i,x in enumerate(p) if x); iq=next(i for i,x in enumerate(q) if x)
            if ip>iq or p[ip]<0 or q[iq]<0:continue
            c=[int(not(x or y)) for x,y in zip(p,q)]
            stats['exhaustive-profiles']+=1
            if any(moments(p,q,c,1,1)[0]):continue
            zeros=[i for i,x in enumerate(c) if x]
            for signs in product((-1,1),repeat=len(zeros)):
                for i,x in zip(zeros,signs):c[i]=x
                for r,l in product((-1,1),repeat=2):gates(p,q,c,r,l,stats)
    # Source-type periodic single-swap profiles, with arbitrary common-depth
    # labels (not just those giving the source full collisions).
    for M in range(6,61):
        m=M-1
        for g in range(3,M):
            if M%g:continue
            for a0 in range(1,(g+1)//2):
                q=[(1 if i%g==a0 else -1 if i%g==g-a0 else 0) for i in range(1,M)]
                for d0 in range(g,M,g):
                    p=[int(i==d0) for i in range(1,M)]
                    for _ in range(6):
                        c=[0 if x or y else rng.choice((-1,1)) for x,y in zip(p,q)]
                        r,l=rng.choice((-1,1)),rng.choice((-1,1))
                        assert not any(moments(p,q,c,r,l)[0])
                        gates(p,q,c,r,l,stats)
    print('PASS',dict(stats))

if __name__=='__main__':check()

# Additional arbitrary-alphabet checks, using one exact Kronecker encoding
# of all degree <=3 polynomials in four label variables. Each subtree has
# <=50 vertices, and <=2*(25^2+2*25^2+1) subtrees in the two candidates.
# The absolute coefficient bound <2^40 makes integer evaluation injective.
def vector_checks():
    rng=Random(4301); stats=Counter(); base=1<<40
    values=[base**(4**i) for i in range(4)]
    for _ in range(350):
        g=rng.randrange(3,9); M=g*rng.randrange(2, min(4,25//g)+1);m=M-1
        a0=rng.randrange(1,(g+1)//2);d0=g*rng.randrange(1,M//g)
        pa,pb=rng.sample(range(4),2);qa,qb=rng.sample(range(4),2)
        p=[];q=[];c=[];pairs=[]
        for i in range(1,M):
            if i==d0:
                x,y=pa,pb;p.append(values[x]-values[y]);q.append(0)
            elif i%g in (a0,g-a0):
                x,y=(qa,qb) if i%g==a0 else (qb,qa)
                p.append(0);q.append(values[x]-values[y])
            else:
                x=y=rng.randrange(4);p.append(0);q.append(0)
            c.append(values[x]+values[y]);pairs.append(tuple(sorted((x,y))))
        r,l=(2*values[rng.randrange(4)] for _ in range(2))
        two,three,*_=moments(p,q,c,r,l)
        assert not any(two)
        u=max(i for i,x in enumerate(p,1) if x);v=max(i for i,x in enumerate(q,1) if x)
        if u>v:u,v=v,u
        d=u+v-m-2
        assert pairs[d] in (pairs[u-1],pairs[v-1])
        stats['formal-second-collisions']+=1
        if not any(three[m+1:]):
            assert Counter(x for pair in pairs[d:u-1] for x in pair)==Counter(x for pair in pairs[v-1:] for x in pair)
            stats['formal-high-third-collisions']+=1
    print('VECTOR PASS',dict(stats))

if __name__=='__main__':vector_checks()
