#!/usr/bin/env python3
"""Exact replay and optional constructor for Agent73's comparable-ribbon theorem.

No LP dependency. Certificate discovery is logically separate from this replay.
Run with no arguments to replay the finite rational inequalities. Use --construct
to exercise the full integer word certificate on selected diagnostic lengths.
"""
from fractions import Fraction as F
from itertools import accumulate
from pathlib import Path
import argparse
import base64
import hashlib
import json
import lzma
import math

ROOT = Path(__file__).resolve().parent / "comparable-ribbon73"
PARAM = {
    6: (1000, "b614b6c37de242ba08ae8da7a281cdda70a4640d40df4023b1cfd6db390b52f2"),
    7: (2000, "8c51bd4cc36676977695401c38ae44b7ae589380f817d0d82f528a234841cd97"),
    8: (5000, "cf3292923b99d1c3003dc659bf3f44d6145c3145223a0472ffb7ccb1cab966e7"),
}


def intervals(C, m):
    inds = [0] + [j+1 for j in range(m-1) if C >> j & 1] + [m]
    return list(zip(inds, inds[1:]))


def weight(C, m):
    return F(1, math.prod((b-a)**(b-a) for a,b in intervals(C,m)))


def mult(A,B):
    R = [F(0)]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):
            R[i+j] += a*b
    return R


def endpoints(C,m,B):
    """Scaled endpoint coordinates of P_C and exceptional debt D_C."""
    k=C.bit_count()
    out=[F(1)]
    for a,b in intervals(C,m):
        for j in range(1,b-a):
            out=mult(out,[F(j),-F(j+B,B)])
    p=[F(0)]*k+out
    d=[F(0)]*m
    if k%2:
        rem=[F(1)]
        for j in range(1,m):
            if not C>>(j-1)&1:
                rem=mult(rem,[F(j),F(B-j,B)])
        d=[F(0)]*k+[2**k*i for i in rem]
    return p,d


def cube_masks(C,sel):
    s=len(sel)
    for k in range(1<<s):
        yield C|sum(z for i,z in enumerate(sel) if k>>i&1),(-1)**(s-k.bit_count())


def load(m):
    raw=lzma.decompress(base64.b64decode((ROOT/f"cert{m}.b64").read_text()))
    assert hashlib.sha256(raw).hexdigest()==PARAM[m][1]
    info=json.loads(raw)
    assert info["m"]==m
    return info


def check(info,Q,L0=1000):
    m=info["m"]; B=info["B"]; den=info["den"]; q=m-1
    assert m>=2 and B==m*m and B>=q and den>0 and len(info["layers"])==q
    allmask=(1<<q)-1
    weights={C:weight(C,m) for C in range(1<<q)}
    coeffs={C:endpoints(C,m,B) for C in weights if C}
    tau=None; delta=None; K=0; nchecks=0
    for r,layer in enumerate(info["layers"],1):
        masks=[C for C in weights if C and C.bit_count()<=r]
        v={C:weights[C]*coeffs[C][0][r]-weights[0]*coeffs[C][1][r] for C in masks}
        err={C:abs(weights[C]*coeffs[C][0][r])+abs(weights[0]*coeffs[C][1][r]) for C in masks}
        for C,sel,h in layer:
            assert C in v and isinstance(h,int) and h>=0 and sel
            blocks=[((1<<(b-a-1))-1)<<a for a,b in intervals(C,m)]
            assert all(d>0 and not d&C and d&~allmask==0 for d in sel)
            ids=[]
            for d in sel:
                js=[i for i,b in enumerate(blocks) if d&~b==0]
                assert len(js)==1
                ids+=js
            assert len(ids)==len(set(ids)) and (C|sum(sel)).bit_count()<=r
            for d,s in cube_masks(C,sel):
                v[d]-=F(h,den)*weights[C]*s
        K+=len(layer)+len(masks)
        nchecks+=len(masks)
        for C,z in v.items():
            assert z>0 and err[C]>0
            a=z/(2*err[C]); b=z/weights[C]
            tau=a if tau is None else min(tau,a)
            delta=b if delta is None else min(delta,b)
    gamma=delta/F(2**(q+2))
    assert delta==F(*info["margin"])
    assert F(2*m,Q)<=tau
    assert L0>=2*m and Q>=L0 and m*Q>=B
    assert K*(2*B)**q*L0**m*m**m < gamma*2**L0
    print(f"PASS m={m}, B={B}, Q={Q}, pairs={nchecks}, K={K}, "
          f"delta={float(delta):.10g}, tau={float(tau):.10g}")
    return tau,delta,gamma,K


