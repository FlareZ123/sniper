#!/usr/bin/env python3
"""Finite diagnostics for sharp fixed-deficit connected completion.
Standalone. Tests topology and nonconstant reservoir routing, not asymptotics.
"""
from collections import Counter, defaultdict
from dataclasses import dataclass
from functools import lru_cache
import argparse, random

def events(top):
    if top is None:
        return ()
    out = [('F', 0)]
    for i, b in enumerate(top):
        out.extend((('F', i+1), ('L', i)) if b else (('L', i), ('F', i+1)))
    return tuple(out+[('L', len(top))])

def active_gaps(ev):
    ans = [()]; active = set()
    for t,i in ev:
        if t == 'F': active.add(i)
        else: active.remove(i)
        ans.append(tuple(sorted(active)))
    return tuple(ans)

@lru_cache(None)
def gaps(top):
    return active_gaps(events(top))

@dataclass(frozen=True)
class Arc:
    a: int
    b: int
    top: tuple
    order: tuple
    swallowed: tuple
    free: tuple
    route: frozenset
    descendants: tuple

@lru_cache(None)
def arcs(top):
    ev = events(top); gs = gaps(top); r = 0 if top is None else len(top)+1
    fi = {i:j for j,(a,i) in enumerate(ev) if a=='F'}
    li = {i:j for j,(a,i) in enumerate(ev) if a=='L'}
    out = []
    for a in range(len(gs)):
        for b in range(a,len(gs)):
            if len(gs[a])>1 or len(gs[b])>1 or (a==b and gs[a]): continue
            sw = tuple(i for i in range(r) if a<=fi[i] and li[i]<b)
            seq=[]
            for j in range(len(gs)):
                ins = ([('F',r)] if j==a else [])+([('L',r)] if j==b else [])
                for e in ins:
                    seq.append(('g',j)); seq.append(e)
                seq.append(('g',j))
                if j<len(ev) and ev[j][1] not in sw: seq.append(ev[j])
            order=tuple(i for t,i in seq if t=='F')
            if order!=tuple(i for t,i in seq if t=='L'): continue
            ix={i:j for j,i in enumerate(order)}
            active=set(); route=set(); seen=set(); desc=defaultdict(set)
            k=0; good=True
            for t,i in seq:
                if t=='F': active.add(ix[i]); k+=1
                elif t=='L': active.remove(ix[i]); k+=1
                else:
                    v=tuple(sorted(active)); seen.add(v)
                    if len(v)>2 or (len(v)==2 and v[1]!=v[0]+1): good=False; break
                    if gs[i]:
                        assert v
                        route.add((v,gs[i]))
                    elif not v: desc[i].add(k)
            if not good or any((i,) not in seen for i in range(len(order))): continue
            nt=tuple(int((i,i+1) in seen) for i in range(len(order)-1))
            assert all(not gaps(nt)[q] for ds in desc.values() for q in ds)
            out.append(Arc(a,b,nt,order,sw,tuple(i for i in (a,b) if not gs[i]),frozenset(route),tuple((i,tuple(sorted(desc[i]))) for i,g in enumerate(gs) if not g)))
    return tuple(out)

def demands(path):
    ans=[{} for _ in range(len(path)+1)]
    ans[-1]={i:0 for i,g in enumerate(gaps(path[-1].top)) if not g}
    for j in range(len(path)-1,-1,-1):
        T=path[j]
        ans[j]={i:T.free.count(i)+sum(ans[j+1][q] for q in ds) for i,ds in T.descendants}
    return ans

def dummy_block(top, mapping, g):
    ev=events(top); r=len(top)+1
    left=max((i for t,i in ev[:g] if t=='L'),default=-1)
    right=min((i for t,i in ev[g:] if t=='F'),default=r)
    a=-1 if left==-1 else mapping.index(left)
    b=len(mapping) if right==r else mapping.index(right)
    ret=list(range(a+1,b)); assert all(mapping[i] is None for i in ret)
    return ret

def bridge(top,g):
    return int(0<g<len(gaps(top))-1)

def reserve_check(top,mapping,F):
    r=len(top)+1
    assert [i for i in mapping if i is not None]==list(range(r))
    for i,b in enumerate(top):
        if b: assert mapping.index(i+1)==mapping.index(i)+1
    for g,v in F.items(): assert len(dummy_block(top,mapping,g))>=v+bridge(top,g)

def lift_key(mapping,key):
    return tuple(mapping.index(i) for i in key)

