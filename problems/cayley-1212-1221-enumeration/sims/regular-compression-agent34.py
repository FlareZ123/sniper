#!/usr/bin/env python3
"""Literal regular 1221 compression and free-middle triple checks."""
from collections import Counter
from math import comb, factorial
from fractions import Fraction

def words(k,m):
    rem=[m]*k
    w=[]
    def go():
        if len(w)==k*m:
            yield tuple(w); return
        for a in range(k):
            if rem[a]:
                rem[a]-=1;w.append(a)
                yield from go()
                w.pop();rem[a]+=1
    yield from go()

def endpoints(w,k):
    return [w.index(a) for a in range(k)],[len(w)-1-w[::-1].index(a) for a in range(k)]

def avoids(w,k):
    f,l=endpoints(w,k)
    return all(w[f[a]+1:l[a]].count(b)<=1 for a in range(k) for b in range(a+1,k))

def compress(w,k):
    f,l=endpoints(w,k)
    keep=set(f+l); c=[0]*k; free=[[] for _ in range(k)]; wit=set()
    for i,b in enumerate(w):
        if i in keep:continue
        active=[a for a in range(b) if f[a]<i<l[a]]
        if active:
            a=max(active,key=lambda a:l[a]);assert a not in wit;wit.add(a)
            keep.add(i);c[b]+=1
        else:free[b].append(i)
    for a in range(k):
        if c[a]==0:keep.add(free[a][0])
    inds=sorted(keep); core=tuple(w[i] for i in inds)
    s=Counter(core);assert sum(c)<=k-1 and min(s.values())>=3
    assert sum(v>=4 for v in s.values())<=(k-1)//2
    assert len(core)<=4*k-1 and avoids(core,k)
    cf,cl=endpoints(core,k)
    gaps=[]; restored=[]
    for j in range(len(core)+1):
        lo=inds[j-1]+1 if j else 0; hi=inds[j] if j<len(core) else len(w)
        n=hi-lo;gaps.append(n)
        if n:
            act=[a for a in range(k) if cf[a]<j<=cl[a]]
            assert act and w[lo:hi]==(min(act),)*n
            restored += [min(act)]*n
        if j<len(core):restored.append(core[j])
    assert tuple(restored)==w
    return core,tuple(gaps),sum(c)==0

def free_count(k):
    f=[1]
    for n in range(1,k+1):
        f.append(sum(comb(n-1,l)*f[l]*f[n-1-l]*(3*l+1)*(3*(n-1-l)+1) for l in range(n)))
    return f

if __name__=='__main__':
    tests=0;good=0
    expected=free_count(7)
    for k,m in [(1,3),(2,3),(3,3),(4,3),(2,4),(3,4),(2,5),(3,5),(2,6)]:
        seen=set();count=0;free=0
        for w in words(k,m):
            tests+=1
            if not avoids(w,k):continue
            good+=1;count+=1
            v,g,all_free=compress(w,k)
            assert (v,g) not in seen;seen.add((v,g))
            if all_free:free+=1
        if m==3:assert free==expected[k]
        print(k,m,count,free)
    for n in range(1,8):
        h1=Fraction(2**n*comb(3*n+1,n),3*n+1)
        h2=Fraction(2**(n+1)*comb(3*n+2,n),3*n+2)
        assert (3*h1-h2)*factorial(n)/2==expected[n]
        assert Fraction(factorial(n)*2**n*comb(3*n,n),(n+1)*(2*n+1))==expected[n]
    print('PASS', tests,'literal words;',good,'avoiders; free-middle counts',expected)
