#!/usr/bin/env python3
"""Exact enumeration of two-type prefixes, up to simultaneous conjugation."""
def partitions(n,lo=1):
    if n==0:
        yield ()
    for i in range(lo,n+1):
        for p in partitions(n-i,i):
            yield (i,)+p
def canonical(lengths):
    sig=[]; start=0
    for l in lengths:
        sig.extend(range(start+1,start+l));sig.append(start);start+=l
    return sig
def extension(n,sig,a):
    b=n-2-a; allmask=(1<<n)-1; E=[0]*n
    def rec(c,s,aa,bb,holes):
        if aa>a or bb>b or holes.bit_count()>2:return
        if c==n:
            if aa==a and bb==b:
                for i in range(n):
                    if holes>>i&1:E[i]|=allmask^s
            return
        rec(c+1,s,aa,bb,holes|(1<<c))
        if not (s>>c&1):rec(c+1,s|(1<<c),aa+1,bb,holes)
        if not (s>>sig[c]&1):rec(c+1,s|(1<<sig[c]),aa,bb+1,holes)
    rec(0,0,0,0,0)
    return E
def min_extensions(n,E):
    mt=[-1]*n
    def aug(i,seen):
        for j in range(n):
            if not (E[i]>>j&1) and j not in seen:
                seen.add(j)
                if mt[j]<0 or aug(mt[j],seen):mt[j]=i;return True
        return False
    return n-sum(aug(i,set()) for i in range(n))
for n in range(3,10):
    count=0; best=n
    for lens in partitions(n):
        sig=canonical(lens); mass=0; cutoff=0
        for l in lens:
            if l>=mass:cutoff=mass
            mass+=l
        for a in range(n-1):
            E=extension(n,sig,a);count+=1
            assert all(e==(1<<n)-1 for e in E[cutoff:]), (n,lens,a,E,cutoff)
            v=min_extensions(n,E)
            assert v>=(n+1)//2, (n,lens,a,v)
            best=min(best,v)
    assert best==(n+1)//2 if n>=4 else best==3
    print(f'n={n}: {count} cycle-type/count cases; sharp minimum={best}')
