"""Independent exact checks for Snort colour switches and ordinary cycle GFs.
All exhaustive counts are integers; crossover tables are optional float illustrations.
"""
from collections import Counter
from itertools import product
from math import comb, exp, cosh, factorial
from fractions import Fraction


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def path_count(n, k, b, r, h):
    m = b+r
    if m == 0:
        return int(h == 0)
    if h == 0:
        return C(n,m) if not b or not r else 0
    l = h+1
    a, d = (l+1)//2, l//2
    return C(n-k*h,m)*(C(b-1,a-1)*C(r-1,d-1)+C(b-1,d-1)*C(r-1,a-1))


def cycle_count(n,k,b,r,h):
    m=b+r
    if h == 0:
        return C(n,m) if not b or not r else 0
    if h%2 or not b or not r:
        return 0
    j=h//2
    v=n*C(b-1,j-1)*C(r-1,j-1)*C(n-k*h-1,m-1)
    assert v%j==0
    return v//j


def occupied_switches(word,cycle):
    a=[c for c in word if c]
    h=sum(x!=y for x,y in zip(a,a[1:]))
    if cycle and a:
        h+=a[-1]!=a[0]
    return h


def legal(word,k,game,cycle):
    n=len(word)
    for i in range(n):
        if not word[i]: continue
        for j in range(i+1,n):
            if not word[j]: continue
            d=min(j-i,n-j+i) if cycle else j-i
            if d<=k and (game=='cis' or (word[i]==word[j])==(game=='col')):
                return False
    return True


def literal(n,k,game,cycle,by_switch=False):
    out=Counter()
    for w in product(range(3),repeat=n):
        if legal(w,k,game,cycle):
            key=(w.count(1),w.count(2))
            if by_switch: key+=(occupied_switches(w,cycle),)
            out[key]+=1
    return out


def switch_check():
    count=0
    for n in range(10):
        for k in range(1,n+2):
            for cycle in (False,True):
                d=literal(n,k,'snort',cycle,True)
                f=cycle_count if cycle else path_count
                for b in range(n+1):
                    for r in range(n-b+1):
                        for h in range(n+1):
                            assert d[b,r,h]==f(n,k,b,r,h),(n,k,cycle,b,r,h,d[b,r,h],f(n,k,b,r,h))
                            count+=1
    print('Exact Snort coefficient/switch comparisons:',count)


def ordinary_col_count(n,b,r):
    m=b+r; e=n-m
    if m==0:return 1
    if e==0:
        return 2*int(b==r) if n>=2 else int(m==1)
    out=Fraction(0)
    for a in range(min(b,e)+1):
        for c in range(min(r,e-a)+1):
            for d in range(min(b-a,r-c,e-a-c)+1):
                l=a+c+d; v=b-a-d
                if l and v==r-c-d and v>=0:
                    out+=Fraction(n,l)*C(e-1,l-1)*C(l,a)*C(l-a,c)*(2**d)*C(v+l-1,l-1)
    assert out.denominator==1
    return int(out)


def ordinary_cycle_check():
    count=0
    for n in range(2,12):
        d=literal(n,1,'col',True)
        for b in range(n+1):
            for r in range(n-b+1):
                assert d[b,r]==ordinary_col_count(n,b,r),(n,b,r,d[b,r],ordinary_col_count(n,b,r))
                count+=1
    print('Ordinary Col cyclic run coefficient comparisons:',count)


def cooldown(k,game):
    if game=='col':
        states=[(a,b) for a in range(k+1) for b in range(k+1) if a!=b or not a]
    elif game=='snort':
        states=[(0,0)]+[(i,0) for i in range(1,k+1)]+[(0,i) for i in range(1,k+1)]
    else:
        states=list(range(k+1))
    def moves(s):
        if game=='cis':
            yield max(s-1,0),0
            if not s:
                yield k,1; yield k,2
            return
        a,b=s;aa,bb=max(a-1,0),max(b-1,0)
        yield (aa,bb),0
        if (not a if game=='col' else not b):yield (k,bb),1
        if (not b if game=='col' else not a):yield (aa,k),2
    lookup={s:i for i,s in enumerate(states)}
    return [[(lookup[t],c) for t,c in moves(s)] for s in states]


def cycle_trace(n,k,game):
    T=cooldown(k,game);out=Counter()
    if n==0:return Counter({(0,0):1})
    for start in range(len(T)):
        dp=Counter({(start,0,0):1})
        for _ in range(n):
            nd=Counter()
            for (s,b,r),v in dp.items():
                for t,c in T[s]: nd[t,b+(c==1),r+(c==2)]+=v
            dp=nd
        for (s,b,r),v in dp.items():
            if s==start:out[b,r]+=v
    if n<=k and game!='snort':
        out[1,0]+=n;out[0,1]+=n
        if game=='col':out[1,1]+=n*(n-1)
    return +out


def trace_check():
    count=0
    for n in range(9):
        for k in range(1,6):
            for game in ('col','snort','cis'):
                d=literal(n,k,game,True)
                assert d==cycle_trace(n,k,game),(n,k,game,d,cycle_trace(n,k,game))
                count+=1
    print('Independent corrected cooldown traces:',count)


def concentration_check():
    # Full coefficientwise thresholds, compare normalized probabilities.
    count=0
    for n in range(11):
        for cycle in (False,True):
            col=literal(n,1,'col',cycle); sn=literal(n,1,'snort',cycle)
            for a in (1,2,3):
                zc=sum(v*a**(b+r) for (b,r),v in col.items())
                zs=sum(v*a**(b+r) for (b,r),v in sn.items())
                for h in range(n+1):
                    vc=sum(v*a**(b+r) for (b,r),v in col.items() if abs(b-r)<=h)
                    vs=sum(v*a**(b+r) for (b,r),v in sn.items() if abs(b-r)<=h)
                    assert vc*zs>=vs*zc,(n,cycle,a,h)
                    count+=1
    print('Exact imbalance CDF comparisons:',count)

if __name__=='__main__':
    switch_check(); ordinary_cycle_check(); trace_check(); concentration_check()
