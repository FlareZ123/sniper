from math import comb
from functools import lru_cache

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

@lru_cache(None)
def fail(h):
    if h==0: return [0]
    k=(1<<h)-2
    branch=[comb(k,i) for i in range(k+1)]+[0]
    for i,x in enumerate(fail(h-1)): branch[i+1]+=x
    return mul(branch,branch)

@lru_cache(None)
def tail(n,d):
    if d<=0: return 1<<n
    if d>n: return 0
    c=comb(n,d); total=c
    for k in range(d,n):
        c=c*(n-k)//(k+1); total+=c
    return total

def cap(n,d,h):
    m=(1<<(h+1))-2
    assert n>=m
    return tail(n,d)-sum(x*tail(n-m,d-k) for k,x in enumerate(fail(h)) if x)

def lower(d):
    if d==0: return 0
    n=max(2,d)
    while cap(n,d,1)<1<<d: n+=1
    return n

def scan(maxd,maxh):
    n=1; rows=[]; counts=[0]*(maxh+1)
    for d in range(1,maxd+1):
        while tail(n,d)<1<<d: n+=1
        for h in range(1,min(maxh,d)+1):
            if (1<<(h+1))-2>n: break
            if cap(n,d,h)<1<<d:
                rows.append((d,n,h)); counts[h]+=1; break
    return counts,rows

if __name__=='__main__':
    expected=[2,3,5,6,8,9,10,12,13,14,16,17,18,20,21,22,23,25,26]
    assert [lower(d) for d in range(1,20)]==expected
    counts,rows=scan(1000,5)
    assert counts==[0,36,15,3,1,3]
    assert (50,66,4) in rows
    print('Exact lower bounds:',expected)
    print('First-failing-cut counts:',counts)
    print('Obstructed depths:',rows)
