#!/usr/bin/env python3
"""Directed lattice-ray central-spoke compression, exact integer arithmetic."""
from math import gcd
from argparse import ArgumentParser


def compress_blocks(n):
    odd=n%2
    H=(n-1)//2 if odd else n-1
    if odd:
        P=[(x,y) for x in range(H+1) if 5*H<8*x<=7*H
           for y in range(-H,H+1) if abs(8*y)<=H and (x%2 or y%2)]
        Q=[(x,y) for y in range(H+1) if 5*H<8*y<=7*H
           for x in range(-H,H+1) if abs(8*x)<=H and (x%2 or y%2)]
        lam=1
    else:
        P=[(x,y) for x in range(1,H+1,2) if 8*H<15*x and 5*x<=4*H
           for y in range(-H,H+1,2) if abs(8*y)<=H]
        Q=[(x,y) for y in range(H+1) if H<8*y and 16*y<=7*H
           for x in range(-H,H+1) if abs(10*x)<=H and (x+y)%2]
        lam=2
    P=[p for p in P if gcd(*map(abs,p))==1]
    Q=[q for q in Q if gcd(*map(abs,q))==1]
    used_q=set();used_v=set();used_w=set();out=[]
    for p in P:
        for q in Q:
            if q in used_q:
                continue
            if odd and (p[0]%2,p[1]%2)==(q[0]%2,q[1]%2):
                continue
            v=tuple(a+lam*b for a,b in zip(p,q))
            w=tuple(a-lam*b for a,b in zip(p,q))
            if v in used_v or w in used_w:
                continue
            if gcd(*map(abs,v))!=1 or gcd(*map(abs,w))!=1:
                continue
            used_q.add(q);used_v.add(v);used_w.add(w)
            out.append((p,q,v,w))
            break
    return out


def beam_construct(n):
    odd=n%2
    H=(n-1)//2 if odd else n-1
    def rep(v):
        x,y=v
        return v if x>0 or (x==0 and y>0) else (-x,-y)
    neg=lambda v:(-v[0],-v[1])
    blocks=compress_blocks(n)
    rays={}
    seq=range(-H,H+1) if odd else range(-H,H+1,2)
    for x in seq:
        for y in seq:
            if (x==0 and y==0) or rep((x,y))!=(x,y) or gcd(abs(x),abs(y))!=1:
                continue
            k=H//max(abs(x),abs(y))
            if not odd:
                k-=1-k%2
            rays[x,y]=(k*x,k*y)
    arcs=[]
    for p,q,v,w in blocks:
        for z in ([p,q,v,w] if odd else [p,v,w]):
            assert rays.pop(rep(z))==rep(z)
        cyc=[v,w,neg(v),neg(w)]
        arcs+=list(zip(cyc,cyc[1:]+cyc[:1]))
    for v in rays.values():
        arcs.extend([(v,neg(v)),(neg(v),v)])
    def convert(v):
        return tuple(z+H if odd else (z+H)//2 for z in v)
    arcs=[(convert(v),convert(w)) for v,w in arcs]
    return arcs,len(blocks)


def check_beams(n,arcs):
    S={p for p,q in arcs}
    T={q for p,q in arcs}
    assert len(S)==len(T)==len(arcs) and S==T
    used=set()
    covered=set()
    for p,q in arcs:
        assert all(0<=z<n for z in p+q)
        dx=q[0]-p[0];dy=q[1]-p[1]
        g=gcd(abs(dx),abs(dy));assert g
        u=(dx//g,dy//g)
        assert u not in used
        used.add(u)
        for j in range(1,g+1):
            z=(p[0]+j*u[0],p[1]+j*u[1])
            assert 0<=z[0]<n and 0<=z[1]<n
            if j<g:
                assert z not in S
            covered.add(z)
    assert len(covered)==n*n


if __name__=="__main__":
    ap=ArgumentParser()
    ap.add_argument("sizes",nargs="*",type=int,
                    default=[5,6,9,10,20,21,50,51,100,101,200,201])
    args=ap.parse_args()
    expected={20:(6,320),21:(4,240),50:(34,1976),51:(24,1504),
              100:(138,7752),101:(88,5840),200:(532,31540),201:(367,22884)}
    for n in args.sizes:
        assert n>=2
        a,b=beam_construct(n)
        check_beams(n,a)
        if n in expected:
            assert (b,len(a))==expected[n]
        print(n,b,len(a),flush=True)
