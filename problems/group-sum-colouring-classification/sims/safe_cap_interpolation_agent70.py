"""Uniform simple cubic edge transfer for gcd(h,6)=1.
A second polynomial basis uses only one safe inner join C=(C0,C0).
All nonunit output spikes cancel in the final virtual linear combination;
no division by 5 or 7 in the actual group is used.
"""
from simple_cap_interpolation_agent70 import (
    CAPS, profile, base_k, join, units, unit, value, determinant, det_integer,
    PRIME, SAMPLE, COORDS,
)
from itertools import combinations_with_replacement
from math import gcd

def smooth(j):
    if not isinstance(j,int)or j==0:return True
    j=abs(j)
    for p in (2,3):
        while j%p==0:j//=p
    return j==1

def build_safe():
    unit(2)
    bases=[base_k(profile(e,r))for e,r in CAPS]
    assert all(smooth(x)for x in units)
    assert all(smooth(j)for v in bases for j in v)
    print('base group units:',sorted(units))
    C=join(bases[0],bases[0])
    assert all(smooth(j)for j in C)
    print('inner cap support:',sorted(C,key=str))
    cols=bases+[join(bases[i],bases[j])for i,j in combinations_with_replacement(range(5),2)if(i,j)!=(3,3)]
    cols += [join(v,C)for v in bases]
    assert len(cols)==len(COORDS)==24
    assert set().union(*(v.keys()for v in cols))==set(COORDS)
    M=[[v.get(r,())for v in cols]for r in COORDS]
    d=determinant([[value(x,SAMPLE,PRIME)for x in row]for row in M],PRIME)
    assert d
    print('determinant residue:',d)
    return M

def all_safe_orders(M):
    degree=sum(max(len(p)-1 for p in row)for row in M)
    def d(h):return det_integer([[value(p,h)for p in row]for row in M])
    # Fixed degree-bound exhaustive Newton expansion; discover smallest
    # convenient positive shift by updating forward differences.
    a=[d(h)for h in range(16,16+degree+1)];diff=[]
    while a:
        diff.append(a[0]);a=[y-x for x,y in zip(a,a[1:])]
    actual=max(i for i,x in enumerate(diff)if x);print('degree bound',degree,'actual',actual)
    diff=diff[:actual+1];sign=1 if diff[-1]>0 else -1;diff=[sign*x for x in diff]
    shift=16
    while min(diff)<0 or not diff[0]>0:
        diff=[x+y for x,y in zip(diff,diff[1:]+[0])];shift+=1
        assert shift<1000
    exc=[h for h in range(2,shift)if gcd(h,6)==1 and not d(h)]
    print('sign',sign,'Newton shift',shift,'positive',sum(x>0 for x in diff),'zero',sum(x==0 for x in diff),'exceptional orders',exc)
    print('small coprime values signs:',[(h,(d(h)>0)-(d(h)<0))for h in range(2,shift)if gcd(h,6)==1])
    assert not exc
    print('PASS every h>=2 coprime to 6')

if __name__=='__main__':all_safe_orders(build_safe())
