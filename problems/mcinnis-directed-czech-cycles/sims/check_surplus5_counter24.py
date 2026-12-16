#!/usr/bin/env python3
"""Exhaustive exact rank certificate for the surplus-five obstruction."""
def parts(n, total, lo, hi):
    if n == 0:
        if total == 0:
            yield ()
        return
    for a in range(lo, min(hi, total // n) + 1):
        if total-a <= (n-1)*hi:
            for tail in parts(n-1,total-a,a,hi):
                yield (a,)+tail

def rank_mod(rows,n,p=101):
    a=[list(r) for r in rows]
    rank=0
    for j in range(n):
        k=next((k for k in range(rank,len(a)) if a[k][j]%p),None)
        if k is None:
            continue
        a[k],a[rank]=a[rank],a[k]
        u=pow(a[rank][j],-1,p)
        a[rank]=[(x*u)%p for x in a[rank]]
        for k in range(rank+1,len(a)):
            u=a[k][j]
            a[k]=[(x-u*y)%p for x,y in zip(a[k],a[rank])]
        rank+=1
    return rank

def row(mask):
    return tuple((mask>>i)&1 for i in range(7))

def rows(d,w):
    return [r for r in map(row,range(128)) if sum(a*b for a,b in zip(r,w))==d]

def check():
    w=(2,3,4,5,6,7,8)
    for d,expected_count,expected in [(17,1198,[w]),(18,1597,[])]:
        raw=0
        good=[]
        for x in parts(7,2*d+1,1,d):
            raw+=1
            if rank_mod(rows(d,x),7)==7:
                good.append(x)
        assert raw==expected_count and good==expected,(d,raw,good)
        print(d,raw,good)
    a=rows(17,w)
    assert a==[row(m) for m in [29,43,52,71,76,82,97]]
    z=(4,8,6,2,5,7,3)
    assert rank_mod(a,7)==7
    assert all(sum(x*y for x,y in zip(r,w))==17 for r in a)
    assert all(sum(a[j][i]*z[j] for j in range(7))==17 for i in range(7))
    assert sum(w)==sum(z)==35 and min(z)>=2
    print("PASS")
if __name__=="__main__":
    check()
