#!/usr/bin/env python3
"""Exact separable cut certificates: all even s and the order-90 witness.
Standard library only.  No cardinality DP, graph sampling or optimization solver.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from collections import Counter

MASKS = [(p,h) for p in combinations_with_replacement(range(4),4)
         for h in range(4)]
assert len(MASKS) == 140
PAIRS = list(combinations(range(4),2))

def profile(k,center,plus,pa,pb,h):
    """Star on 2k vertices: k high leaves/center attach to both roots,
    k low attach to one root, plus of those to plus. Enumerate subsets."""
    counts = {'+':plus,'-':k-plus,'H':k}
    assert counts[center] >= 1
    counts[center] -= 1
    types = [center] + [t for t in counts for _ in range(counts[t])]
    np = sum(x&1 for x in (pa,pb,h))
    nm = sum(x>>1 for x in (pa,pb,h))
    ext = {'+':(np,3-np), '-':(nm,3-nm), 'H':(np+nm,6-np-nm)}
    out = [1000]*(2*k+1)
    for bits in product(range(2),repeat=2*k):
        cost = sum(ext[t][b] for t,b in zip(types,bits))
        cost += sum(bits[0] != b for b in bits[1:])
        size = sum(bits)
        out[size] = min(out[size],cost)
    return tuple(out)

def components(ps,h,even):
    # Multiplicity of each residual component is A*s+B.
    out = []
    for state,coef in [(p,4) for p in ps]+[(h,2)]:
        k=state.bit_count()
        out.append((coef,-2,(k,2-k)))
    for i,j in PAIRS:
        if even:
            out.append((1,0,profile(1,'+',1,ps[i],ps[j],h)))
        else:
            out.append((0,1,profile(3,'-',2,ps[i],ps[j],h)))
    return out

def lambdas(comps,scale,threshold):
    out={F(0)}
    for _,_,b in comps:
        for i,j in combinations(range(len(b)),2):
            x=threshold+F(scale*(b[i]-b[j]),j-i)
            if x>=0:out.add(x)
    return sorted(out)

def coeff(ps,h,comps,lam,scale,threshold,even):
    r=sum(x.bit_count() for x in (*ps,h))
    rootcut=(sum(x in (1,2) for x in ps) if even else 0)+(h in (1,2))
    ma,mb=(0,0) if scale==2 else (
        (12*(h&1)+6*(h>>1),0) if even else (0,30*(h&1)+24*(h>>1)))
    A=-15*lam-ma
    B=scale*rootcut+(lam-threshold)*r-mb
    for a,b,table in comps:
        q=min(scale*v+(lam-threshold)*k for k,v in enumerate(table))
        A+=a*q;B+=b*q
    return A,B

def run():
    exceptional=[]
    for even in (True,False):
        for scale,thr in ((2,3),(1,0)):
            normal=parity=0; worst=None
            for ps,h in MASKS:
                comps=components(ps,h,even)
                data=[(coeff(ps,h,comps,l,scale,thr,even),l)
                      for l in lambdas(comps,scale,thr)]
                if even:
                    good=[(A,B,l) for (A,B),l in data if A>=0 and 2*A+B>=0]
                    if good:
                        normal+=1
                    else:
                        # If L>=-1, lambda>=1, then for |S|<15s the
                        # slack >=0; at |S|=15s it is even for even s.
                        assert scale==2
                        good=[(A,B,l) for (A,B),l in data
                              if A>=0 and 2*A+B>=-1 and l>=1]
                        assert good,(ps,h,data)
                        parity+=1
                        exceptional.append((ps,h))
                else:
                    best=max(3*A+B for (A,B),l in data)
                    assert best>=0,(ps,h,best)
                    normal+=1
                    worst=best if worst is None else min(worst,best)
            print('even family' if even else 'order90',
                  'expansion' if scale==2 else 'mass',
                  'direct',normal,'parity',parity,'minimum bound',worst)
    assert set(exceptional)=={((0,0,1,3),3),((0,0,3,3),1),
                             ((0,0,3,3),2),((0,2,3,3),0)}
    print('PASS: even s>=2 and order90 witness, 140 root masks each')
if __name__=='__main__':run()