def data(a):
    m=len(a); q=m-1; A=sum(a); N=A+m; L=min(a)
    NF=math.factorial(N); T=F(NF,L**m)
    facts={}
    def fact(n):
        if n not in facts:
            facts[n]=math.factorial(n)
        return facts[n]
    mu={}; M={}; w={}; us={}
    for C in range(1<<q):
        ints=intervals(C,m)
        uu=[sum(a[i:j]) for i,j in ints]
        us[C]=uu
        mu[C]=math.prod(fact(u) for u in uu)
        M[C]=NF//math.prod(fact(u+j-i) for u,(i,j) in zip(uu,ints))
        w[C]=M[C]*mu[C]/T
    return T,mu,M,w,us


def hcap1(r,q,B):
    return [0]*r+[math.comb(q-r,s-r)*B**(q-s)*(-(B-1))**(s-r)
                   for s in range(r,q+1)]


def construct(info,a):
    """Return compressed positive integer cube, endpoint and cap-one records.

    This implements the proof for its full stated region. Outside that region it
    is only a sufficient diagnostic test; a failed assertion is not a disproof.
    The full-empty-block contributions are implicit in the returned record.
    """
    m=info["m"]; B=info["B"]; q=m-1; den=info["den"]
    assert len(a)==m and min(a)>0 and sum(a)>=B
    T,mu,M,w,us=data(a)
    gamma=F(*info["margin"])/2**(q+2)
    wstar={C:weight(C,m) for C in w}
    resid={}
    end={C:endpoints(C,m,B) for C in w if C}
    for C in end:
        p,d=endpoints(C,m,1)
        rr=[M[C]*x-(mu[0]//mu[C])*y for x,y in zip(p,d)]
        assert all(z.denominator==1 for z in rr)
        resid[C]=[int(z) for z in rr]
    cubes=[]; singles=[]
    for r,layer in enumerate(info["layers"],1):
        v={C:w[C]*p[r]-w[0]*d[r] for C,(p,d) in end.items() if C.bit_count()<=r}
        h=hcap1(r,q,B)
        for C,sel,n in layer:
            z=F(n,den)*wstar[C]
            lam=(T*z/(B**(q-r)*mu[C]))//1
            if lam:
                cubes.append((C,tuple(sel),r,lam))
            for D,s in cube_masks(C,sel):
                v[D]-=s*z
                assert mu[C]%mu[D]==0
                b=s*lam*(mu[C]//mu[D])
                resid[D]=[a-b*y for a,y in zip(resid[D],h)]
        for C,z in v.items():
            reserve=gamma*wstar[C]*sum(
                F(math.comb(q-s,r-s))*(1-F(1,B))**(r-s)
                for s in range(C.bit_count(),r+1))
            assert z>=reserve,(m,a,r,C,"actual reserve")
            lam=(T*(z-reserve)/(B**(q-r)*mu[C]))//1
            if lam:
                singles.append((C,r,lam))
            resid[C]=[a-lam*y for a,y in zip(resid[C],h)]
    assert all(v>=0 for rr in resid.values() for v in rr),(m,a,"integer rounding")
    assert all(v==0 for C,rr in resid.items() for v in rr[:C.bit_count()])
    return cubes,singles,resid,mu,us


def weak_count(a,t):
    """Independent literal DP along the fence, no cut-lattice expression."""
    g=[1]*t
    for i,L in enumerate(a):
        for _ in range(L):
            g=list(accumulate(g))
        if i+1<len(a):
            g=list(reversed(list(accumulate(reversed(g)))))
    return sum(g)


def evaluate(info,a,record,t):
    cubes,singles,resid,mu,us=record
    m=len(a); q=m-1; B=info["B"]
    R={u:math.factorial(t+u)//math.factorial(t)
       for u in {u for uu in us.values() for u in uu}}
    U={C:math.prod(R[u] for u in uu) for C,uu in us.items()}
    total=0
    for C in U:
        s=C.bit_count()
        y=2**s*t**s*math.prod(t+j for j in range(1,m) if not C>>(j-1)&1)
        if s%2:
            total+=y*((mu[0]//mu[C])*U[C]-U[0])
        else:
            total+=y*U[0]
    for C,sel,r,lam in cubes:
        g=sum(s*(mu[C]//mu[D])*U[D] for D,s in cube_masks(C,sel))
        assert g>=0
        total+=lam*g*t**r*(t+B)**(q-r)
    for C,r,lam in singles:
        total+=lam*U[C]*t**r*(t+B)**(q-r)
    for C,rr in resid.items():
        total+=U[C]*sum(v*t**s*(t+1)**(q-s) for s,v in enumerate(rr))
    assert t*total==math.factorial(sum(a)+m)*weak_count(a,t)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--construct",action="store_true")
    args=parser.parse_args()
    for m,(Q,_) in PARAM.items():
        info=load(m)
        check(info,Q)
    if args.construct:
        for m,L in [(6,256),(7,512)]:
            info=load(m)
            for a in [[L]*m,[2*L+1 if i%2 else 2*L for i in range(m)]]:
                record=construct(info,a)
                for t in (1,2,3,7):
                    evaluate(info,a,record,t)
                print(f"PASS full word construction: {a}, 4 literal DP evaluations")


if __name__=="__main__":
    main()