def complete(path):
    assert len(path) and path[0].top==() and len(path[0].free)==2
    F=demands(path); d=sum(len(T.free) for T in path)
    left=F[1][0]; right=F[1][2]
    assert left+right==d-2
    mapping=[None]*left+[0]+[None]*right
    top=(); stat=Counter(); permanent=set()
    reserve_check(top,mapping,F[1])
    for j,T in enumerate(path[1:],1):
        r=len(top)+1; gs=gaps(top); n=len(mapping)
        for root in permanent:
            assert root in T.order
            q=T.order.index(root)
            assert q in (0,len(T.order)-1)
            for new,old in T.route:
                if len(old)==2 and root in old: assert len(new)==2 and q in new
        permanent={T.order.index(i) for i in permanent}
        E=[T.a,T.b]; pos=[None,None]; skip=None
        if len(T.free)==0:
            pos=[mapping.index(gs[g][0]) for g in E]
        elif len(T.free)==1:
            k=0 if not gs[E[0]] else 1
            other=1-k; R=mapping.index(gs[E[other]][0]); pos[other]=R
            block=dummy_block(top,mapping,E[k]); assert block
            inward=block if k==0 else block[::-1]
            if len(inward)>=2: pos[k]=inward[-2]
            else:
                pos[k]=inward[-1]
                if abs(R-pos[k])==1:
                    assert F[j][E[k]]==1 and not bridge(top,E[k])
                    skip=('append',pos[k]); stat['skipped append']+=1
        elif T.a!=T.b:
            pos=[dummy_block(top,mapping,T.a)[-1],dummy_block(top,mapping,T.b)[0]]
        else:
            g=T.a; block=dummy_block(top,mapping,g)
            child=dict(T.descendants)[g]; assert len(child)==2
            x,y=[F[j+1][q]+bridge(T.top,q) for q in child]
            assert len(block)>=x+y+1
            if x and y: pos=[block[x-1],block[len(block)-y]]
            elif not x: skip=('birth',block[0]); stat['skipped birth']+=1
            else: skip=('birth',block[-1]); stat['skipped birth']+=1
        if skip is not None:
            C=mapping.copy(); assert C[skip[1]] is None; C[skip[1]]=r
            assert not T.swallowed
            nm=[None if i is None else T.order.index(i) for i in C]
            new_root=T.order.index(r)
            for new,old in T.route:
                if lift_key(nm,new)!=lift_key(mapping,old):
                    assert skip[0]=='append' and len(new)==2 and new_root in new
                    assert len(old)==1 and new_root in (0,len(T.order)-1)
            permanent.add(new_root)
        else:
            assert pos[0]+2<=pos[1],(top,mapping,T,pos)
            ct=(1,)*(n-1); cgs=gaps(ct)
            ca,cb=[cgs.index((i,)) for i in pos]
            CT=next(t for t in arcs(ct) if t.a==ca and t.b==cb)
            assert not CT.free and all(CT.top)
            assert tuple(i for i in (mapping[k] for k in CT.swallowed) if i is not None)==T.swallowed
            C=[mapping[i] if i<n else r for i in CT.order]
            nm=[None if i is None else T.order.index(i) for i in C]
            for new,old in T.route:
                edge=(lift_key(nm,new),lift_key(mapping,old))
                assert edge in CT.route,(top,mapping,T,CT,edge)
            if not T.free and T.top==top and len(T.swallowed)==1:
                assert len(CT.swallowed)==1
                stat['neutral']+=1
            else: stat['simulated exceptional']+=1
        top=T.top; mapping=nm
        reserve_check(top,mapping,F[j+1])
    return stat

def run(depth,cap,random_count,seed):
    checks=Counter(); histories=0
    def dfs(top,d,path):
        nonlocal histories
        if path:
            checks.update(complete(path)); histories+=1
        if len(path)==depth:return
        for T in arcs(top):
            q=d+len(T.free)
            if q<=cap:dfs(T.top,q,path+[T])
    dfs(None,0,[])
    print('exhaustive histories:',histories,'events:',dict(checks),flush=True)
    rng=random.Random(seed); checks=Counter()
    for _ in range(random_count):
        path=[]; d=0; top=None; B=rng.randrange(4,cap+6)
        for j in range(rng.randrange(3,40)):
            ts=[T for T in arcs(top) if d+len(T.free)<=B]
            if not ts: break
            T=rng.choice(ts);path.append(T);d+=len(T.free);top=T.top
        checks.update(complete(path))
    print('random histories:',random_count,'seed:',seed,'events:',dict(checks),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--depth',type=int,default=6);ap.add_argument('--cap',type=int,default=8);ap.add_argument('--random',type=int,default=3000);ap.add_argument('--seed',type=int,default=3620261213);a=ap.parse_args();run(a.depth,a.cap,a.random,a.seed)
