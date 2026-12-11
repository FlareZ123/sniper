"""Independent exact enumeration and all-parameter construction regression.
Run with Python 3; only stdlib. Universal proofs are in the manuscript."""
from collections import Counter
from itertools import combinations

def dyck_pairs(k):
    def go(i, opens, closes, queue, es):
        if i==2*k:
            yield tuple(es);return
        if opens<k:
            yield from go(i+1,opens+1,closes,queue+[i],es)
        if closes<opens:
            yield from go(i+1,opens,closes+1,queue[1:],es+[(queue[0],i)])
    yield from go(0,0,0,[],[])

def compositions(k):
    if k==0:
        yield ()
    else:
        for a in range(1,k+1):
            for tail in compositions(k-a):
                yield (a,)+tail

def strong_pairs(k):
    for comp in compositions(k):
        i=0;es=[]
        for a in comp:
            es.extend((i+j,i+a+j) for j in range(a));i+=2*a
        yield tuple(es)

def lift(p,t,n):
    u=[i for i in range(1,n+1) if i!=t]
    return tuple((u[i],u[j]) for i,j in p)

def source_missing(k):
    n=2*k+1
    return ({(1,j) for j in range(2,k)} | {(j,n) for j in range(k+3,2*k+1)} |
            {(i,j) for i in (k-2,k-1) for j in (2*k-2,2*k-1)})

def strong_missing(k):
    q=2*(k//2)
    return (set(combinations((1,2,3),2)) |
            {(i,j) for i in (1,2,3) for j in range(5,q+2,2)} |
            {(i,q+2) for i in (1,2)} |
            ({(i,q+3) for i in (1,2)} if k%2 else set()))

def check_source():
    m=source_missing(5)
    h=Counter(sum(e not in m for e in lift(p,t,11)) for p in dyck_pairs(5) for t in range(1,12))
    assert h=={2:60,3:308,4:94},h
    m={(1,2),(1,3),(1,5),(1,6),(2,3),(2,5),(2,6),(3,5)}
    h=Counter(sum(e not in m for e in lift(p,t,9)) for p in strong_pairs(4) for t in range(1,10))
    assert h=={2:13,3:59},h
    for k in range(5,9):
        m=source_missing(k);assert len(m)==2*k
        assert all(m.intersection(lift(p,t,2*k+1)) for p in dyck_pairs(k) for t in range(1,2*k+2))
    print('A102 independent FIFO-Dyck checks: k=5..8 PASS; exact two witness histograms PASS')

def check_new():
    count=0
    for k in range(2,201):
        n=2*k+1;m=strong_missing(k)
        assert len(m)==3*(k//2)+2+2*(k%2)
        assert n*(n-1)//2-len(m)==(k-1)*n+k//2-1
        for a in range(1,k+1):
            # for t>2a, first-block edges are identical, so just one representative
            for t in range(1,2*a+2):
                def u(i):return i+(i>=t)
                assert any((u(i),u(a+i)) in m for i in range(1,a+1)),(k,a,t)
                count+=1
    print('A66 first-block all omitted positions through k=200:',count,'PASS')
    for k in range(2,13):
        m=strong_missing(k);n=2*k+1
        assert all(m.intersection(lift(p,t,n)) for p in strong_pairs(k) for t in range(1,n+1))
    print('A66 full composition enumeration k=2..12 PASS')
if __name__=='__main__':
    check_source();check_new()
