#!/usr/bin/env python3
"""Exact constructor and seeded diagnostics for suffix-closed skeleton packing."""
from collections import Counter, defaultdict
import random

def sp(C):
    C = list(C)
    if len(set(C)) != len(C) or '' in C: return False
    todo = [v[len(u):] for u in C for v in C if len(u)<len(v) and v.startswith(u)]
    seen=set()
    while todo:
        s=todo.pop()
        if s in seen: continue
        seen.add(s)
        for w in C:
            if s.startswith(w): t=s[len(w):]
            elif w.startswith(s): t=w[len(s):]
            else: continue
            if not t: return False
            if t not in seen: todo.append(t)
    return True

def pc(u,v): return u.startswith(v) or v.startswith(u)
def pf(C): return len(set(C))==len(C) and all(not pc(u,v) for i,u in enumerate(C) for v in C[i+1:])

def frontier(F,alphabet='ab'):
    assert F and pf(F)
    parents={w[:i] for w in F for i in range(len(w))}
    return sorted({u+x for u in parents for x in alphabet if u+x not in parents and u+x not in F})

def parse(S,w):
    ts=[]
    while w:
        matches=[s for s in S if w.startswith(s)]
        if not matches: break
        assert len(matches)==1
        s=matches[0];ts.append(s);w=w[len(s):]
    return ts,w

def suffix_closed(F):
    return all(not parse(F,w[i:])[1] for w in F for i in range(len(w)+1))

def decomp(F,H,w):
    ts,r=parse(F+H,w)
    idx=[i for i,t in enumerate(ts) if t in H]
    assert idx,'UD high word must contain a hole'
    i,j=idx[0],idx[-1]
    return ''.join(reversed(ts[:i])),''.join(ts[i:j+1]),''.join(ts[j+1:])+r,len(idx)

def rectangles(items):
    # list of (left,right,source identity)
    if not items: return {}
    if len(items)==1:
        l,r,w=items[0];return {w:l+r}
    if all(l for l,r,w in items):
        parts=defaultdict(list)
        for l,r,w in items:parts[l[0]].append((l[1:],r,w))
    elif all(r for l,r,w in items):
        parts=defaultdict(list)
        for l,r,w in items:parts[r[0]].append((l,r[1:],w))
    else: raise AssertionError('overlapping rectangles')
    return {w:x+z for x,part in parts.items() for w,z in rectangles(part).items()}

def replace(F,C):
    assert set(F)<=set(C) and suffix_closed(F)
    H=frontier(F);assert pf(F+H)
    groups=defaultdict(list)
    for w in C:
        if w in F:continue
        l,k,r,_=decomp(F,H,w);groups[k].append((l,r,w))
    if not pf(list(groups)): return None
    P={w:w for w in F}
    for k,g in groups.items():
        assert all(not(pc(l,l2) and pc(r,r2)) for i,(l,r,w) in enumerate(g) for l2,r2,w2 in g[i+1:])
        P.update({w:k+z for w,z in rectangles(g).items()})
    assert set(P)==set(C) and pf(list(P.values()))
    assert all(Counter(w)==Counter(v) for w,v in P.items())
    return P

def short_skeleton(w,t):
    p=[i for i,x in enumerate(w) if x=='a'];short=[i for i in range(len(p)-1) if p[i+1]-p[i]-1<t]
    if not short:return ''
    return w[p[short[0]]:p[short[-1]+1]+1]

def run(seed=4127202612075,trials=3000):
    rng=random.Random(seed);passed=0;words=0;new=0;groups=0;maxrank=0;partial=0;multi=0;examples=[]
    for i in range(trials):
        if i%2==0:
            t=rng.randint(1,5);F=['b','a'+'b'*t]
        else:
            t=0;r=rng.randint(2,5);F=['a'*j+'b' for j in range(r)]
        H=frontier(F);q=rng.randint(1,4);C=F.copy()
        for j in range(60):
            parts=[rng.choice(F) for _ in range(rng.randrange(5))]
            for k in range(q):
                parts.append(rng.choice(H));parts.extend(rng.choice(F) for _ in range(rng.randrange(5)))
            w=''.join(parts)
            if rng.randrange(3)==0:
                x=rng.choice(F+H);w+=x[:rng.randrange(len(x))]
            if w not in C and sp(C+[w]): C.append(w)
            if len(C)>=18:break
        P=replace(F,C);assert P is not None
        passed+=1;words+=len(C);maxrank=max(maxrank,max(w.count('a') for w in C))
        ds=[decomp(F,H,w) for w in C if w not in F]
        groups+=len({k for l,k,r,q in ds});multi+=len(ds)-len({k for l,k,r,q in ds});partial+=sum(bool(parse(F+H,w)[1]) for w in C)
        if t:
            high=[w for w in C if w not in F];ss=sorted(set(short_skeleton(w,t) for w in high))
            if not pf(ss) and not pf([w[::-1] for w in ss]) and len({w.count('a') for w in high})>1:
                new+=1
                if not pf(C) and not pf([w[::-1] for w in C]): examples.append((sum(map(len,C)),F,C,P))
    print('seed',seed,'codes',passed,'words',words,'core_groups',groups,'same_core_extra',multi,'partial_residuals',partial,'max_a',maxrank,'beyond_prior_antichains',new)
    if examples:
        _,F,C,P=min(examples,key=lambda x:x[0]);print('example F',F,'C',C,'P',P)

if __name__=='__main__': run()
