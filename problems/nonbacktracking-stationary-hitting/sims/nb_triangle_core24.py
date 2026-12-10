"""Exact scalar/core certificate for the triangle-capped-tree constant term.
Python 3, stdlib only. Run without arguments. See triangle-tree-constant-agent24.md.
"""
from fractions import Fraction as Q
from heapq import heapify, heappop, heappush


def parts(s, low=2):
    if s == 0:
        yield ()
    for a in range(low, s+1):
        for p in parts(s-a, a):
            yield (a,)+p


def patterns():
    yield ()
    for s in range(2, 44):
        for p in parts(s):
            yield tuple(a+2 for a in p)


def pen(d):
    return Q((d-2)*(d-3), 6*d)


def rawf(x,k):
    return 2*x*(k-x)


def split(x):
    p=1 << (x.bit_length()-1)
    if 2*x <= 3*p:
        return p//2, x-p//2
    return x-p, p


def forward(k):
    h=[1]*k
    records={}
    merged=[]
    while len(h)>1:
        if len(h)<=45:
            records[len(h)]=(tuple(sorted(h)),len(merged))
        x=heappop(h)+heappop(h)
        merged.append(x)
        heappush(h,x)
    return records,merged


def reverse(k,gmax=45):
    h=[-k]; removed=[]
    out={1:(tuple([-x for x in h]),())}
    for g in range(2,gmax+1):
        x=-heappop(h)
        a,b=split(x)
        assert min(a,b)>=1
        heappush(h,-a); heappush(h,-b)
        removed.append(x)
        out[g]=(tuple(sorted(-z for z in h)),tuple(removed))
    return out


def square_formula(k):
    p=1 << (k.bit_length()-1)
    ell=p.bit_length()-1; r=k-p
    sq=4*r
    for j in range(ell):
        b=p>>j; a,u=divmod(r,b)
        sq+=(1<<j)*b*b+3*a*b*b+2*b*u+u*u
    return sq


def solve(k):
    records, merges = forward(k)
    rev=reverse(k)
    for g,(q,idx) in records.items():
        q2,rm=rev[g]
        assert q==q2 and sorted(rm)==sorted(merges[idx:])
    best=None; best_patterns=[]; count=0
    for ds in patterns():
        g=2+sum(d-2 for d in ds) if ds else 3
        q,idx=records[g]
        h=list(q);heapify(h)
        z=-sum(rawf(x,k) for x in merges[idx:])
        for d in ds[:-1]:
            a=sum(heappop(h) for _ in range(d-1))
            z+=rawf(a,k);heappush(h,a)
        assert len(h)==(ds[-1] if ds else 3)
        c=Q(z,k*k)+sum(map(pen,ds))
        count+=1
        if best is None or c<best:
            best=c;best_patterns=[ds]
        elif c==best:
            best_patterns.append(ds)
    assert count==63261
    return best,best_patterns,count


def g(t,m):
    return Q((2*t+1)*m-(2*t*t+2*t+1),m*m)


def T(w,m):
    return Q(w*w-9,m)-Q(2*w**3+w-57,3*m*m)


if __name__=='__main__':
    check=0
    for m in range(5,101):
        for w in range(4,m+1):
            assert T(w,m)==sum((g(t,m) for t in range(3,w)),Q(0))
            check+=1
        for a in range(m-1):
            assert g(a,m)==2*Q(2*a+1,2*m)*(1-Q(2*a+1,2*m))-Q(1,2*m*m)
            check+=1
    for k in range(46,513):
        q,ms=forward(k); rev=reverse(k)
        p=1<<(k.bit_length()-1); ell=p.bit_length()-1
        assert sum(ms)==k*ell+2*(k-p)
        assert sum(x*x for x in ms)==square_formula(k)
        for i,(v,j) in q.items():
            vv,rr=rev[i]
            assert v==vv and sorted(rr)==sorted(ms[j:])
            check+=1
    print('scalar and binary-tail identities:',check)
    assert Q(44,529)<Q(1,12)
    for k,expected in [(4096,Q(-20143,8448)),(6144,Q(-161,72))]:
        x,ps,count=solve(k)
        assert x==expected
        print('k=',k,'patterns=',count,'minimum=',x,'minimizers=',ps,flush=True)
    # C(3/2)-C(1) = rational - 2 log_2(3/2).
    R=Q(10,9)+Q(20143,8448)-Q(161,72)
    assert R>Q(6,5) and 3**5 < 2**8
    print('strict phase separation lower bound:',R-Q(6,5))
