"""Exact bounded-displacement diagnostic, fixed types and descending excursion chains."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import factorial, prod
import sys


def carries(c):
    q=[0]
    for x in c:q.append(max(0,q[-1]+x-1))
    return q+list(range(q[-1]-1,-1,-1))


def edges(c):
    q=carries(c)
    h=max((i for i,x in enumerate(c) if x==1),default=-1)
    for i,x in enumerate(c):
        if not x or i<h or (x==1 and i!=h):continue
        j=i+1;b=j
        while q[b]:b+=1
        d=b-j
        if d<=2:yield i,d,b,c[:i]+(x-1,)+c[i+1:]


def groups(c):
    q=carries(c);g=[];a=[]
    for i,x in enumerate(c):
        if q[i+1]>0 and x:a.append(i)
        if not q[i+1] and a:g.append(tuple(a));a=[]
    if a:g.append(tuple(a))
    return g


@lru_cache(None)
def fibers(c):
    if not any(c):return {():1}
    out=defaultdict(int)
    for i,d,b,a in edges(c):
        for w,k in fibers(a).items():out[(d,)+w]+=k
    return dict(out)


def diagnostic(c):
    q=carries(c);gs=groups(c);word=[];labels=[];seen=[set(),set()]
    # Types are fixed by initial carry; every positive-excursion label
    # must completely finish before any smaller label of that excursion.
    def walk(a):
        if not any(a):
            for parity in (0,1):
                sig=(tuple(word),tuple(j for d,j in zip(word,labels) if d%2==parity))
                assert sig not in seen[parity], (c,parity,sig)
                seen[parity].add(sig)
            return 1
        total=0
        for i,d,b,s in edges(a):
            if not fibers(s):continue
            if c[i]==2:
                expect=q[i+1] if a[i]==2 else q[i+1]-1
            else:expect=q[i+1]
            assert d==expect,(c,a,i,d,expect)
            for g in gs:
                if i in g:assert all(not a[j] for j in g if j>i),(c,a,i,g)
            word.append(d);labels.append(i)
            total+=walk(s)
            word.pop();labels.pop()
        return total
    return walk(c)


def main(limit=10):
    for n in range(1,limit+1):
        states,admissible,words,paths,pure,checked,external2=0,0,0,0,0,0,0
        for c in product(range(3),repeat=n):
            fs=fibers(c);states+=1
            if not fs:continue
            admissible+=1;words+=len(fs);paths+=sum(fs.values())
            q=carries(c);e=q[n];p=sum(c)-e
            assert max(q)<=2
            if n<=7:checked+=diagnostic(c)
            if 1 not in c:
                pure+=1;external2+=e==2;t=c.count(2)
                gs=groups(c);s=[len(g) for g in gs]
                assert sum(s)==t
                assert max(fs.values())<=factorial(t)//prod(factorial(k)for k in s)
                assert max(fs.values())<=factorial((p+1)//2),(c,fs)
            # All-state theorem (analytic proof; finite check is not a premise).
            assert max(fs.values())<=factorial((p+1)//2),(c,p,fs)
            if e==2 and c[-1]==2:
                u=c[:-1]+(0,);uq=carries(u)
                B=sum(x==2 and q[i+1]==2 for i,x in enumerate(c))
                r2=sum(x==1 and q[i+1]==2 for i,x in enumerate(c))
                den=prod(factorial(sum(u[i]==2 or (u[i]==1 and uq[i+1]==2) for i in g)) for g in groups(u))
                assert uq[n]==0 and den>=B+r2
        fibers.cache_clear()
        print(n,states,admissible,words,paths,pure,checked,external2,flush=True)

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv[1:])>0 else 9)
