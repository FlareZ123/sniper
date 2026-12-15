#!/usr/bin/env python3
"""Exact beta-profile decoding for a rooted tree with at most one branch point."""
from collections import Counter
from fractions import Fraction as F
from math import factorial, comb
from check import profile, parts

def B(m,b):return F(factorial(m-1)*factorial(b),factorial(m+b))
def path(s):
    t=()
    for _ in range(s-1):t=(t,)
    return t

def spider(h,ss):
    t=tuple(sorted(map(path,ss)))
    for _ in range(h):t=(t,)
    return t

def tail_weight(n,k,d,known):
    # Count tail vectors of total k and support b. All arms whose sizes
    # are not yet known at <k are treated as having length >=k.
    a={(0,0):1}
    lengths=[s for s in known if s<k for _ in range(known[s])]
    lengths += [k]*(d-len(lengths))
    for s in lengths:
        q=Counter()
        for (r,b),v in a.items():
            for i in range(min(s,k-r)+1):q[r+i,b+(i>0)]+=v
        a=q
    return sum((v*B(n-k,b) for (r,b),v in a.items() if r==k),F(0))

def decode(a):
    n=len(a)-1
    if n==1:return (None,(1,))
    z=n*(n-1)*a[n-1]
    assert z.denominator==1
    z=int(z)
    if z==n:return (None,(n,))
    h=0 if z<n else None
    d=z if h==0 else z-n+1
    assert d>=2
    c=Counter(); A=[F(1,n),F(d,n*(n-1))]
    for k in range(2,n//2+1):
        if sum(c.values())==d:break
        m=n-k
        astar=tail_weight(n,k,d,{s:c[s] for s in c if s<k-1})
        if h is None:
            residual=sum(A,F(0))+astar-a[m]
            if residual>=F(1,n):
                h=k-1;residual-=F(1,n)
            cm=0
        else:
            residual=sum(A[max(0,k-h):],F(0))+astar+F(sum(c[s] for s in c if s>m),h+m+1)-a[m]
            cm=int(residual<0)
            residual+=F(cm,h+m+1)
        q=residual*m*(m+1)
        assert q.denominator==1 and q>=0,(n,k,h,d,c,q)
        c[k-1]=int(q); c[m]=cm
        A.append(astar-q*B(m,1))
    if sum(c.values())<d:
        assert n%2==1
        c[n//2]=d-sum(c.values())
    ss=tuple(s for s in sorted(c) for _ in range(c[s]))
    hh=n-1-sum(ss)
    assert h is None or h==hh
    return hh,ss

def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=22);a=p.parse_args()
    count=0
    for n in range(1,a.n+1):
        assert decode(profile(path(n)))==(None,(n,))
        count+=1
        for h in range(n-2):
            for ss in parts(n-h-1):
                if len(ss)<2:continue
                result=decode(profile(spider(h,ss)))
                assert result==(h,ss),(n,h,ss,result)
                count+=1
    print(f'PASS: {count} paths / stemmed spiders through {a.n}')
if __name__=='__main__':main()
