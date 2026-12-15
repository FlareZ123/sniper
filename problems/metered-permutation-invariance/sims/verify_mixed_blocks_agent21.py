#!/usr/bin/env python3
"""Exact union of stride-one and stride-two signed parking certificates.

This is a scalar gate, not a native row oracle. Every trace must come from
its corresponding proved exact common-completion operator. A missing or
unseparated length is not a counterexample. No floating-point decision.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from pathlib import Path
import argparse
from verify_two_step_dense_agent21 import read as read2

Q = 13107

@dataclass(frozen=True)
class Anchor:
    m: int
    value: F
    rate: F | None   # squared growth rate; None means one finite length only
    source: str
    seeds: tuple

    def at(self, m):
        if m < self.m or (m-self.m) % 2:
            return None
        if self.rate is None:
            return self.value if m == self.m else None
        return self.value * self.rate**((m-self.m)//2)


def transport2(p, rows, anchors, source):
    """For both prefix functionals, carry signed magnitude through later
    rounded M2 iterates, using A124's uniform grid distortion bound once
    per TWO-arrival block. The latest raw rate then extends without loss.
    """
    sign, t = p['sign'], p['t']
    c = F(Q,Q+1) if sign == 1 else F(Q+1,Q)
    rates = dict(rows)
    out = []
    for prefix in (t,t+1):
        direct = {h:value for m,value,r,h in anchors if m == prefix+2*h}
        known = {}
        for h,r in sorted(rates.items()):
            choices = [(v*(c*rates[a])**(h-a),chain+(h,))
                       for a,(v,chain) in known.items()]
            if h in direct:
                choices.append((direct[h],(h,)))
            if choices:
                best = (max if sign == 1 else min)(choices,key=lambda a:a[0])
                known[h] = best
                out.append(Anchor(prefix+2*h,best[0],r,source,best[1]))
    return out


def one_as_two(finite, anchors, source):
    out = [Anchor(m,v,None,source,()) for m,v in enumerate(finite)]
    for m,v,r,h,chain in anchors:
        out.extend((Anchor(m,v,r*r,source,tuple(chain)),
                    Anchor(m+1,v*r,r*r,source,tuple(chain))))
    return out


def load(paths1, paths2, n, t, sign):
    out = []
    for path in paths2:
        p,rows,direct = read2(path)
        assert (p['n'],p['t'],p['sign']) == (n,t,sign),p
        out.extend(transport2(p,rows,direct,str(path)))
    if paths1:
        from verify_shifted_transport124 import read,transported
        for path in paths1:
            p,finite,rates = read(path)
            assert (p['n'],p['t'],p['sign']) == (n,t,sign),p
            out.extend(one_as_two(finite,transported(p,finite,rates),str(path)))
    assert out and all(a.value > 0 and (a.rate is None or a.rate > 0) for a in out)
    return out


def values(anchors, m):
    return [(v,a) for a in anchors if (v := a.at(m)) is not None]


def evaluate(L,U,start,through):
    """Return finite strict prefix and permanent separated parity pairs."""
    tails = {}
    gap = None
    minimum = None
    for m in range(start,through+1):
        if m%2 in tails:
            continue
        l,u = values(L,m),values(U,m)
        lo = max((v for v,a in l),default=F(0))
        hi = min((v for v,a in u),default=None)
        ratio = lo/hi if hi is not None else F(0)
        if minimum is None or ratio < minimum[0]:
            minimum = ratio,m
        if ratio <= 1:
            if gap is None:
                gap = m,ratio
            continue
        # All comparisons are of exact positive rational values.
        for lv,a in l:
            if a.rate is None:
                continue
            for uv,b in u:
                if b.rate is not None and a.rate >= b.rate and lv > uv:
                    witness = lv/uv,a,b
                    if m%2 not in tails or witness[0] > tails[m%2][1]:
                        tails[m%2] = m,*witness
        if len(tails) == 2:
            break
    return (gap[0]-1 if gap is not None else m),gap,tails,minimum


def selftest():
    # The conversion preserves all lengths and changes the stride rate only.
    a = one_as_two([F(1),F(2)],[(3,F(7),F(3,2),1,(1,))],'test')
    assert [a[2].at(m) for m in (3,4,5,7)] == [F(7),None,F(63,4),F(567,16)]
    assert a[3].at(4) == F(21,2) and a[3].at(6) == F(189,8)
    for sign in (-1,1):
        p = dict(sign=sign,t=2)
        a = transport2(p,[(0,F(2)),(3,F(3))],[(2,F(5),F(2),0),(3,F(7),F(2),0)],'test')
        c=F(Q,Q+1) if sign==1 else F(Q+1,Q)
        assert [(x.m,x.value,x.rate,x.seeds) for x in a if x.seeds==(0,3)] == [(8,F(5)*(2*c)**3,F(3),(0,3)),(9,F(7)*(2*c)**3,F(3),(0,3))]
    L=[Anchor(4,F(10),F(4),'L',()),Anchor(5,F(12),F(4),'L',())]
    U=[Anchor(4,F(9),F(3),'U',()),Anchor(5,F(11),F(4),'U',())]
    prefix,gap,tails,_=evaluate(L,U,4,100)
    assert gap is None and set(tails)=={0,1} and prefix==5
    prefix,gap,tails,_=evaluate(L[:1],U,4,12)
    assert prefix==4 and gap[0]==5 and set(tails)=={0}
    print('MIXED STRIDE/TRANSPORT/PARITY SELFTEST PASS')


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--n',type=int,default=23);ap.add_argument('--t',type=int,default=10)
    ap.add_argument('--one-lower',action='append',default=[]);ap.add_argument('--one-upper',action='append',default=[])
    ap.add_argument('--two-lower',action='append',default=[]);ap.add_argument('--two-upper',action='append',default=[])
    ap.add_argument('--through',type=int,default=300);ap.add_argument('--expect-prefix',type=int)
    ap.add_argument('--selftest',action='store_true');a=ap.parse_args()
    if a.selftest:selftest()
    if not (a.one_lower or a.two_lower or a.one_upper or a.two_upper):return 0
    L=load(a.one_lower,a.two_lower,a.n,a.t,1);U=load(a.one_upper,a.two_upper,a.n,a.t+1,-1)
    lr=max(x.rate for x in L if x.rate is not None);ur=min(x.rate for x in U if x.rate is not None)
    print('BEST squared rates',lr,ur,'ordered',lr>=ur)
    start=2*a.t+4
    assert a.through>=start
    prefix,gap,tails,minimum=evaluate(L,U,start,a.through)
    for p,(m,r,x,y) in sorted(tails.items()):
        print('PERMANENT parity',p,'from',m,'ratio',r,'rates',x.rate,y.rate,'lower',x.source,x.seeds,'upper',y.source,y.seeds)
    print('STRICT finite prefix through',prefix,'(earlier lengths by A34)')
    if gap:print('FIRST UNSEPARATED',gap[0], 'ratio',gap[1], 'approx',float(gap[1]))
    all_lengths=gap is None and len(tails)==2
    if all_lengths:print('ALL-LENGTH MIXED PARITY PASS')
    if a.expect_prefix is not None:
        assert prefix>=a.expect_prefix or all_lengths
        return 0
    return 0 if all_lengths else 2

if __name__=='__main__':raise SystemExit(main())
