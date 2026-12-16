"""Compact replacement for the finite k=4..15 part of both brace candidates.

Run from the sims directory: python3 compact_cut109.py (Python 3.10+).
Requires gap_one109.py and cut_profiles109.py, but NOT the C++ checker.
See compact-cut-certificate-agent109.md for the coarse-profile reduction.
All graph-theoretic hypotheses, including the nine-cut suppression lemma,
remain in the two accompanying manuscripts.
"""
from collections import Counter
from itertools import combinations_with_replacement, product
from gap_one109 import opts, close_capacity, solve, EXPECTED
from cut_profiles109 import cycles, route

# Exactly the no-tight H-index tuples left after capacity certification.
# Values count coarse profiles (including the special nine-cut profiles).
NONTIGHT = {
    (7,2,3,(1,1),(1,4)):6,
    (8,2,4,(1,1),(2,4)):60,
    (9,3,4,(2,1),(2,4)):180,
    (9,4,4,(2,2),(1,4)):54,
    (11,4,5,(3,1),(3,4)):400,
    (11,5,5,(3,2),(2,4)):900,
    (11,5,6,(1,4),(3,3)):120,
    (12,6,6,(3,3),(3,3)):1600,
    (13,5,6,(4,1),(4,4)):750,
    (13,5,7,(1,4),(4,4)):225,
    (13,6,6,(4,2),(3,4)):2250,
    (13,6,7,(2,4),(4,3)):1800,
    (14,6,7,(3,3),(4,4)):3000,
    (14,7,7,(3,4),(3,4)):2500,
    (14,7,7,(4,3),(4,3)):3600,
}

def coarse(c,p,q):
    """Lower pairs preserving r=1 exactly and the p+1,q+1 thresholds."""
    assert p+q==c
    types=[]
    if q>=1: types.append((p+2,1))
    if q>=2: types.append((p+2,2))
    if p>=2: types.append((2,q+2))
    types.append((p+1,q+1))
    for arr in combinations_with_replacement(types,c):
        if sum(f>=p+1 for f,r in arr)<p: continue
        if sum(r>=q+1 for f,r in arr)<q: continue
        if sum(f>=p+2 for f,r in arr)>p: continue
        if sum(r>=q+2 for f,r in arr)>q: continue
        yield tuple(sorted(arr))

def check(k,a,g,ps):
    f=tuple(p[0] for p in ps);r=tuple(p[1] for p in ps)
    c=cycles(f,1,a,g) or cycles(r,0,a,k-g)
    if c: return c
    # The improved tight-fan shortcut with two shore-vertex anchors.
    for ds,eps,gap in [(f,1,g),(r,0,k-g)]:
        for color,t in [(range(a),k-gap),(range(a,k),gap)]:
            if len(color)<=t or t<4 or k-1+2*eps<max(2*t-1,t+4): continue
            if sum(ds[i]>=t+1 for i in color)>=t and sum(ds[i]>=2 for i in color)>=t+1:
                return 'shortcut-tight'
    if route(f,r,a,g): return 'route'
    # The suppression proof needs only F-degree >=2 of the last two B-ports,
    # not the >=6 lower bound in the original five exact lower profiles.
    if (k,a,g)==(9,3,4) and ps[:3]==((3,2),)*3 and ps[-2:]==((4,2),)*2 \
        and all(p in ((2,6),(3,5)) for p in ps[3:-2]):
        return 'nine-suppression'
    raise AssertionError(('unclosed coarse profile',k,a,g,ps))

def no_tight(k):
    cases={};methods=Counter()
    for a in range(k//2+1):
        b=k-a
        for g in range(k//2,(k+1)//2+1):
            for aa,bb in product(opts(a),opts(b)):
                if sum(aa)<a or sum(bb)<b: continue # impossible without a tight port
                if close_capacity(k,a,g,aa,bb): continue
                key=(k,a,g,aa,bb)
                assert key in NONTIGHT,('unclassified tuple',key)
                assert sum(aa)==a and sum(bb)==b
                n=0
                for pa,pb in product(coarse(a,*aa),coarse(b,*bb)):
                    methods[check(k,a,g,pa+pb)]+=1;n+=1
                assert n==NONTIGHT[key],(key,n,NONTIGHT[key])
                cases[key]=n
    assert cases=={key:n for key,n in NONTIGHT.items() if key[0]==k}
    print('NO-TIGHT',k,len(cases),sum(cases.values()),dict(methods),flush=True)
    return len(cases),methods

if __name__=='__main__':
    total=Counter()
    for k in range(4,16):
        got=solve(k)
        assert got==EXPECTED[k],(k,got,EXPECTED[k])
        n,methods=no_tight(k)
        assert n==got[2]
        total.update(methods)
    assert sum(total.values())==17445 and total['nine-suppression']==5,total
    print('ALL FINITE CUTS EXCLUDED (both gap-one and gap-two).',dict(total),flush=True)
