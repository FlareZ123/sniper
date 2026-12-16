# Exact diagnostic for central subtraction and smaller balancing.
# Python 3 standard library only. Proof is analytic, not finite extrapolation.
from collections import Counter
from itertools import accumulate
def cycle_count(p):
    n=sum(p);a=[];s=n
    for k in p:s-=k;a.extend(range(s,s+k))
    seen=set();c=0
    for j in range(n):
        if j in seen:continue
        c+=1
        while j not in seen:seen.add(j);j=a[j]
    return c
def balanced(p):
    n=sum(p)
    return n%2==0 and n//2 in accumulate(p)
def smaller(p):
    n=sum(p)
    if balanced(p):return p
    for j,s in enumerate(accumulate(p)):
        if 2*s>n:break
    L=p[:j];a=p[j];R=p[j+1:]
    l,r=sum(L),sum(R)
    assert a>abs(l-r)
    if l==r:raise ValueError('fixed central block')
    if l>r:return smaller(p[::-1])[::-1]
    d=r-l;u=a%d
    q=L+((u,) if u else ())+(d-u,)+R
    assert balanced(q) and sum(q)==2*r<n
    return q
def compositions(n):
    for mask in range(1<<(n-1)):
        p=[];a=1
        for k in range(n-1):
            if mask>>k&1:p.append(a);a=1
            else:a+=1
        yield tuple(p+[a])
def check(N=16):
    count=0;maps=Counter();stats=[]
    for n in range(1,N+1):
        cyclic=bal=0
        for p in compositions(n):
            c=cycle_count(p)
            for i,a in enumerate(p):
                d=abs(sum(p[:i])-sum(p[i+1:]))
                if d and a>=d:
                    q=p[:i]+((a-d,) if a>d else ())+p[i+1:]
                    assert cycle_count(q)==c,(p,q,c)
                    count+=1
            if c!=1:continue
            cyclic+=1
            if balanced(p):bal+=1;continue
            if n==1:continue
            q=smaller(p);assert cycle_count(q)==1
            maps[n,q]+=1
        stats.append((n,cyclic,bal))
    assert max(maps.values())<=4
    print('PASS subtraction checks',count,'maps',sum(maps.values()),'maximum fiber',max(maps.values()))
    print('n, cyclic, balanced:',stats)
if __name__=='__main__':check()
