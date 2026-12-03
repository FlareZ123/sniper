from collections import Counter
from math import comb, factorial, prod


def parity(x): return x.bit_count() & 1


def subspaces(k):
    seen={frozenset({0})}
    frontier=list(seen)
    while frontier:
        u=frontier.pop()
        for a in range(1,1<<k):
            if a in u: continue
            w=u|frozenset(a^v for v in u)
            if w not in seen:
                seen.add(w);frontier.append(w)
    return seen


def multiplicities(k, flip):
    s=[1<<i for i in range(k)]+[(1<<k)-1]
    scale=2 if k<=3 else 1
    offset=1 if k==2 else 0
    return [scale*(offset+sum(not (parity(p&a)^(flip and i==k)) for i,a in enumerate(s))) for p in range(1<<k)]


def diagnostic(k):
    M=k+1; v=range(1<<k); s=[1<<i for i in range(k)]+[(1<<k)-1]
    m0,m1=[multiplicities(k,flip) for flip in (0,1)]
    assert sum(m0)==sum(m1)
    for ms in (m0,m1):
        weights=[sum(ms[p] for p in v if parity(a&p)^b) for a in v for b in (0,1)]
        assert weights.count(0)==1 and all(w%4==0 for w in weights)
        assert min(w for w in weights if w)>max(4,M)
        assert sum(ms)%4==0
    assert Counter(m0)!=Counter(m1)
    checks=0
    for u in subspaces(k):
        if len(u)==1<<k:continue
        # All linear forms in U, in sorted order, are redundant but give exact quotient keys.
        keys=sorted(u)
        shift=next(t for t in v if all(parity(t&a)==int(a==s[-1]) for a in s if a in u))
        h0=Counter(); h1=Counter()
        for p in v:
            h0[tuple(parity(a&p) for a in keys)]+=m0[p]
            h1[tuple(parity(a&(p^shift)) for a in keys)]+=m1[p]
        assert h0==h1
        checks+=1
    def root_tuple_count(ms):
        out=0
        for m in ms:
            r=2*m
            if not r:continue
            out+=2*r*(1<<k)*prod(r-1-i for i in range(k))
            if k==3:out+=48*comb(r,3)
        return out
    delta=abs(root_tuple_count(m0)-root_tuple_count(m1))
    scale=2 if k<=3 else 1
    assert delta==factorial(M)*(4*scale)**M
    print(f'g={k-1} rank={2*sum(m0)} proper_subspaces={checks} first_separation_delta={delta} multiplicities={dict(sorted(Counter(m0).items()))} / {dict(sorted(Counter(m1).items()))}')


if __name__=='__main__':
    for k in range(2,7):diagnostic(k)
