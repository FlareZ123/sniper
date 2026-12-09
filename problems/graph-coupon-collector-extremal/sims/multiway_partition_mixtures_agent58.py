#!/usr/bin/env python3
"""Exact multiway geometric subsolution certificate (Agent58, 2026-12-05).

Uses the integer word recurrence from sorted_profile_mixtures_agent58.py.
See ../im-results/multiway-partition-mixtures-agent58.md for the covariance,
square-root variance, transportation, and infinite-horizon tail proofs.
No floats. Failure of the sufficient test is not a stochastic counterexample.
"""
import argparse
import functools
import itertools
from fractions import Fraction
from sorted_profile_mixtures_agent58 import build_profiles


def tail_cutoff(B, d):
    h = 2*B*d
    while not (256*B**5*d**4*h**(2*d-2)*(B-1)**h < B**h
               and (h+1)**(2*d-2)*(B-1) <= h**(2*d-2)*B):
        h += 1
    return h


def minimum_assignment(cost, ar, br, xs, ys):
    if all(cost[x,y]+cost[X,Y] <= cost[x,Y]+cost[X,y]
           for x,X in zip(xs,xs[1:]) for y,Y in zip(ys,ys[1:])):
        return sum(cost[x,y] for x,y in zip(ar,br)), True
    m = len(ar)

    @functools.lru_cache(None)
    def dp(counts):
        j = m-sum(counts)
        if j == m:
            return 0
        return min(cost[ar[j],y]+dp(counts[:i]+(n-1,)+counts[i+1:])
                   for i,(y,n) in enumerate(zip(ys,counts)) if n)

    return dp(tuple(br.count(y) for y in ys)), False


def check(B, d, enhanced=False, progress=False, mrange=None):
    if B < 3 or d < 2:
        raise ValueError("use B>=3,d>=2")
    cutoff = tail_cutoff(B,d)
    P,ch,bym = build_profiles(B,d,cutoff)
    cnt = monge = fall = exactfall = 0
    for m,ks in bym.items():
        if len(ks) < 2 or (mrange and not mrange[0] <= m < mrange[1]):
            continue
        pos = {k:tuple(sorted(set(k)-{0})) for k in ks}
        arr = {k:tuple(x for x in k for _ in range(x)) for k in ks}
        zeros = {k:k.count(0) for k in ks}
        for h in range(m,cutoff):
            nums = {k:{x:P[ch[k][x]][h] if x else P[k][h] for x in set(k)|{0}}
                    for k in ks}
            dens = {k:P[k][h+1] for k in ks}
            ratios = {k:{x:Fraction(u,dens[k]) for x,u in nums[k].items()}
                      for k in ks}
            rmin = min(v[x] for v in ratios.values() for x in v if x)
            rmax = max(v[x] for v in ratios.values() for x in v if x)
            imin = min(v[0] for v in ratios.values())
            imax = max(v[0] for v in ratios.values())
            vmin = min(v[x]/x for v in ratios.values() for x in v if x) if enhanced else Fraction(0)
            ivmin = min(zeros[k]*v[0] for k,v in ratios.items()) if enhanced else Fraction(0)
            scale = 1 << (2*h+16)
            rn,rd,tn,td = rmin.numerator*scale,rmin.denominator,rmax.numerator*scale,rmax.denominator
            inn,idn,itn,itd = imin.numerator*scale,imin.denominator,imax.numerator*scale,imax.denominator
            vn,vd = vmin.numerator,vmin.denominator
            ivn,ivd = ivmin.numerator,ivmin.denominator
            for k,l in itertools.combinations(ks,2):
                U,V = nums[k],nums[l]
                R,S = dens[k],dens[l]
                D = R*S
                a,b = zeros[k],zeros[l]
                u0,v0 = U[0]*S,V[0]*R
                zz = v0-u0
                z = zz*(a*u0-b*v0)
                den = u0*v0
                if enhanced:
                    z = 2*(u0+v0)*ivd*z+ivn*D*zz*zz
                    den *= 2*(u0+v0)*ivd
                idle = z*(inn if z>=0 else itn)//(den*(idn if z>=0 else itd))
                ar,br = arr[k],arr[l]
                xs,ys = pos[k],pos[l]
                us = {x:U[x]*S for x in xs}
                vs = {y:V[y]*R for y in ys}
                costs = {}
                for x,u in us.items():
                    for y,v in vs.items():
                        zz = v-u
                        z = zz*(y*u-x*v)
                        den = x*y*u*v
                        if enhanced:
                            z = 2*(u+v)*vd*z+x*y*vn*D*zz*zz
                            den *= 2*(u+v)*vd
                        costs[x,y] = z*(rn if z>=0 else tn)//(den*(rd if z>=0 else td))
                cnt += 1
                if all(z>=0 for z in costs.values()) and idle>=0:
                    continue
                val,mon = minimum_assignment(costs,ar,br,xs,ys)
                monge += int(mon)
                fall += int(not mon)
                if val+idle < 0:
                    exactfall += 1
                    N = Fraction((v0-u0)*(a*u0-b*v0),u0*v0)+ivmin*Fraction(D*(v0-u0)**2,2*u0*v0*(u0+v0))
                    idle = N*(imin if N>=0 else imax)
                    costs = {}
                    for x,u in us.items():
                        for y,v in vs.items():
                            N = Fraction((v-u)*(y*u-x*v),x*y*u*v)+vmin*Fraction(D*(v-u)**2,2*u*v*(u+v))
                            costs[x,y] = N*(rmin if N>=0 else rmax)
                    val,_ = minimum_assignment(costs,ar,br,xs,ys)
                    if val+idle < 0:
                        raise AssertionError((B,d,m,h,k,l,str(val+idle),cnt))
        if progress:
            print("PROGRESS", B,d,m,cnt,monge,fall,exactfall,flush=True)
    return dict(B=B,d=d,enhanced=enhanced,cutoff=cutoff,profiles=len(P),
                checks=cnt,monge=monge,nonmonge=fall,exactfall=exactfall)


# B, d, enhanced, cutoff, profiles, checks, Monge, non-Monge
SUITE = [
    (3,10,True,304,286,507195,422514,635),
    (4,6,False,262,210,297750,272585,0),
    (5,5,False,294,252,479113,456015,0),
    (6,4,False,298,210,340626,326174,0),
    (7,3,False,274,120,102765,98321,0),
    (8,3,False,326,165,213520,206194,0),
    (9,2,False,259,55,17500,16484,0),
    (10,2,False,297,66,27265,25810,0),
    (11,2,False,336,78,40625,38975,0),
]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("B",type=int,nargs="?")
    parser.add_argument("d",type=int,nargs="?")
    parser.add_argument("--enhanced",action="store_true")
    parser.add_argument("--progress",action="store_true")
    parser.add_argument("--mrange",type=int,nargs=2)
    args = parser.parse_args()
    if (args.B is None) != (args.d is None):
        parser.error("provide both B and d, or neither")
    if args.B is not None:
        print("PASS",check(args.B,args.d,args.enhanced,args.progress,args.mrange),flush=True)
        return
    if args.mrange:
        parser.error("--mrange requires B,d")
    total = 0
    for B,d,enhanced,*expect in SUITE:
        result = check(B,d,enhanced,args.progress)
        assert tuple(result[k] for k in ("cutoff","profiles","checks","monge","nonmonge")) == tuple(expect)
        assert result["exactfall"] == 0
        total += result["checks"]
        print("PASS",result,flush=True)
    assert total == 2026359
    print("ALL PASS",total,"finite transportation comparisons; analytic tail applies",flush=True)


if __name__ == "__main__":
    main()
