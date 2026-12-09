from itertools import combinations
from collections import defaultdict, Counter
from random import Random

def capped(n,E):
    return all(not ((i,t) in E and (r,j) in E) or (i,j) in E
               for i,r,t,j in combinations(range(n),4))

def all_capped(n):
    if n==0:
        yield set(); return
    j=n-1
    for old in all_capped(j):
        for mask in range(1<<j):
            nbr={i for i in range(j) if mask>>i&1}
            if all(not (r in nbr and i<r<t) or i in nbr
                   for i,t in old for r in range(i+1,t)):
                yield old | {(i,j) for i in nbr}

def partition(n,E,b,c):
    N=1; H=0
    while N<n: N*=b; H+=1
    neighbors=[set() for _ in range(n)]
    for i,j in E: neighbors[j].add(i)
    forward=[[] for _ in range(n)]
    for i,j in sorted(E): forward[i].append(j)
    Y=defaultdict(set); out=[]
    for j in range(n):
        size=b
        while size<=N:
            a=j//size*size; w=size//b; k=(j-a)//w
            Lend=a+k*w
            ns=[i for i in neighbors[j] if a<=i<Lend]
            if ns:
                r=max(ns); out.append(({r},{j}))
                s=b
                while s<=size:
                    d=r//s*s; v=s//b; k2=(r-d)//v
                    if k2: Y[(d,s,k2)].add(j)
                    s*=b
            size*=b
    sumX=0; sumY=0
    for (a,s,k),cols in Y.items():
        w=s//b; cutoff=a+(k+1)*w-1
        rows=list(range(a,min(a+k*w,n)))
        sumX+=len(rows); sumY+=len(cols)
        fs={i:next((t for t in forward[i] if t>cutoff),n) for i in rows}
        rows.sort(key=lambda i:(fs[i],i))
        aN=1; h=0
        while aN<len(rows): aN*=c; h+=1
        groups=defaultdict(set)
        for j in cols:
            p=sum(fs[i]<=j for i in rows)
            if not p: continue
            start=0; size=aN
            while size>1:
                w=size//c; q=(p-start)//w
                if q:
                    groups[(start,start+q*w)].add(j)
                    start+=q*w
                if start==p: break
                size=w
            if start<p: groups[(start,p)].add(j)
        for (lo,hi),js in groups.items(): out.append((set(rows[lo:hi]),js))
    count=Counter((i,j) for X,Z in out for i in X for j in Z)
    assert set(count)==E and all(v==1 for v in count.values()), (n,E,b,c,count)
    assert sumX<=n*(b-1)*H
    assert sumY<=n*H*(H+1)//2
    return sum(len(X)+len(Z) for X,Z in out)

if __name__=='__main__':
    total=0
    for n in range(1,7):
        for E in all_capped(n):
            for b,c in ((2,2),(3,2),(2,3),(3,3),(4,5)):
                partition(n,E,b,c); total+=1
    rng=Random(20261205)
    for n in (8,16,32,64):
        for _ in range(50):
            p=rng.choice([.02,.08,.2,.4]); E={(i,j) for i,j in combinations(range(n),2) if rng.random()<p}
            for j in range(n):
                for r in range(j-1,-1,-1):
                    if (r,j) in E:
                        for i in range(r):
                            if any((i,t) in E for t in range(r+1,j)):
                                E.add((i,j))
            assert capped(n,E)
            for b,c in ((2,2),(3,4),(5,3),(8,8)):
                partition(n,E,b,c); total+=1
    print('PASS',total,'partition instances')
