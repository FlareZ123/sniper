from collections import Counter, defaultdict
from fractions import Fraction

def states(m, prefix=()):
    if len(prefix)==m:
        yield prefix
    else:
        for v in range(prefix[-1] if prefix else 1,len(prefix)+2):
            yield from states(m,prefix+(v,))

def physical(h,g):
    m=len(h); p=[m+1+i-v for i,v in enumerate(reversed(h),1)]
    z=sorted([x+2*(x>g) for x in p]+[g+1,g+2])[1:]
    return tuple(reversed([m+2+i-x for i,x in enumerate(z,1)])),int(not p or g<p[0])

def mixed(h):
    m=len(h); M,N=h[-1],h[-2]; c=Counter(h); hA=m+2-M
    d={tuple(sorted(h+(M,M))):(c[M]*(c[M]+1),hA*(c[M]+1)+c[M],1)}
    for b in range(1,M):
        d[tuple(sorted(h+(b,b)))]=((2*c[M]-1)*(c[b]+1),(hA+1)*(c[b]+1),0)
    for a in range(N,M):
        for b in range(1,a+1):
            t=tuple(sorted(h[:-1]+(a,b,b)))
            assert t not in d
            if b==a: d[t]=((c[a]+1)*(c[a]+2),c[a]+1,0)
            else: d[t]=((2*c[a]+1)*(c[b]+1),c[b]+1,0)
    return d

def check(maxm=8):
    count=0; fibers=0; fair=0
    for m in range(2,maxm+1):
        for h in states(m):
            count+=1
            actual=defaultdict(lambda:[0,0,0]); q=2*m+1
            for g in range(q):
                u,l=physical(h,g)
                for j in range(q+2):
                    t,l2=physical(u,j);actual[t][l+l2]+=1
            actualmixed={t:tuple(a) for t,a in actual.items() if a[0] and (a[1] or a[2])}
            assert actualmixed==mixed(h),(h,actualmixed,mixed(h))
            fibers+=len(actualmixed)
            M,N=h[-1],h[-2]; c=Counter(h)
            fairmass=0
            for a in range(N+1,M):
                for b in range(1,a):
                    t=tuple(sorted(h[:-1]+(a,b,b)))
                    assert actual[t]==[c[b]+1,c[b]+1,0]
                    fairmass+=sum(actual[t]);fair+=1
            assert fairmass==2*sum(m+a-2 for a in range(N+1,M))
        print('order',m,'states cumulative',count,'mixed fibers',fibers,'vacant-top fair fibers',fair,flush=True)
    assert Fraction(186,4355)>Fraction(1,24)
    assert Fraction(2,3)*Fraction(3,64)*Fraction(1,24)*Fraction(1,4)==Fraction(1,3072)
    print('PASS',count,fibers,fair)

if __name__=='__main__': check()
