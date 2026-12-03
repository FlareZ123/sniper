#!/usr/bin/env python3
"""Exact threshold distance-inertia profile, by dominant-prefix continuants.

No numerical eigenvalues. Polynomials are in ascending powers of epsilon.
Optional independent certificate verification constructs the maximal complement
without using the author's Fraction pivot oracle or negative-box pruning.
"""
from itertools import combinations
import json


def sign(p):
    return next((1 if x > 0 else -1 for x in p if x), 0)


def advance(p, q, d):
    """det(S_new-eps I)=(d-eps)*p-2*q, q=0 for empty prefix."""
    r = [0] * (len(p) + 1)
    for i, x in enumerate(p):
        r[i] += d * x
        r[i + 1] -= x
    for i, x in enumerate(q):
        r[i] -= 2 * x
    return tuple(r)


def cross_sign(a, b, c, d):
    """Sign of a*b-c*d as epsilon -> 0+, without full products."""
    for k in range(max(len(a) + len(b), len(c) + len(d)) - 1):
        x = sum(a[i] * b[k-i] for i in range(max(0,k+1-len(b)), min(k+1,len(a))))
        y = sum(c[i] * d[k-i] for i in range(max(0,k+1-len(d)), min(k+1,len(c))))
        if x != y:
            return 1 if x > y else -1
    return 0


def better(v, w):
    """v, w = (positive count, last determinant, previous det, word)."""
    if w is None or v[0] != w[0]:
        return w is None or v[0] > w[0]
    _, p, q, _ = v
    _, r, s, _ = w
    # c(v)-c(w) = 2*(s*p-q*r)/(p*r).
    return cross_sign(s,p,q,r) * sign(p) * sign(r) > 0


def extend(v, m, shift):
    k, p, q, word = v
    r = advance(p,q,m-shift)
    return (k + (sign(r) == sign(p)), r, p, word + (m,))


def profile(max_h, N):
    """Return {(h,n):(maximum positive distance index, witness)} for n>=2h."""
    states = {0: (0,(1,),(),())}
    out = {}
    for j in range(1, min(2*max_h,N)+1):
        nxt, final = {}, {}
        for used, v in states.items():
            for m in range(1, N-used+1):
                k = used+m
                if j % 2 == 0:
                    w = extend(v,m,2)
                    if better(w,final.get(k)):
                        final[k] = w
                if j < 2*max_h and k < N:
                    w = extend(v,m,2 if j == 1 else 0)
                    if better(w,nxt.get(k)):
                        nxt[k] = w
        if j % 2 == 0:
            h = j//2
            for n,v in final.items():
                out[h,n] = (v[0]-h+1,v[3])
        states = nxt
    return out


def positive_segment(d):
    p,q = (1,),()
    k = 0
    for a in d:
        r = advance(p,q,a)
        k += sign(r) == sign(p)
        p,q = r,p
    return k


def box_index(u):
    p,d = 0,[]
    for i,x in enumerate(u):
        if x is None:
            p += 1 + positive_segment(d)
            d = []
        else:
            d.append(x - (2 if i in (0,len(u)-1) else 0))
    return p + positive_segment(d)


def positive_index(m):
    return box_index(m) - len(m)//2 + 1


def dominates(u,v):
    return all(a is None or (b is not None and a>=b) for a,b in zip(u,v))


def maximal(xs):
    unique = set(xs)
    return {x for x in unique if not any(y!=x and dominates(y,x) for y in unique)}


def verify_certificate(path):
    with open(path) as f:
        cert = json.load(f)
    assert set(cert) == {'2','3','4'}
    for key, entry in sorted(cert.items()):
        h = int(key)
        mins = [tuple(x) for x in entry['minimal']]
        negs = [tuple(x) for x in entry['negative_boxes']]
        assert len(set(mins))==len(mins)
        assert len(set(negs))==len(negs)
        for m in mins:
            assert len(m)==2*h and all(type(x) is int and x>=1 for x in m)
            assert box_index(m)>=h+1
            for i,x in enumerate(m):
                if x>1:
                    v=m[:i]+(x-1,)+m[i+1:]
                    assert box_index(v)<h+1,(h,m,v)
        for u in negs:
            assert len(u)==2*h and all(x is None or type(x) is int and x>=1 for x in u)
            assert box_index(u)<h+1,(h,u)
        # Construct complete maximal complement with no reference to negs.
        boxes={(None,)*(2*h)}
        for m in mins:
            nxt=set()
            for u in boxes:
                if not dominates(u,m):
                    nxt.add(u)
                else:
                    for i,x in enumerate(m):
                        if x>1:
                            nxt.add(u[:i]+(x-1,)+u[i+1:])
            boxes=maximal(nxt)
        assert boxes==set(negs),(h,boxes-set(negs),set(negs)-boxes)
        print(h,len(mins),len(boxes),max(max(m) for m in mins),
              min(sum(m) for m in mins),'verified')


def check_small(N=14):
    out = profile(N//2,N)
    for n in range(2,N+1):
        for h in range(1,n//2+1):
            best=0
            for cuts in combinations(range(1,n),2*h-1):
                m=tuple(b-a for a,b in zip((0,)+cuts,cuts+(n,)))
                best=max(best,positive_index(m))
            assert out[h,n][0]==best,(h,n,out[h,n],best)
            k,w=out[h,n]
            assert len(w)==2*h and sum(w)==n and positive_index(w)==k
    print('exhaustive comparison through n =',N,'passed')


if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('--n',type=int,default=0)
    ap.add_argument('--check',type=int,default=0)
    ap.add_argument('--certificate')
    args=ap.parse_args()
    if args.certificate:
        verify_certificate(args.certificate)
    if args.check:
        check_small(args.check)
    if args.n:
        out=profile(args.n//2,args.n)
        for h in range(1,args.n//2+1):
            row=[]
            for k in range(1,h+2):
                z=next((n for n in range(2*h,args.n+1) if out[h,n][0]>=k),None)
                if z is not None:
                    row.append((k,z))
            print(h,row)
