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



def block_path_bound(component,start,q):
    """Upper bound from the weighted block-cut tree of the induced graph."""
    discovery={};low={};edge_stack=[];pieces=[];clock=0
    def dfs(u,parent):
        nonlocal clock
        clock+=1;discovery[u]=low[u]=clock
        for k in range(q):
            v=u^(1<<k)
            if v not in component:continue
            if v not in discovery:
                edge_stack.append((u,v));dfs(v,u);low[u]=min(low[u],low[v])
                if low[v]>=discovery[u]:
                    block=set()
                    while edge_stack:
                        edge=edge_stack.pop();block.update(edge)
                        if edge==(u,v):break
                    pieces.append(block)
            elif v!=parent and discovery[v]<discovery[u]:
                edge_stack.append((u,v));low[u]=min(low[u],discovery[v])
    for u in sorted(component):
        if u not in discovery:dfs(u,None)
    if not pieces:pieces=[set(component)]
    memberships={v:[] for v in component}
    for i,block in enumerate(pieces):
        for v in block:memberships[v].append(i)
    articulations={v for v,ids in memberships.items() if len(ids)>1}
    art_nodes={v:len(pieces)+i for i,v in enumerate(sorted(articulations))}
    tree=[[] for _ in range(len(pieces)+len(articulations))]
    weight=[0]*len(tree)
    for i,block in enumerate(pieces):
        weight[i]=len(block)-2
        for v in block&articulations:
            a=art_nodes[v];tree[i].append(a);tree[a].append(i)
    for v,a in art_nodes.items():weight[a]=1
    is_art=start in articulations
    node=art_nodes[start] if is_art else memberships[start][0]
    def walk(x,parent,acc):
        total=acc+weight[x]
        best=total+(1 if x<len(pieces) else 0)
        for y in tree[x]:
            if y!=parent:best=max(best,walk(y,x,total))
        return best
    return walk(node,-1,0)+(0 if is_art else 1)



def pair_block_path_bound(component,start,q):
    """Pair-specific block-cut bound using nu(B minus both segment endpoints)."""
    edge_stack=[];pieces=[];disc={};low={};clock=0
    def dfs(u,parent):
        nonlocal clock
        clock+=1;disc[u]=low[u]=clock
        for k in range(q):
            v=u^(1<<k)
            if v not in component:continue
            if v not in disc:
                edge_stack.append((u,v));dfs(v,u);low[u]=min(low[u],low[v])
                if low[v]>=disc[u]:
                    block=set()
                    while edge_stack:
                        edge=edge_stack.pop();block.update(edge)
                        if edge==(u,v):break
                    pieces.append(block)
            elif v!=parent and disc[v]<disc[u]:
                edge_stack.append((u,v));low[u]=min(low[u],disc[v])
    for u in sorted(component):
        if u not in disc:dfs(u,None)
    if not pieces:pieces=[set(component)]
    memberships={v:[] for v in component}
    for i,block in enumerate(pieces):
        for v in block:memberships[v].append(i)
    articulations={v for v,ids in memberships.items() if len(ids)>1}
    art_to_blocks={v:memberships[v] for v in articulations}
    @lru_cache(None)
    def internal(i,a,b):
        block=pieces[i]
        return min(len(block)-2,2*matching(block,q)-1,2*matching(block-{a},q),2*matching(block-{b},q),2*matching(block-{a,b},q)+1)
    @lru_cache(None)
    def block_dp(i,entry):
        block=pieces[i];best=0
        for x in block:
            if x!=entry:
                best=max(best,internal(i,entry,x)+1)
        for a in block & articulations:
            if a!=entry:
                best=max(best,internal(i,entry,a)+1+art_dp(a,i))
        return best
    @lru_cache(None)
    def art_dp(a,parent_block):
        return max((block_dp(i,a) for i in art_to_blocks[a] if i!=parent_block),default=0)
    if start in articulations:return 1+art_dp(start,-1)
    return 1+block_dp(memberships[start][0],start)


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
        if mode==3:
            nxt=[u^(1<<k) for k in range(q) if (u^(1<<k)) in reached]
            prefix_bound=(max(2*matching(reached-{u,v},q)+4 for v in nxt)
                          if nxt else 2)
            B=min(B,prefix_bound)
        if mode>=4:
            B=min(B,block_path_bound(reached,u,q)+1)
        if mode>=5:
            B=min(B,pair_block_path_bound(reached,u,q)+1)
        result=max(result,B)
    return min(parity,result)


def verify(path,q,depth,target,mode):
    raw=Path(path).read_bytes();nodes={}
    assert 1<=q<=7 and 0<=depth<target and mode in (0,1,2,3,4,5)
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
