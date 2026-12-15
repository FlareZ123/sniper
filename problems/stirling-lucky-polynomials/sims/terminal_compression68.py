#!/usr/bin/env python3
"""Exact finite regression for terminal color compression and reset factors."""
from functools import lru_cache
from collections import Counter, defaultdict
import argparse

@lru_cache(None)
def B(h, a=0):
    if not h:
        return (1,)
    n, M = len(h), h[-1]
    out = list(B(h[:-1], a)) + [0]
    for v, c in Counter(h).items():
        if c < 2:
            continue
        k = list(h)
        k.remove(v)
        k.remove(v)
        if not admissible(k, a):
            continue
        for u in range(M, n+a):
            for i, x in enumerate(B(tuple(k)+(u,), a)):
                out[i+1] += (c-1)*x
    return tuple(out)

def admissible(h, a):
    return all(1 <= x <= i+a for i, x in enumerate(h, 1))

def states(n, a=0, p=()):
    if len(p) == n:
        yield p
        return
    for x in range(p[-1] if p else 1, len(p)+2+a):
        yield from states(n, a, p+(x,))

def mul(p, q):
    out = [0]*(len(p)+len(q)-1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return tuple(out)

def pad(p, n):
    return tuple(p)+(0,)*(n-len(p))

def le(p, q):
    n = max(len(p), len(q))
    return all(x <= y for x, y in zip(pad(p,n),pad(q,n)))

def eq(p,q):
    return le(p,q) and le(q,p)

def block_data(h, a):
    cuts = [0] + [j for j in range(1,len(h))
                  if h[j] > h[j-1] and j+1+a-h[j] <= 1] + [len(h)]
    return [(cuts[i+1]-j, j+1+a-h[j]) for i,j in enumerate(cuts[:-1])]

def literal(limit):
    cur = {"": (1,)}
    for n in range(1,limit+1):
        nxt = defaultdict(lambda: [0]*(n+1))
        for w,p in cur.items():
            first = w.find("1")
            if first < 0:
                first = len(w)
            for i in range(len(w)+1):
                child = w[:i]+"11"+w[i:]
                j = child.index("1")
                child = child[:j]+"0"+child[j+1:]
                defect = int(i > first)
                for k,x in enumerate(p):
                    nxt[child][k+defect] += x
        cur = {w:tuple(p) for w,p in nxt.items()}
        for w,p in cur.items():
            zeros=0
            colors=[]
            for x in w:
                if x=="0":
                    zeros+=1
                else:
                    colors.append(n+1-zeros)
            h=tuple(sorted(colors))
            assert eq(p,B(h)), ("literal",n,w,h,p,B(h))
        print("literal",n,len(cur),flush=True)

def scan(a, limit, full_average):
    c=Counter()
    for n in range(1,limit+1):
        for h in states(n,a):
            f=B(h,a)
            M=h[-1]
            r=n+a-M
            c["states"]+=1
            if a<=1 and n>=2:
                assert (n-2)*f[1]**2>=2*(n-1)*f[2], (a,h,f)
                if n>=3 and f[1]:
                    assert (n-2)*f[1]**2>2*(n-1)*f[2], (a,h,f)
                c["top"]+=1
                blocks=block_data(h,a)
                N=n-len(blocks)
                if N:
                    slack=(N-1)*f[1]**2-2*N*f[2]
                    expected=(all(l<=2 for l,s in blocks) and
                              len({s for l,s in blocks if l==2})<=1)
                    assert slack>=0 and (slack==0)==expected, (a,h,blocks,f)
                    c["reset_top"]+=1
                else:
                    assert eq(f,(1,))
            for v,multiplicity in Counter(h).items():
                g=list(h)
                g.remove(v)
                g=tuple(g)
                if admissible(g,a):
                    assert le(B(g,a),f), ("insert",a,h,v)
                    c["insert"]+=1
                if multiplicity>=2:
                    k=list(g)
                    k.remove(v)
                    k=tuple(k)
                    if admissible(k,a):
                        lower=tuple(x+r*y for x,y in zip(
                            pad(B(g,a),n+1),pad((0,)+B(k,a),n+1)))
                        assert le(lower,f), ("duplicate",a,h,v)
                        c["duplicate"]+=1
                        if full_average or r<=3 or v==M:
                            P=[0]*n
                            for u in range(M,n+a):
                                for i,x in enumerate(B(k+(u,),a)):
                                    P[i]+=x
                            ok=le(P,[r*x for x in B(h[:-1],a)])
                            if r<=3 or v==M:
                                assert ok, ("proved-average",a,h,v,P)
                                c["proved_avg"]+=1
                            else:
                                c["exploratory_avg"]+=1
                                if not ok:
                                    c["exploratory_fail"]+=1
                                    if c["exploratory_fail"]==1:
                                        print("unrestricted-average counterexample",a,h,v,P,flush=True)
                for w in range(1,v):
                    g=tuple(w if x==v else x for x in h)
                    if g!=tuple(sorted(g)):
                        continue
                    assert le(f,B(g,a)), ("coalesce",a,h,v,w)
                    c["coalesce"]+=1
            mountain=B((1,)*n,a)
            assert le(f,mountain)
            if h!=(1,)*n:
                assert all(f[j]<mountain[j] for j in range(1,n)), ("strict-mountain",a,h)
                c["strict_mountain"]+=1
            for j in range(1,n):
                s=j+1+a-h[j]
                if h[j]>h[j-1] and s<=1:
                    shift=j+a-s
                    S=tuple(x-shift for x in h[j:])
                    assert eq(f,mul(B(h[:j],a),B(S,s))), ("factor",a,h,j,s)
                    c["factor"]+=1
            if max(i+a-x for i,x in enumerate(h,1))<=3:
                prod=(1,)
                for j in range(1,n+1):
                    D=B(h[:j],a)[1] if j>=1 else 0
                    if j>1:
                        D-=B(h[:j-1],a)[1]
                    prod=mul(prod,(1,D))
                assert le(f,prod), ("majorant",a,h,f,prod)
                c["majorant"]+=1
        print("offset",a,"order",n,dict(c),flush=True)
    return c

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-order",type=int,default=9)
    p.add_argument("--literal",type=int,default=8)
    p.add_argument("--explore",action="store_true")
    args=p.parse_args()
    literal(args.literal)
    for a in range(3):
        scan(a,max(1,args.max_order-(2 if a==2 else 0)),args.explore)
    print("ALL PROVED ASSERTIONS PASS",flush=True)
