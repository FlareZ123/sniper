#!/usr/bin/env python3
"""Exact finite diagnostics for forest and sandwich prefixification (Agent 76).
Standard library only. Proof is independent of test sizes.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb
import random

def sp(C):
    C=set(C)
    if '' in C: return None
    R={y[len(x):] for x in C for y in C if len(x)<len(y) and y.startswith(x)}
    todo=list(R)
    while todo:
        r=todo.pop()
        for c in C:
            if r==c: return None
            z=r[len(c):] if r.startswith(c) else c[len(r):] if c.startswith(r) else None
            if z is not None and z not in R: R.add(z);todo.append(z)
    return R

def prefix_free(C):
    C=list(C)
    return all(not y.startswith(x) for i,x in enumerate(C) for j,y in enumerate(C) if i!=j)

def minimal(C):
    return {c for c in C if not any(len(d)<len(c) and c.startswith(d) for d in C)}

def forest_prefix(C,tags=None,cut=(),replacement=None):
    C=set(C)
    par={c:max((d for d in C if len(d)<len(c) and c.startswith(d)),key=len,default=None) for c in C}
    for c in cut: par[c]=None
    roots={c for c,d in par.items() if d is None}
    gaps={c:c[len(d):] for c,d in par.items() if d is not None}
    if tags is None: tags=minimal(set(gaps.values()))
    tags=set(tags)
    names=[('root',r) for r in sorted(roots)]+[('tag',t) for t in sorted(tags)]
    if replacement is None: replacement={name:name[1] for name in names}
    assert set(replacement)==set(names)
    assert all(v and Counter(v)==Counter(name[1]) for name,v in replacement.items())
    assert prefix_free(replacement.values())
    tag_for={c:min((t for t in tags if g.startswith(t)),key=lambda t:(len(t),t)) for c,g in gaps.items()}
    output={}
    for c in C:
        chain=[];r=c
        while par[r] is not None:
            t=tag_for[r];g=gaps[r]
            chain.append((t,g[len(t):]));r=par[r]
        chain.reverse()
        output[c]=''.join(replacement['tag',t] for t,_ in chain)+replacement['root',r]+''.join(z for _,z in chain)
    assert prefix_free(output.values())
    assert all(Counter(c)==Counter(w) for c,w in output.items())
    return output

def stock_negative(C):
    K=max(map(len,C));H=Counter((len(c),c.count('a')) for c in C)
    for k in range(1,K+1):
        for r in range(k+1):
            v=comb(k,r)-sum(n*comb(k-i,r-j) for (i,j),n in H.items() if 0<=r-j<=k-i)
            if v<0:return k,r,v
    return None

def classify(C):
    R=sp(C)
    if R is None:return None
    return R,any(r.startswith(c) for r in R for c in C),any(c.startswith(r) for r in R for c in C)

def diagnostics():
    U=[''.join(w) for k in range(1,5) for w in product('ab',repeat=k)]
    counts=Counter();negative={}
    for m in range(1,6):
        for C in combinations(U,m):
            counts['inputs']+=1
            info=classify(C)
            if info is None:continue
            R,left,right=info;counts['UD']+=1;counts['class_'+str(int(left))+str(int(right))]+=1
            if not(left or right):
                forest_prefix(C);counts['terminal']+=1
                if R and not prefix_free(R):counts['terminal_comparable_R']+=1
            if not(left and right) and (neg:=stock_negative(C)):negative.setdefault((left,right),(C,R,neg))
    print('exhaustive',dict(counts),'one-sided negative',negative)
    rng=random.Random(761214);counts=Counter();negative={}
    for _ in range(100000):
        C=set()
        for i in range(rng.randint(2,12)):
            if C and rng.random()<0.45:
                p=rng.choice(sorted(C));w=p+''.join(rng.choices('ab',k=rng.randint(1,5)))
            else:w=''.join(rng.choices('ab',k=rng.randint(1,12)))
            C.add(w)
        info=classify(C)
        if info is None:continue
        R,left,right=info;counts['UD']+=1;counts['class_'+str(int(left))+str(int(right))]+=1
        if not(left or right):
            forest_prefix(C);counts['terminal']+=1
            if R and not prefix_free(R):counts['terminal_comparable_R']+=1
        if not(left and right) and (neg:=stock_negative(C)):negative.setdefault((left,right),(sorted(C),sorted(R),neg))
    print('random',dict(counts),'one-sided negative',negative)

def family(m):
    C={'x','y'}
    for i in range(1,m+1):
        C.add('x'+('uz')*i);C.add('x'+('uz')*(i-1)+'vw')
        C.add('y'+('vw')*i);C.add('y'+('vw')*(i-1)+'uz')
    code={a:'a'*i+'b'+'a'*(5-i) for i,a in enumerate('xyuvzw')}
    return {''.join(code[c] for c in w) for w in C}

def disjoint_rectangles(pairs):
    def comp(u,v):return u[:len(v)]==v or v[:len(u)]==u
    return all(not(comp(u,x) and comp(v,y)) for (u,v),(x,y) in combinations(pairs,2))

def guillotine(pairs):
    pairs=list(pairs);assert disjoint_rectangles(pairs)
    def go(rows):
        if len(rows)==1:
            j,u,v=rows[0];return {j:u+v}
        d=0 if all(u for j,u,v in rows) else 1
        assert all(row[d+1] for row in rows)
        groups=defaultdict(list)
        for j,u,v in rows:
            if d==0:groups[u[0]].append((j,u[1:],v))
            else:groups[v[0]].append((j,u,v[1:]))
        return {j:(t,)+w for t,rs in groups.items() for j,w in go(rs).items()}
    if not pairs:return []
    out=go([(j,u,v) for j,(u,v) in enumerate(pairs)])
    P=[out[j] for j in range(len(pairs))]
    assert all(not(v[:len(u)]==u) for i,u in enumerate(P) for j,v in enumerate(P) if i!=j)
    assert all(Counter(u+v)==Counter(w) for (u,v),w in zip(pairs,P))
    return P

def sandwich(B,records,replacement=None):
    B=set(B);cores={r for a,r,b in records}
    names=[('base',b) for b in sorted(B)]+[('core',r) for r in sorted(cores)]
    if replacement is None:replacement={name:name[1] for name in names}
    assert set(replacement)==set(names)
    assert all(v and Counter(v)==Counter(name[1]) for name,v in replacement.items())
    assert prefix_free(replacement.values())
    groups=defaultdict(list)
    for a,r,b in records:
        assert set(a+b)<=B;groups[r].append((a[::-1],b))
    output={b:replacement['base',b] for b in B}
    for r,rows in groups.items():
        for (u,v),w in zip(rows,guillotine(rows)):
            source=''.join(u[::-1])+r+''.join(v)
            target=replacement['core',r]+''.join(replacement['base',b] for b in w)
            assert source not in output;output[source]=target
    assert prefix_free(output.values())
    assert all(Counter(c)==Counter(w) for c,w in output.items())
    return output

def sandwich_diagnostics():
    words=[tuple(w) for k in range(3) for w in product('xy',repeat=k)]
    rect=list(product(words,repeat=2));n=0
    for k in range(1,6):
        for R in combinations(rect,k):
            if disjoint_rectangles(R):guillotine(R);n+=1
    print('exhaustive rectangle families',n)
    records=[(a,r,b) for r in ('z','w') for a,b in product(words[:3],repeat=2)]
    n=0
    for k in range(7):
        for R in combinations(records,k):
            C={'x','y'}|{''.join(a)+r+''.join(b) for a,r,b in R}
            ok=all(disjoint_rectangles([(a[::-1],b) for a,r,b in R if r==s]) for s in ('z','w'))
            assert ok==(sp(C) is not None)
            if ok:sandwich({'x','y'},R);n+=1
    print('one-core literal UD examples',n)
    C={'x','y','xz','yyzx'}
    info=classify(C);assert info and info[1] and not prefix_free(info[0])
    P=sandwich({'x','y'},[(('x',),'z',()),(('y','y'),'z',('x',))])
    print('sandwich example',C,info,P)

if __name__=='__main__':
    diagnostics()
    for m in range(1,51):
        C=family(m);R,left,right=classify(C)
        assert not(left or right);forest_prefix(C)
    print('structured terminal branching family m=1..50: PASS')
    sandwich_diagnostics()
