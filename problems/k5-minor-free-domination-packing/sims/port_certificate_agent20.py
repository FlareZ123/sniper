#!/usr/bin/env python3
"""Finite diagnostics for the subdivision-port and bonus-slot theorems.
No external packages. Analytic proofs do not depend on these checks.
"""
from functools import lru_cache
from itertools import product
import random


def word(n, p, q):
    k, r = divmod(n, 3)
    if r == 0:
        w = list('110' * k + '11')
        w[0], w[-1] = str(p), str(q)
        return ''.join(w)
    if r == 1:
        if p and q:
            return '110' * k + '101'
        if not p and q:
            return ('110' * (k + 1))[::-1]
        w = list('110' * (k + 1))
        w[0] = str(p)
        return ''.join(w)
    if not p and not q:
        return '0' + '110' * (k + 1)
    w = '110' * (k + 1) + str(q if p else 0)
    return w if p else w[::-1]


def loss(n, p, q):
    return int((n % 3 == 1 and p and q) or (n % 3 == 2 and (p or q)))


def base(n):
    k, r = divmod(n, 3)
    return 2*k+r


def block(n, slots, groups):
    """Check every local slot choice tiles the complement by triples."""
    witnesses = {x for group in groups for i in group for x in slots[i]}
    assert len({x for s in slots for x in s}) == sum(map(len, slots))
    assert all(1 <= x <= n for s in slots for x in s)
    assert all(len({x for i in group for x in slots[i]}) >= 3 for group in groups)
    assert all(not set(range(i,i+3)) <= witnesses for i in range(1,n-1))
    for group in groups:
        seen = {group[0]}
        while True:
            nxt = seen | {i for i in group if any(abs(x-y)<=2 for j in seen for x in slots[i] for y in slots[j])}
            if nxt == seen:
                break
            seen = nxt
        assert seen == set(group)
    count = 0
    for pick in product(*slots):
        intervals = [0]+sorted(pick)+[n+1]
        assert all((b-a-1)%3==0 for a,b in zip(intervals,intervals[1:]))
        count += 1
    return witnesses, 2*((n-len(slots))//3)+len(slots), len(groups), count


def credit(n):
    q, r = divmod(n,15)
    return q + int(r in (5,7,8,10,11,12,13,14))


def blocks(n):
    q, r = divmod(n,15)
    out = [(15,[(1,4,7),(8,11),(12,)],[(0,),(1,2)])]*q
    if r == 12:
        out.append((12,[(1,4,7),(8,11),(12,)],[(0,),(1,2)]))
        r = 0
    elif r in (7,10,13):
        out.extend([(3,[],[])]*((r-7)//3))
        out.append((7,[(1,4,7)],[(0,)]))
        r = 0
    elif r in (5,8,11,14):
        out.extend([(3,[],[])]*((r-5)//3))
        out.append((5,[(1,),(2,5)],[(0,1)]))
        r = 0
    k, r = divmod(r,3)
    out.extend([(3,[],[])]*k)
    if r:
        out.append((r,[(i,) for i in range(1,r+1)],[]))
    return out


def exact(adj):
    n = len(adj)
    rows = [(1<<i)|sum(1<<j for j in adj[i]) for i in range(n)]
    @lru_cache(None)
    def W(s):
        if not s: return 0
        a=s&-s
        return min(1+W(s^a),*(2+W(s&~r) for r in rows if r&a))
    @lru_cache(None)
    def L(s):
        bad=next((r&s for r in rows if (r&s).bit_count()>2),0)
        if not bad:return s.bit_count()
        return max(L(s^(1<<i)) for i in range(n) if (bad>>i)&1)
    return W,L


def add(adj,u,v):
    adj[u].add(v); adj[v].add(u)


def new(adj):
    adj.append(set());return len(adj)-1


def random_model(rng):
    # Loopless cores, arbitrary connectivity; small exact numerical tests need not be planar.
    h=rng.randint(1,4)
    edges=[(u,v,rng.randint(3,7)) for u in range(h) for v in range(u+1,h) if rng.random()<.48]
    if h+sum(l-1 for _,_,l in edges)>17:return None
    adj=[set() for _ in range(h)]
    ports=[]
    for u,v,ell in edges:
        path=[u]+[new(adj) for _ in range(ell-1)]+[v]
        for a,b in zip(path,path[1:]):add(adj,a,b)
        ports.append((u,v,ell-3))
    dt=[0]*h; D=0
    for r in range(h):
        for _ in range(rng.randrange(3)):
            size=rng.randint(1,3)
            if len(adj)+size>19:continue
            branch=[set() for _ in range(size)]
            for i in range(1,size):add(branch,i,rng.randrange(i))
            wb,lb=exact(branch); full=(1<<size)-1
            b,d=wb(full),wb(full^1)
            assert (b,d)==(lb(full),lb(full^1))
            D+=d;dt[r]+=b-d
            off=len(adj)
            for a in branch:adj.append({off+j for j in a})
            add(adj,r,off)
    a=[max(2-d,0) for d in dt]
    B=2*h+D+sum(base(n) for _,_,n in ports)
    best=10**9
    for bits in product(range(2),repeat=2*len(ports)):
        used=[0]*h;pen=0
        for i,(u,v,n) in enumerate(ports):
            p,q=bits[2*i:2*i+2];used[u]+=p;used[v]+=q;pen+=loss(n,p,q)
        if all(x<=y for x,y in zip(used,a)):
            best=min(best,sum(y-x for x,y in zip(used,a))+pen)
    w,l=exact(adj);full=(1<<len(adj))-1
    L0=l(full^((1<<h)-1))
    assert L0==B-best,(h,edges,dt,B,best,L0)
    assert L0<=l(full)<=w(full)<=B
    if best==0:assert w(full)==l(full)==B
    return best==0


def main():
    # Exact local maximum by an independent two-state-prefix DP.
    local=0
    for n in range(301):
        for p,q in product(range(2),repeat=2):
            w=word(n,p,q)
            assert len(w)==n+2 and w[0]==str(p) and w[-1]==str(q) and '111' not in w
            target=base(n)+p+q-loss(n,p,q)
            assert w.count('1')==target
            states={(p,):p}
            for i in range(1,n+2):
                nxt={}
                for s,c in states.items():
                    for x in ((q,) if i==n+1 else (0,1)):
                        if s==(1,1) and x:continue
                        t=(s+(x,))[-2:];nxt[t]=max(nxt.get(t,-1),c+x)
                states=nxt
            assert max(states.values())==target
            local+=1
    cases=0
    for n in range(301):
        offset=weight=groups=0;ws=set()
        for k,slots,gs in blocks(n):
            wi,ww,gg,cc=block(k,slots,gs)
            ws.update(offset+x for x in wi);offset+=k;weight+=ww;groups+=gg;cases+=cc
        assert offset==n and groups-(weight-base(n))==credit(n)
        assert all(not set(range(i,i+3))<=ws for i in range(1,n-1))
    rng=random.Random(20261203);count=equality=0
    while count<300:
        result=random_model(rng)
        if result is None:continue
        count+=1;equality+=result
    print(f'{local} exact local port maxima, {cases} slot-choice checks across 301 lengths, {count} decorated core exact L0 comparisons ({equality} zero-deficit W=L cases): PASS')

if __name__=='__main__':main()
