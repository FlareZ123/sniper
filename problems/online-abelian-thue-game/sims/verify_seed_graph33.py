#!/usr/bin/env python3
"""Literal verifier for fixed-q seed/discrepancy-cube strategy certificates.
No packed words, interval masks, solver cache, or solver-dependent ordering.
Every legal reply is enumerated. The graph bound uses first-exit components
and exact bipartite maximum matching, independently of generator code.
"""
from collections import Counter, deque
from pathlib import Path
from functools import lru_cache
import argparse
import hashlib


def rename(w):
    m={}
    return tuple(m.setdefault(x,len(m)+1) for x in w)


def orbit(w): return min(rename(w),rename(w[::-1]))


@lru_cache(None)
def safe(w):
    return all(Counter(w[i:i+k])!=Counter(w[i+k:i+2*k])
               for k in range(1,len(w)//2+1)
               for i in range(len(w)-2*k+1))


def forbidden(w,g,o,q):
    out=set()
    for i in range(g+1):
        for j in range(g,len(w)+1):
            a,b=Counter(w[i:g]),Counter(w[g:j])
            d=[b[c]-a[c] for c in range(1,q+1)]
            if all(x in (0,1 if o>>k&1 else -1) for k,x in enumerate(d)):
                out.add(sum(1<<k for k,x in enumerate(d) if x))
    assert 0 in out
    return out


def matching(vertices,q):
    """Kuhn augmenting paths on the actual bipartite induced cube graph."""
    mate={}
    def augment(u,seen):
        for k in range(q):
            v=u^(1<<k)
            if v not in vertices or v in seen: continue
            seen.add(v)
            if v not in mate or augment(mate[v],seen):
                mate[v]=u
                return True
        return False
    return sum(augment(u,set()) for u in sorted(vertices) if u.bit_count()%2==0)


def bound(w,g,o,q,mode):
    bad=forbidden(w,g,o,q)
    v0=sum(v.bit_count()%2==0 for v in bad);v1=len(bad)-v0
    parity=min((1<<q)-2*v0+2,(1<<q)-2*v1+1)
    if mode==0:return parity
    allowed=set(range(1<<q))-bad
    legal=[1<<(c-1) for c in range(1,q+1) if safe(w[:g]+(c,)+w[g:])]
    result=1
    for u in legal:
        if u not in allowed: continue
        reached={u};todo=deque([u])
        while todo:
            v=todo.popleft()
            for k in range(q):
                y=v^(1<<k)
                if y in allowed and y not in reached:
                    reached.add(y);todo.append(y)
        E=sum(v.bit_count()%2==0 for v in reached);O=len(reached)-E
        B=min(2*E+2,2*O+1)
        if mode>=2:
            B=min(B,2*matching(reached,q)+2,2*matching(reached-{u},q)+3)
        if mode>=3:
            nxt=[u^(1<<k) for k in range(q) if (u^(1<<k)) in reached]
            prefix_bound=(max(2*matching(reached-{u,v},q)+4 for v in nxt)
                          if nxt else 2)
            B=min(B,prefix_bound)
        result=max(result,B)
    return min(parity,result)


def verify(path,q,depth,target,mode):
    raw=Path(path).read_bytes();nodes={}
    assert 1<=q<=7 and 0<=depth<target and mode in (0,1,2,3)
    for ln,line in enumerate(raw.decode().splitlines(),1):
        p=line.split();assert len(p) in (3,4),(ln,line)
        w=() if p[0]=='-' else tuple(map(int,p[0]))
        assert len(w)<=depth and all(1<=x<=q for x in w) and safe(w),(ln,w)
        k=orbit(w);assert k not in nodes,(ln,w)
        g=int(p[2]);assert 0<=g<=len(w),(ln,g)
        if p[1]=='seed' and len(p)==4:
            o=int(p[3]);assert 0<=o<1<<q
            nodes[k]=(w,g,o)
        elif p[1]=='move' and len(p)==3 and len(w)<depth:
            nodes[k]=(w,g,None)
        else: raise AssertionError((ln,p))
    seen=set();terms=[];improved=0
    def go(k):
        nonlocal improved
        if k in seen:return
        w,g,o=nodes[k];seen.add(k)
        if o is not None:
            # A terminal with no legal reply wins in one move irrespective of cube.
            if not any(safe(w[:g]+(c,)+w[g:]) for c in range(1,q+1)): B=1
            else:B=bound(w,g,o,q,mode)
            assert len(w)+B<=target,(w,g,o,B,target)
            terms.append(len(w)+B)
            if len(w)+bound(w,g,o,q,0)>target:improved+=1
        else:
            for c in range(1,q+1):
                v=w[:g]+(c,)+w[g:]
                if safe(v):go(orbit(v))
    go(())
    assert len(seen)==len(nodes),(len(seen),len(nodes))
    print(f'PASS q={q} T(q)<={target}, depth<={depth}, '
          f'{len(seen)} reachable nodes, {len(terms)} seed terminals, '
          f'{improved} terminals needing non-parity/one-step bound, max total={max(terms)}')
    print('certificate sha256',hashlib.sha256(raw).hexdigest())


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('certificate');p.add_argument('q',type=int)
    p.add_argument('depth',type=int);p.add_argument('target',type=int);p.add_argument('--mode',type=int,default=0)
    a=p.parse_args();verify(a.certificate,a.q,a.depth,a.target,a.mode)
