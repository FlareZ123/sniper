#!/usr/bin/env python3
"""Exact class-parameter regression, not a proof of the general formulas."""
from collections import Counter
from functools import reduce, lru_cache
from itertools import product, combinations_with_replacement
from math import gcd, factorial, prod


def vp(n,p):
    z=0
    while n%p==0:
        n//=p; z+=1
    return z


def parts(n,lo=1):
    if n==0: yield ()
    else:
        for j in range(lo,n+1):
            for tail in parts(n-j,j): yield (j,)+tail


def colored_partitions(t,cs,alternating=False):
    for lam in parts(t):
        if alternating and (t-len(lam))%2: continue
        counts=Counter(lam)
        blocks=[list(combinations_with_replacement(range(len(cs)),m)) for m in counts.values()]
        for labels in product(*blocks):
            order=1; odd=False
            for (l,m),col in zip(counts.items(),labels):
                order*=l**m*prod(cs[i] for i in col)
                for a in Counter(col).values():
                    order*=factorial(a)
                    if l%2 and a>=2: odd=True
                if l%2==0: odd=True
            yield order//(2 if alternating and odd else 1)


def sym_classes(t):
    return [prod(l**m*factorial(m) for l,m in Counter(lam).items()) for lam in parts(t)]


def delta(cs): return reduce(gcd,cs)


def regular_check(cs,table):
    n=len(table); assert all(table[0][i]==table[i][0]==i for i in range(n))
    def cycles(s):
        unvisited=set(range(n)); out=[]
        while unvisited:
            x=min(unvisited); c=[]
            while x in unvisited:
                c.append(x); unvisited.remove(x); x=table[s][x]
            out.append(c)
        return out
    actual=0; prime_min={p:10**9 for p in (2,3,5,7,11,13)}
    for s in range(n):
        cy=cycles(s); k=len(cy); ell=len(cy[0]); assert all(len(c)==ell for c in cy)
        which={x:i for i,c in enumerate(cy) for x in c}
        central=[u for u in range(n) if table[u][s]==table[s][u]]
        actions=[tuple(which[table[u][c[0]]] for c in cy) for u in central]
        for word in product(range(len(cs)),repeat=k):
            h=sum(all(word[j]==word[a[j]] for j in range(k)) for a in actions)
            actual=gcd(actual,h*prod(cs[i] for i in word))
        for p in prime_min:
            vals=sorted(vp(c,p) for c in cs); d=vals[0]; gap=vals[1]-d if len(vals)>1 else 10**9
            prime_min[p]=min(prime_min[p],k*d+min(vp(len(central),p),vp(ell,p)+gap))
    assert actual==prod(p**e for p,e in prime_min.items()),(cs,n,actual,prime_min)
    return actual


def cyclic(n):return [[(i+j)%n for j in range(n)] for i in range(n)]
def abelian(n,m):return [[((i//m+j//m)%n)*m+(i%m+j%m)%m for j in range(n*m)] for i in range(n*m)]
def dihedral(m):return [[((i//2+(-1)**(i%2)*(j//2))%m)*2+(i%2+j%2)%2 for j in range(2*m)] for i in range(2*m)]


def cyc_classes(cs,p):
    out=[p*c for c in cs for _ in range(p-1)]
    for w in product(range(len(cs)),repeat=p):
        if w!=min(w[i:]+w[:i] for i in range(p)):continue
        out.append(prod(cs[i] for i in w)*(p if len(set(w))==1 else 1))
    return out


def predict_next(d,h,p):
    if d: return d+1, (p-1)*h+(h*(h-1)//2 if p==2 and d==1 else 0)
    if h==1: return 1,None
    return 0,(h**p-h)//p


def comp(t,h):
    if h==1:yield (t,)
    else:
        for m in range(t+1):
            for tail in comp(t-m,h-1):yield (m,)+tail


def f_equal(t,h,p):
    n=t+h-1; s=0; power=p
    while power<=n:
        s+=max(0,n//power-h+1);power*=p
    return s


@lru_cache(None)
def f_weighted(t,p,weights):
    if t==0:return 0
    h=len(weights)
    if t<p:
        return t*weights[0]
    best=10**100
    for q in range(max(0,(t-h*(p-1)+p-1)//p),t//p+1):
        r=t-p*q; rc=0
        for w in weights:
            a=min(r,p-1);rc+=a*w;r-=a
        assert not r
        best=min(best,rc+f_weighted(q,p,tuple(p*w+1 for w in weights)))
    return best


def main():
    bases=[[1],[2,2],[3,3,3],[6,2,3],[8,8,4,4,4],[12,4,3,3],sym_classes(4),[60,4,3,5,5],sym_classes(5),[12,18,24]]
    nsa=0
    for cs in bases:
        d=delta(cs)
        for t in range(3,8):
            assert delta(colored_partitions(t,cs))==d*gcd(t,d)
            nsa+=1
        for t in range(4,8):
            assert delta(colored_partitions(t,cs,True))==(d*d if t%2==0 else d*gcd(t,d*d))
            nsa+=1
        if len(cs)>1:
            for p in [2,3]:
                d0=min(vp(c,p) for c in cs);h=sum(vp(c,p)==d0 for c in cs)
                vals=sorted(vp(c,p) for c in cs)
                observed=delta(cyc_classes(cs,p))
                expect=d0+1 if d0 or h==1 else 0
                assert vp(observed,p)==expect
    nr=0
    for cs in bases[:4]+[[12,18,24],[4,12,16],[3,9,15]]:
        for table in [cyclic(t) for t in range(2,8)]+[abelian(2,2),abelian(2,4),dihedral(3),dihedral(4)]:
            regular_check(cs,table);nr+=1
    nw=0
    for p in [2,3,5]:
        for cs in bases:
            if len(cs)**p>40000:continue
            for _ in range(3):
                d=min(vp(c,p) for c in cs);h=sum(vp(c,p)==d for c in cs)
                h1=sum(vp(c,p)==1 for c in cs)
                new=cyc_classes(cs,p);d1=min(vp(c,p) for c in new);hnew=sum(vp(c,p)==d1 for c in new)
                pred_d,pred_h=predict_next(d,h,p)
                assert d1==pred_d and hnew==(p+h1 if pred_h is None else pred_h)
                for l in [2,3,5,7,11]:
                    if l!=p:assert vp(delta(cs),l)==vp(delta(new),l)
                nw+=1;cs=new
                if len(cs)**p>40000:break
    nf=0
    for p in [2,3,5,7]:
        for h in range(1,5):
            for t in range(0,22):
                exp=min(sum(vp(factorial(x),p) for x in m) for m in comp(t,h))
                assert exp==f_equal(t,h,p)
                weights=tuple(i%3 for i in range(h));weights=tuple(sorted(weights))
                exp2=min(sum(w*x+vp(factorial(x),p) for w,x in zip(weights,m)) for m in comp(t,h))
                assert exp2==f_weighted(t,p,weights),(t,p,weights,exp2,f_weighted(t,p,weights))
                nf+=2
    print('PASS:',nsa,'symmetric/alternating,',nr,'regular,',nw,'iterated cyclic histogram,',nf,'factorial optimization cases')
    for n in [5,8]:
        cs=sym_classes(n);d=delta(cs);h=sum(c%2==1 for c in cs)
        print('S_'+str(n), 'Delta=',d,'odd-centralizer classes=',h)

if __name__=='__main__':main()
