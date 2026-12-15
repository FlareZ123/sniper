#!/usr/bin/env python3
"""Independent exact replay of both ballot bijections, n <= 6."""
from itertools import product

def cayley_functions(n):
    for k in range(1,n+1):
        for f in product(range(1,k+1), repeat=n):
            if set(f)==set(range(1,k+1)): yield f

def cycle_data(f):
    n=len(f); roots=set()
    for x in range(1,n+1):
        seen={}; y=x
        while y not in seen:
            seen[y]=len(seen); y=f[y-1]
        cyc=[]; z=y
        while True:
            cyc.append(z); z=f[z-1]
            if z==y: break
        roots.update(cyc)
    return roots,{x:f[x-1] for x in roots},{x:f[x-1] for x in range(1,n+1) if x not in roots}

def permute_forest(roots,cycmap,parent,p):
    imgs=[p[x] for x in sorted(roots)]
    assert imgs==sorted(imgs), "root order must be preserved"
    roots2={p[x] for x in roots}; cyc2={p[x]:p[y] for x,y in cycmap.items()}
    assert set(cyc2)==roots2 and set(cyc2.values())==roots2
    return roots2,cyc2,{p[x]:p[y] for x,y in parent.items()}

def insert_block(ballot,pos,block):
    assert 1<=pos<=len(ballot)+1
    return ballot[:pos-1]+[block]+ballot[pos-1:]

def encode(n,roots,cycmap,parent):
    internal=set(parent.values())|roots
    assert set(parent)|roots==set(range(1,n+1))
    assert internal==set(range(1,len(internal)+1))
    i=len(internal); r=len(roots)
    if n==r:
        assert roots==set(range(1,r+1)) and not parent
        return [{x} for x in range(1,r+1)],roots,cycmap
    leaf=n; v=parent[leaf]
    children=[x for x,y in parent.items() if y==v]
    parent2=dict(parent); del parent2[leaf]
    if v in roots or len(children)>1:
        ballot,rr,cc=encode(n-1,roots,cycmap,parent2)
        return [b|{leaf} if j==v else b for j,b in enumerate(ballot,1)],rr,cc
    p={x:x for x in range(1,n)}; p[v]=i
    for u in range(v+1,i+1): p[u]=u-1
    rr,cc,pp=permute_forest(roots,cycmap,parent2,p)
    ballot,rr,cc=encode(n-1,rr,cc,pp)
    return insert_block(ballot,v,{leaf}),rr,cc

def decode(n,r,ballot,i,cycmap):
    if n==r:
        assert len(ballot)==r and all(b=={j} for j,b in enumerate(ballot,1))
        return set(range(1,r+1)),dict(cycmap),{}
    v=next(j for j,b in enumerate(ballot,1) if n in b); block=ballot[v-1]
    smaller=[set(b) for b in ballot]
    if len(block)>1:
        smaller[v-1].remove(n); rr,cc,pp=decode(n-1,r,smaller,i,cycmap)
        pp[n]=v; return rr,cc,pp
    assert n>r+1 and i<=n-1
    smaller.pop(v-1); rr,cc,pp=decode(n-1,r,smaller,i-1,cycmap)
    p={x:x for x in range(1,n)}; p[i]=v
    for u in range(v,i): p[u]=u+1
    rr,cc,pp=permute_forest(rr,cc,pp,p); pp[n]=v
    return rr,cc,pp

def normalized(ballot,r):
    pos={x:j for j,b in enumerate(ballot,1) for x in b}
    if any(pos[x]>=pos[y] for x in range(1,r+1) for y in range(x+1,r+1)): return False
    if len({pos[x] for x in range(1,r+1)})!=r: return False
    return r==len(pos) or (r+1 in pos and pos[r+1] in {pos[x] for x in range(1,r+1)})

def ordered_partitions(n):
    for k in range(1,n+1):
        for a in product(range(k),repeat=n):
            if set(a)==set(range(k)):
                yield [frozenset(i+1 for i,b in enumerate(a) if b==j) for j in range(k)]

def ordered_partitions_of(items):
    items=list(items)
    if not items: yield []; return
    for k in range(1,len(items)+1):
        for a in product(range(k),repeat=len(items)):
            if set(a)==set(range(k)):
                yield [frozenset(items[i] for i,b in enumerate(a) if b==j) for j in range(k)]

