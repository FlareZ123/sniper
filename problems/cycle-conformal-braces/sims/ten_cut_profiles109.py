"""Exact ten-cut certificate, Agent 109; Python >=3.10, standard library.
See ../im-results/ten-cut-closure-agent109.md for the graph reduction.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from collections import Counter

K, CAP = 10, 7

@lru_cache(None)
def bounds(eps, L, ins, ep):
    ds = ins + ep
    h = len(ds)
    allmask = (1 << h) - 1
    pm = sum(1 << i for i,d in enumerate(ds) if d)
    em = (3 << (h-2)) if ep else 0
    out = []
    for z in range(h+1):
        worst = 1
        for dm in range(1 << h):
            if dm.bit_count() > z: continue
            surv = allmask ^ dm
            if surv.bit_count() <= 1: continue
            zw = z - (dm & pm).bit_count()
            elig = sum(1 << i for i,d in enumerate(ds)
                       if d and ((surv >> i) & 1) and d <= zw)
            iso = elig
            while True:
                ni = iso.bit_count()
                if not ni or ni + eps <= zw:
                    nb = iso
                    if em and (surv & em) == em and (iso & em) != em:
                        nb &= ~em
                    j = nb.bit_count()
                    ci = j - int(bool(em) and (nb & em) == em)
                    bearing = surv ^ nb
                    cb = bearing.bit_count() - int(bool(em) and (bearing & em) == em)
                    den = L + eps - z
                    if den > 0: cb = min(cb, (L-j)//den)
                    worst = max(worst, ci+cb)
                if not iso: break
                iso = (iso-1) & elig
        out.append(worst)
    return tuple(out)

@lru_cache(None)
def cert(eps, L, ins, ep):
    h = len(ins) + len(ep)
    b = bounds(eps, L, ins, ep)
    rel = next((z for z,x in enumerate(b) if x >= 2), h+1)
    if ep:
        if rel >= h-1: return True
        if h >= 6 and rel >= h-2 and all(b[z] < z for z in range(rel,h+1)): return True
    else:
        if rel >= h: return True
        if h >= 4 and rel >= h-1 and all(b[z] <= z for z in range(rel,h+1)): return True
        if h >= 6 and rel >= h-2 and all(b[z] < z for z in range(rel,h+1)): return True
    return False

@lru_cache(None)
def cycles(ds, eps, a):
    for color in (tuple(range(a)),tuple(range(a,K))):
        other = tuple(i for i in range(K) if i not in color)
        if len(color) >= 6:
            top = tuple(sorted((ds[i] for i in color),reverse=True)[:6])
            if cert(eps,K,tuple(sorted(top)),()): return '6cycle'
            for r in color:
                if ds[r] < 2: continue
                high = tuple(sorted((ds[i] for i in color if i != r),reverse=True)[:5])
                if cert(eps,K-1,tuple(sorted(high)),(0,0)): return 'shortcut'
        if len(color) >= 5 and any(ds[i] == 1 for i in other):
            top = tuple(sorted((ds[i] for i in color),reverse=True)[:5])
            if cert(eps,K,tuple(sorted(top+(0,))),()): return 'private-block'
    return None

def types(D):
    valid = [(f,r) for f in range(2,CAP+1) for r in range(1,CAP+1)
             if f+r >= D or f == CAP or r == CAP]
    return [p for p in valid if not any(q != p and (q[1]==1)==(p[1]==1)
                                      and q[0] <= p[0] and q[1] <= p[1] for q in valid)]

def profiles(a):
    for aa in combinations_with_replacement(types(3+a),a):
        for bb in combinations_with_replacement(types(13-a),K-a):
            pairs = aa+bb
            yield pairs,tuple(p[0] for p in pairs),tuple(p[1] for p in pairs)

def longcert(ds,eps,long,pq,excluded):
    p,q = pq
    dins = tuple(sorted(ds[i] for i in long))
    L0 = K-sum(ds[i]>1 for i in excluded)
    for cp,cq in ((0,0),(1,0),(0,1),(1,1)):
        L = L0-(cp and ds[p]>1)-(cq and ds[q]>1)
        ep = tuple(sorted((0 if cp else ds[p],0 if cq else ds[q])))
        if cert(eps,L,dins,ep): return True
    return False

@lru_cache(None)
def route(f,r,a):
    A,B,S = tuple(range(a)),tuple(range(a,K)),set(range(K))
    for eps in (0,1):
        ds,other = (f,r) if eps else (r,f)
        for lc,sc in ((A,B),(B,A)):
            elig = [i for i in lc if ds[i]>=4]
            for j in (3,4,5):
                k = 5-j
                if len(elig)<j or k>len(sc): continue
                short_candidates = [p for p in combinations(sc,k)
                    if eps==0 or (all(other[i]>=2 for i in p)
                                 and (k<2 or any(other[i]>=3 for i in p)))]
                for lo in combinations(elig,j):
                    for sh in short_candidates:
                        rem = tuple(sorted(S-set(lo)-set(sh)))
                        seen = set()
                        for pq in combinations(rem,2):
                            key = tuple(sorted(ds[i] for i in pq))
                            if key in seen: continue
                            seen.add(key)
                            if longcert(ds,eps,lo,pq,sh): return True
    return False

EXPECTED = [
    (66,60,6,0,0),
    (440,388,50,1,1),
    (2970,2574,348,9,39),
    (15840,11000,2160,740,1940),
    (64680,12530,10010,3185,38955),
    (63504,0,0,1260,62244),
]

def solve(a):
    stats = Counter()
    for pairs,f,r in profiles(a):
        if a==5 and pairs[:5]>pairs[5:]: continue
        w = 2 if a==5 and pairs[:5]<pairs[5:] else 1
        c = cycles(f,1,a) or cycles(r,0,a)
        if c: stats[c]+=w; continue
        if route(f,r,a): stats['route']+=w; continue
        raise AssertionError(('unclosed lower profile',a,pairs))
    result = (sum(stats.values()),stats['6cycle'],stats['shortcut'],
              stats['private-block'],stats['route'])
    assert result==EXPECTED[a],(a,result,EXPECTED[a])
    print(a,result,flush=True)
    return result

if __name__=='__main__':
    import sys
    for a in map(int,sys.argv[1:] or range(6)): solve(a)
