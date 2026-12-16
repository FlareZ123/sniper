#!/usr/bin/env python3
"""Exact finite point-price certificates for issue #5461; standard library only."""
import json
from pathlib import Path

N = 2000
S = 10000
DEN = 2*N*1000000
HERE = Path(__file__).parent
MIN_KNOTS = [-18,-6,1,3,6,10,16,24,35,50,70,95,127,166,215,274,344,427,525,638,768,916,1083,1269,1475,1702,1948,2215,2500,2803,3126,3463,3811,4170,4537,4908,5280,5649,6011,6363,6701,7021,7319,7591,7834,8045,8222,8361,8462,8522,8542]
MAX_KNOTS = [-3252,-2270,-1542,-1077,-884,-851,-1008,-1264,-1579,-1940,-2348,-2811,-3319,-3877,-4486,-5153,-5888,-6686,-7565,-8524,-9556,-10657,-11809,-13007,-14229,-15520,-16874,-18284,-19740,-21240,-22772,-24326,-25895,-27458,-29020,-30588,-32190,-33788,-35317,-36772,-38170,-39491,-40722,-41858,-42900,-43812,-44591,-45232,-45734,-46089,-46283,-46296,-46114,-45737,-45182,-44496,-43633,-42491,-40954,-39038,-36948,-34718,-32311,-29702,-26898,-23875,-20649,-17235,-13620,-9828,-5891,-1834,2320,6597,10977,15462,20006,24593,29190,33766,38306,42780,47174,51479,55689,59783,63741,67529,71115,74465,77590,80469,83083,85407,87440,89204,90670,91855,92642,93076,93191]

def old_prices(name, grid):
    obj = json.loads((HERE/name).read_text())
    assert obj["N"] == grid and obj["scale"] == 1000000
    w = obj["W"]
    assert len(w) == grid//2+1 and all(type(x) is int for x in w)
    w = w+w[-2::-1]
    result = []
    for i in range(N):
        j, a = divmod(grid*(2*i+1), 2*N)
        result.append((2*N-a)*w[j]+(a*w[j+1] if a else 0))
    return result

def interp(knots, step):
    half = []
    for i in range(N//2):
        j, a = divmod(i, step)
        b = min(step, N//2-1-j*step)
        assert 0 < b and 0 <= a <= b
        half.append(((b-a)*knots[j]+a*knots[j+1]+b//2)//b)
    return half+half[::-1]

W = [old_prices("direct_nine_dual144082.json",1440),
     old_prices("localized_nine_dual720104.json",720),
     interp(MIN_KNOTS,20), interp(MAX_KNOTS,10)]
P = list(map(sum,W))
moduli = range(201,667)
best = [dict() for _ in W]
localized = dict.fromkeys(moduli,0)
full = restricted = 0
for d in moduli:
    for a in range(1,d+1):
        xs = range(a,N+1,d)
        k = len(xs)
        if not 4 <= k <= 9:
            continue
        full += 1
        assert a+(k-1)*d <= N < a+k*d
        values = [sum(w[x-1] for x in xs) for w in W]
        localized[d] = max(localized[d], values[1]-DEN*(d<=222))
        if (d<=222) != (k==9):
            continue
        restricted += 1
        for b,v in zip(best,values):
            b[d] = max(b.get(d,v),v)
assert full == 144444 and restricted == 141420
assert all(set(b) == set(moduli) for b in best)

# Localization needs no prior theorem: charge each low modulus once.
Tloc = sum(localized.values())
assert (P[1],Tloc,P[1]-Tloc) == (801167480960,787526218720,13641262240)
assert P[1]-Tloc > 3*DEN

# Given exactly four nine-hit rows, all lie at d<=222.
low = [sum(sorted((b[d] for d in range(201,223)),reverse=True)[:4]) for b in best]
C = low[0]+sum(max(0,best[0][d]) for d in range(223,667))
gap = C-P[0]
assert (P[0],low[0],C,gap) == (800912798720,16044918560,803116674880,2203876160)
forced = [d for d in range(223,667) if best[0][d]>gap]
excluded = [d for d in range(223,667) if best[0][d]<-gap]
assert forced == list(range(223,375))
assert excluded == list(range(630,667))
assert min(best[0][d] for d in forced)==2206375200
assert max(best[0][d] for d in excluded)==-2207152640

# Exact signed prices on mandatory moduli, positive-part tariffs otherwise.
def tariff(j, sign):
    return sum(best[j][d] if d in forced else
               max(0,best[j][d]+sign*S*(d>=501))
               for d in range(223,630))
Tmin,Tmax = tariff(2,-1),tariff(3,1)
lower=P[2]-low[2]-Tmin
upper=low[3]+Tmax-P[3]
assert (P[2],low[2],Tmin,lower)==(5965816,117873,4924176,923767)
assert (P[3],low[3],Tmax,upper)==(-157610,562,791389,949561)
assert lower > 92*S and upper < 95*S
print(json.dumps({"full_rows":full,"restricted_rows":restricted,
                  "localized_lower_numerator":P[1]-Tloc,"localized_denominator":DEN,
                  "forced_moduli":[223,374],"excluded_moduli":[630,666],
                  "capacity_gap":gap,"lower_H_numerator":lower,
                  "upper_H_numerator":upper,"H_denominator":S,
                  "possible_H":[93,94]},sort_keys=True))