def split(ballot,r,mark):
    n=sum(map(len,ballot))
    if n==r:
        return ("unit",) if mark==0 else ("product",tuple(frozenset() for _ in range(r)),tuple(() for _ in range(r)))
    x=r+1; dpos=[next(j for j,b in enumerate(ballot) if l in b) for l in range(1,r+1)]
    j=dpos.index(next(k for k,b in enumerate(ballot) if x in b))
    gaps=[]; start=0
    for p in dpos: gaps.append([frozenset(b) for b in ballot[start:p]]); start=p+1
    gaps.append([frozenset(b) for b in ballot[start:]])
    sets=[]
    for l,p in enumerate(dpos):
        s=set(ballot[p])-{l+1}
        if l==j: s.remove(x)
        sets.append(frozenset(s))
    out=[]
    for l in range(r):
        if l<j: out.append(gaps[l])
        elif l>j: out.append(gaps[l+1])
        else:
            left,right=list(gaps[j]),list(gaps[j+1])
            if mark==0: out.append(left+[frozenset({x})]+right)
            elif not right: sets[j]=frozenset(set(sets[j])|{x}); out.append(left)
            else: out.append(left+[frozenset(set(right[0])|{x})]+right[1:])
    return ("product",tuple(sets),tuple(tuple(b) for b in out))

def split_inverse(target,r):
    if target[0]=="unit": return [{j} for j in range(1,r+1)],0
    if target[0]=="product" and all(not s for s in target[1]) and all(not b for b in target[2]):
        return [{j} for j in range(1,r+1)],1
    _,sets0,ballots0=target; sets=[set(s) for s in sets0]; ballots=[list(b) for b in ballots0]; x=r+1
    j=next((j for j,s in enumerate(sets) if x in s),None); mark=1
    if j is not None:
        sets[j].remove(x); gaps=[list(b) for b in ballots]; gaps.insert(j+1,[])
    else:
        j=next(j for j,b in enumerate(ballots) if any(x in z for z in b)); b=ballots[j]
        k=next(k for k,z in enumerate(b) if x in z)
        right=b[k+1:] if len(b[k])==1 else [frozenset(set(b[k])-{x})]+b[k+1:]
        if len(b[k])==1: mark=0
        gaps=[list(z) for z in ballots]; gaps[j]=b[:k]; gaps.insert(j+1,list(right))
    out=[]
    for l in range(r):
        out.extend(gaps[l]); block=set(sets[l])|{l+1}
        if l==j: block.add(x)
        out.append(frozenset(block))
    out.extend(gaps[-1]); return out,mark

def all_targets(n,r):
    suffix=list(range(r+1,n+1))
    if not suffix:
        yield ("product",tuple(frozenset() for _ in range(r)),tuple(() for _ in range(r))); return
    if r==0: return
    for a in product(range(2*r),repeat=len(suffix)):
        sets=[set() for _ in range(r)]; items=[[] for _ in range(r)]
        for x,s in zip(suffix,a):
            (sets if s<r else items)[s if s<r else s-r].add(x) if s<r else items[s-r].append(x)
        choices=[list(ordered_partitions_of(xs)) for xs in items]
        for bs in product(*choices):
            yield ("product",tuple(frozenset(s) for s in sets),tuple(tuple(b) for b in bs))

def main():
    images={}
    for n in range(1,7):
        for f in cayley_functions(n):
            roots,cyc,parent=cycle_data(f); r=len(roots)
            ballot,rr,cc=encode(n,roots,cyc,parent)
            assert normalized(ballot,r)
            key=(tuple(tuple(sorted(b)) for b in ballot),tuple(sorted(cc.items())))
            bucket=images.setdefault((n,r),set()); assert key not in bucket,(f,key); bucket.add(key)
            rr2,cc2,pp2=decode(n,r,ballot,len(set(parent.values())|roots),cc)
            back=tuple(cc2[x] if x in rr2 else pp2[x] for x in range(1,n+1))
            assert back==f,(f,back,ballot)
    for n in range(1,7):
        for r in range(1,n+1):
            ballots=[b for b in ordered_partitions(n) if normalized(b,r)]
            perms=[p for p in product(range(1,r+1),repeat=r) if set(p)==set(range(1,r+1))]
            expected={(tuple(tuple(sorted(b)) for b in ballot),tuple((j+1,p[j]) for j in range(r))) for ballot in ballots for p in perms}
            assert images.get((n,r),set())==expected,(n,r,len(images.get((n,r),set())),len(expected))
            got=set()
            for b in ballots:
                for mark in (0,1):
                    t=split(b,r,mark); assert t not in got,(n,r,b,mark); got.add(t)
                    rb,rm=split_inverse(t,r); assert rb==b and rm==mark,(n,r,b,mark,t,rb,rm)
            targets=set(all_targets(n,r))
            if n==r: targets.add(("unit",))
            assert got==targets,(n,r,len(got),len(targets))
    assert not [b for b in ordered_partitions(1) if normalized(b,0)]
    assert split([],0,0)==("unit",) and split([],0,1)==("product",(),())
    assert split_inverse(("unit",),0)==([],0) and split_inverse(("product",(),()),0)==([],1)
    print("PASS forest/ballot bijection with arbitrary permutation R-structures, all Cayley functions n<=6")
    print("PASS marked split/merge inverse, all normalized ballots and all E^r Bal^r targets n<=6")
    print("PASS r=0 and n=r degeneracies")

if __name__=="__main__": main()
