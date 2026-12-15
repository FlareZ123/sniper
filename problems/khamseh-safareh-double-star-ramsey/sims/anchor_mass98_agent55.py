#!/usr/bin/env python3
"""Exact four-position class-mass <49/50 certificate (Agent 55).

Standard library only. Integer certificate: no numerical solver is used.
See ../im-results/surplus-two-gap-agent55.md.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, permutations, product
import argparse

CP = tuple(permutations(range(3)))
EDGES = {n: tuple(combinations(range(n), 2)) for n in (3, 4)}
PERMS = {
    flag: tuple(q for q in permutations(range(3))
                if flag == 0 or (flag == 1 and q[0] == 0)
                or (flag == 2 and set(q[:2]) == {0, 1}))
    for flag in range(3)
}

# Sparse weights, indexed by sorted canonical root keys.
import base64, zlib, hashlib, json
_data=zlib.decompress(base64.b64decode("eNpFVslx4DAMa0gP8SZryaT/NhaEPJsfbVM8Acg/P/dEh/Tv+ZFTob2WnpQbCsuOwriwHNbMWnn8egesOhJi7jD7yHjrnpnj5ZEb8Z4Zq/0ucuBpdwOI/o8gSCClxtd+BB65MSSOXLymT56yfCeRpv2WrT2od2a23ntUa9ZZkUc8ZYOoIqDcTa92RK8ziKIVs9co0qhL0xvdZLTI2sgjkfSeE+K9Ge0eZ2BDYGm0trYfVGQ048SNuxVZot0p5rYNnMUx2M5J2jaJzbEODsoRWavXw+XvLYYT7TRRaGQ1N7GxIxnDdwVRtVV577Ju7Pu4Rwrz3veBkYRL1tp2MGGuNjDuO1E7h4hjarQQXLNzS4k66tZsIgbvgY4Nkgh+BYtdW04XZ5kYsQkqWxsjjnGihSPO54zuy4fN5ZyeVMIILaOJTVOKgyW9HmUIjURrota5sjEKpVrqZqxEfd7cXmEQtzR3D7XbM/bbdsrTdyW9CIYD0YqiAMEN3WgYU+Neu9iYbpDuP5chR4htO8AcLceyrfb7oCRMmG+5G2eEIT26Nvn0iTDOfQbwq0uUX0zSZ+qRRUCc0WfrgjGHvLx1OtzJhYslAwfEG9Z3xtJpg2uBuEMbG9fyZ+ux0c8HK5LlGB98nTrflx1IfiQD4QylvQ/bhCu5JSBXaA4rXHKFPKdlV8ek8AEjqJYoPiz2pzgxAassHicEXKqHPYDmdDLm8ipAIMYx28xhTyb8YC1GyiZMnlQAwIpDVUw1VW6Spg6IBOmG0Sl4SBMI9kdCbAmcJacd2gEtYE8OOQD2yavlOpfvSzfuHoehW0WmQcFIFwjDmXcC+CISE1wtq3z2Il6d4I/VNNGH/lygJDGaG9eN3SUik+Q5qMtVSAQ05OZBzGNT4fnMbd8phrV7Mqn7PlC+JN6XWTY0l17oFghQakdhhWVN3KLGxZiSYauKBr14H7Z9BHjHlwnwJTvvIvGzAV0dzquwN2jJ0FyJgdy8h22/qp5T74pwefBhN0OoF4SwgBMegBK6JcdSjrF0P3cHkTGYoHRg2BA04gujgGA4oVQ7eO3QF2m4BZKgVhrvfWJb0EaDetIL2hj91K6wKyhsPMHZS2eeiNRqn/lbC7QPwv7WknvXeFJ8C/LXbfqcksL5Ss86YAOhURDDwb32bNyZrtRLDAiQRbPvYZnlw0upVgV19FVY70agmcsrUrRWB72+dTWmCQ1hgb3KenlB1+ocZOo+sezVoyeovSofwosPpD1p3/KgewD86272nq7PBmMcdw5zg1b63cgF8auBrtLuk1eoeDXz/3BD/XC7CcUZgqc3ubu+EO1UEh/rWEkgLvsi2bWRy4fV7cHq+QCaX9x270sf8MBeCqRLeftqSKRgqRS55g/J/pLwQf+qWpHMq/cd8QN6kuqQtJOPFC3LXjD5+WCpj70NruH1u25WIEGllw0sUoCOh6GJfsPee8JU+91VkFcwNX5//wF1vShz"))
assert hashlib.sha256(_data).hexdigest()=="293f9a6fa0f2ea3084409311c0342432b2a5699aaebe724fa588bdb7cbe70468"
WEIGHTS=json.loads(_data)

def code(ds):
    return sum(c * 3**i for i, c in enumerate(ds))

def orbit_reps():
    ed=EDGES[4]; ip={e:i for i,e in enumerate(ed)}
    vp=tuple(permutations(range(4)))
    remap=tuple(tuple(ip[tuple(sorted((p[i],p[j])))] for i,j in ed)
                for p in vp)
    seen=set(); reps=[]
    for x in range(3**10):
        if x in seen:
            continue
        es=tuple(x//3**i%3 for i in range(6))
        ls=tuple(x//3**(6+i)%3 for i in range(4))
        orb={code(tuple(c[es[j]] for j in q)+tuple(c[ls[j]] for j in p))
             for p,q in zip(vp,remap) for c in CP}
        assert min(orb)==x and seen.isdisjoint(orb)
        seen.update(orb)
        reps.append((es,ls))
    assert seen==set(range(3**10)) and len(reps)==534
    return reps

@lru_cache(None)
def root_key(kind,c,ce,cl,flag):
    dd=dict(zip(EDGES[3],ce))
    return min((kind,tuple(p[dd[tuple(sorted((q[i],q[j])))]] for i,j in EDGES[3]),
                tuple(p[cl[i]] for i in q))
               for p in CP if p[c]==0 for q in PERMS[flag])

def terms(es,labs):
    d=dict(zip(EDGES[4],es))
    def col(i,j):return d[tuple(sorted((i,j)))]
    ans=defaultdict(int)
    for z in range(4):
        U=[i for i in range(4) if i!=z]
        def key(kind,c,order,flag):
            ce=tuple(col(order[i],order[j]) for i,j in EDGES[3])
            cl=tuple(labs[i] for i in order)
            return root_key(kind,c,ce,cl,flag)
        for i,j in combinations(U,2):
            for c in range(3):
                if col(i,j)!=c and not(labs[i]==labs[j]==c):
                    order=[i,j]+[k for k in U if k not in (i,j)]
                    ans[key('pair',c,order,2)]+=50-351*int(col(i,z)==c==col(j,z))
        for i in U:
            for c in range(3):
                order=[i]+[j for j in U if j!=i]
                if c!=labs[i]:
                    ans[key('anchor',c,order,1)]+=50-351*int(labs[z]==c==col(i,z))
                ans[key('deglo',c,order,1)]+=(50-351*int(col(i,z)==c) if c==labs[i] else 575-2808*int(col(i,z)==c))
                if c==labs[i]:
                    ans[key('ownhi',c,order,1)]+=351*int(col(i,z)==c)-151
                else:
                    ans[key('otherhi',c,order,1)]+=117*int(col(i,z)==c)-67
        for c in range(3):
            ans[key('masslo',c,U,0)]+=7550-35451*int(labs[z]==c)
            ans[key('masshi',c,U,0)]+=351*int(labs[z]==c)-151
    return ans

def main(literal=False):
    reps=orbit_reps()
    ts=[terms(es,ls) for es,ls in reps]
    keys=sorted(set().union(*(t.keys() for t in ts)))
    assert len(keys)==832
    assert len(WEIGHTS)==208 and len({i for i,w in WEIGHTS})==208
    assert all(0<=i<len(keys) and isinstance(w,int) and w>0 for i,w in WEIGHTS)
    wd={keys[i]:w for i,w in WEIGHTS}
    kinds=Counter(k[0] for k in wd)
    assert kinds=={'anchor':104,'pair':81,'ownhi':8,'masslo':7,'deglo':6,'masshi':2}
    def score(a):
        return sum(wd.get(k,0)*v for k,v in a.items())
    vals=[score(t) for t in ts]
    assert (min(vals),max(vals))==(72360,280954200)
    print("orbit representatives",len(reps),"root keys",len(keys),
          "positive weights",len(wd),"min/max",min(vals),max(vals))
    print("weight kinds",dict(kinds))
    if literal:
        lo,hi=10**100,-10**100
        for es,ls in product(product(range(3),repeat=6),product(range(3),repeat=4)):
            v=score(terms(es,ls))
            lo=min(lo,v); hi=max(hi,v)
        assert (lo,hi)==(72360,280954200)
        print("all 59049 literal patterns min/max",lo,hi)
    print("ANCHOR MASS 49/50 CERTIFICATE PASS")

if __name__=="__main__":
    assert __debug__
    ap=argparse.ArgumentParser()
    ap.add_argument("--literal",action="store_true")
    main(ap.parse_args().literal)
