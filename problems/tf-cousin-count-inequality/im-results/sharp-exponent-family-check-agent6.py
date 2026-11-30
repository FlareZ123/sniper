#!/usr/bin/env python3
"""Exact group checks of arbitrary-exponent sharp family, small parameter tuples."""
from itertools import product

def run(exps):
    n=len(exps); mod=tuple(1<<e for e in exps); wsize=1<<(n-1)
    zero=(0,)*n; b=(1,)+zero[1:]
    def add(a,b):return tuple((a[i]+b[i])%mod[i] for i in range(n))
    def neg(a):return tuple(-a[i]%mod[i] for i in range(n))
    def jt(a,i):return a if not i else (a[0],)+tuple(-a[j]%mod[j] for j in range(1,n))
    def jw(a,w):return (a[0],)+tuple((-a[j] if w>>(j-1)&1 else a[j])%mod[j] for j in range(1,n))
    def dw(w):return (0,)+tuple(w>>(j-1)&1 for j in range(1,n))
    def mul(g,h):
        a,i,w=g; k,j,v=h
        k=jw(k,w)
        if j:k=add(k,neg(dw(w)))
        z=add(a,jt(k,i))
        if i and j:z=add(z,b)
        return z,i^j,w^v
    e=(zero,0,0)
    def sig(g):
        k,i,w=g
        a=neg(k)
        if i:a=add(a,neg(b))
        return add(a,jt(dw(w),i)),i,w
    gens=[(tuple(int(i==j) for i in range(n)),0,0) for j in range(n)]+[(zero,1,0)]+[(zero,0,1<<j) for j in range(n-1)]
    def inv(g):
        h=g
        while mul(g,h)!=e:h=mul(h,g)
        return h
    igens=[inv(g) for g in gens]; sgens=[sig(g) for g in gens]
    allg=[(k,i,w) for k in product(*(range(m) for m in mod)) for i in (0,1) for w in range(wsize)]
    assert len(set(allg))==len(allg)
    for g in allg:
        assert sig(sig(g))==g
        for s,ss in zip(gens,sgens):assert sig(mul(g,s))==mul(sig(g),ss)
    fixed=sum(sig(g)==g for g in allg)
    invol={g for g in allg if mul(g,sig(g))==e}
    seen=set(); classes={}
    for g in invol:
        if g in seen:continue
        seen.add(g); todo=[g]
        for p in todo:
            for s1,s2 in zip(igens,sgens):
                y=mul(mul(s1,p),s2)
                assert y in invol and y[1:]==g[1:]
                if y not in seen:seen.add(y);todo.append(y)
        classes[g[1:]]=classes.get(g[1:],0)+1
    assert seen==invol
    assert fixed==1<<n
    expected={(0,0):1,**{(1,w):1<<(n-1) for w in range(wsize)}}
    assert classes==expected,(exps,classes,expected)
    return len(allg),len(invol),sum(classes.values())

if __name__=='__main__':
    count=states=0
    for n in range(1,5):
        c=st=0
        for exps in product(range(1,4),repeat=n):
            if sum(exps)+n>12:continue
            sz,ni,nc=run(exps); c+=1;st+=sz
        count+=c;states+=st
        print(f'rank {n}: {c} exponent tuples, {st} group elements; all fixed counts and exterior classes correct',flush=True)
    print(f'total {count} groups, {states} elements',flush=True)
