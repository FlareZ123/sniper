"""Exact independent all-leftward repair transitions and padded costs."""
from functools import lru_cache

P = [2,2,2,3]
C = [2,1,1,3,2,2,4]
D = [2,2,4,2,2,1,1,3,2,2,4]

@lru_cache(None)
def insert(n,t,q,p):
    free = sorted(set(range(1,n+1)) - {x for a,x in q})
    avail = [x for x in free if x>=p]
    if avail:
        return frozenset({((((p,avail[0]),)+q)[:t],0)})
    out = set()
    for f in free:
        for j,(a,g) in enumerate(q):
            if a<=f<g:
                moved=q[:j]+((a,f),)+q[j+1:]
                for v,c in insert(n,t,moved,p):
                    out.add((v,c+1))
    return frozenset(out)

def pad(n,t,w):
    d=n-t-2
    return [x for i,a in enumerate(w)
            for x in ([d+1]*(t-2) if i%3==0 else [])+[n-4+a]]

def costs(n,t,w):
    states={((),0)}
    for p in w:
        states={(v,c+d) for q,c in states for v,d in insert(n,t,q,p)}
    return {c for q,c in states}

def main():
    count=0
    for n in range(4,17):
        for t in range(2,n-1):
            for k in range(7):
                wa=P+C+C*k+[1]*4
                wb=P+D+C*k
                assert len(wa)==len(wb)
                assert costs(n,t,pad(n,t,wa))=={1,k+2},(n,t,k,'A')
                assert costs(n,t,pad(n,t,wb))=={1,k+3},(n,t,k,'B')
                count+=2
    assert count==1274
    print('PASS',count,'paired-word padded cases')

if __name__=='__main__':
    main()
