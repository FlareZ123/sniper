#!/usr/bin/env python3
"""Literal template and interval-cover diagnostics for the support-excess bound."""
from itertools import permutations
from random import Random


def template(bases, extras, root, block=()):
    p = len(bases)
    q0 = p // 2
    assert len(extras) == q0
    w = [root, bases[0]]
    for i, b in enumerate(bases):
        # Private gap of base i+1. The inserted block is wholly here.
        if i == 0:
            w.extend(block)
        if i % 2 == 1 and i < p-1:
            assert extras[(i-1)//2] < b
            w.append(b)
        w.append(root)
        if i == p-1:
            w.append(b)
            break
        w.append(bases[i+1])
        if p % 2 == 0 and i == p-2:
            x = extras[-1]
            assert x < min(b, bases[i+1])
            w.extend((x, min(b, bases[i+1]), x))
        else:
            w.append(extras[i//2])
        w.append(b)
    w.append(root)
    return w


def inspect(w, root):
    labels = sorted(set(w))
    assert root == labels[-1] and w[0] == w[-1] == root
    pos = {a: [i for i, b in enumerate(w) if a == b] for a in labels}
    assert all(len(v) >= 2 for v in pos.values())
    f = {a: pos[a][0] for a in labels}
    l = {a: pos[a][-1] for a in labels}
    for a in labels:
        for b in labels:
            if a < b:
                assert sum(f[a] < j < l[a] for j in pos[b]) <= 1, (w,a,b)
    witnesses = []
    for b in labels:
        for j in pos[b][1:-1]:
            c = [a for a in labels if a < b and f[a] < j < l[a]]
            assert c, (w,b,j)
            witnesses.append(max(c,key=l.get))
    assert sorted(witnesses) == labels[:-1], (w,witnesses)
    lower = labels[:-1]
    base = sorted((a for a in lower if not any(f[b] < f[a] < l[a] < l[b] for b in lower)), key=f.get)
    supports = {a: tuple(i+1 for i,b in enumerate(base) if max(f[a],f[b]) < min(l[a],l[b])) for a in lower if a not in base}
    return base, supports


def chain_inner(labels, root):
    # Saturated nested chain; only one marker per witness.
    a = sorted(labels, reverse=True)
    if not a:
        return []
    w = []
    for i,b in enumerate(a):
        w += [b, root if i == 0 else a[i-1]]
    return w + a[::-1]


def check_template(p, perm, block=(), r=0):
    q0 = p//2
    b, x = list(perm[:p]), list(perm[p:])
    if any(x[j] >= b[2*j+1] for j in range((p-1)//2)):
        return False
    if p%2 == 0 and x[-1] >= min(b[-2:]):
        return False
    root = max(list(perm)+list(block))+1
    w = template(b,x,root,block)
    bases,sup = inspect(w,root)
    assert bases == b
    for j in range((p-1)//2):
        assert sup[x[j]] == (2*j+1,2*j+2,2*j+3)
    if p%2 == 0:
        assert sup[x[-1]] == (p-1,p)
    assert len(sup) == q0+r
    assert all(s == (1,) for a,s in sup.items() if a not in x)
    return True


def greedy(p, fam):
    u=1
    out=[]
    while u<p:
        possible=[s for s in fam if s[0]<=u<s[1]]
        if not possible:
            return None
        s=max(possible,key=lambda x:(x[1],-x[0]))
        out.append(s)
        u=s[1]
    return out


def connected_cover(p, fam):
    if not fam:
        return False
    if set(i for a,b in fam for i in range(a,b+1)) != set(range(1,p+1)):
        return False
    seen={0}
    todo=[0]
    while todo:
        i=todo.pop()
        for j,(a,b) in enumerate(fam):
            if j not in seen and max(a,fam[i][0]) <= min(b,fam[i][1]):
                seen.add(j);todo.append(j)
    return len(seen)==len(fam)


def main():
    count=0
    for p in range(1,6):
        h=p+p//2
        for rem in permutations(range(1,h)):
            count+=check_template(p,(h,)+rem)
    rng=Random(7406)
    random_count=0
    for p in range(1,21):
        for r in range(1,11):
            h=p+p//2
            n=h+r
            for _ in range(20):
                ranks=list(range(1,n));rng.shuffle(ranks)
                perm=(n,)+tuple(ranks[:h-1]);inside=ranks[h-1:]
                # Force inequalities by drawing conditional independent rank assignments.
                perm=list(perm)
                for j in range((p-1)//2):
                    if perm[p+j] > perm[2*j+1]:
                        perm[p+j],perm[2*j+1]=perm[2*j+1],perm[p+j]
                if p%2==0:
                    j=p+p//2-1
                    k=min((p-2,p-1),key=lambda i:perm[i])
                    if perm[j]>perm[k]:
                        perm[j],perm[k]=perm[k],perm[j]
                assert check_template(p,perm,chain_inner(inside,n),r)
                random_count+=1
    covers=0
    for p in range(1,7):
        supports=[(i,j) for i in range(1,p+1) for j in range(i,min(p,i+2)+1)]
        for mask in range(1,1<<len(supports)):
            fam=[s for i,s in enumerate(supports) if (mask>>i)&1]
            if not connected_cover(p,fam):
                continue
            chosen=greedy(p,fam)
            assert chosen is not None
            assert p//2 <= len(chosen) <= p-1
            assert all(sum(a<=i<=b for a,b in chosen)<=3 for i in range(1,p+1))
            covers+=1
    print(f'PASS: {count} exact small templates, {random_count} inserted chains, {covers} connected support families')


if __name__=='__main__':
    main()
