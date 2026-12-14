#!/usr/bin/env python3
"""Exact finite modulus-set obstruction, with literal full-row enumeration."""
import argparse,json
from pathlib import Path

def verify(data):
    n=data["n"]; K=data["min_hits"]; H=data["max_hits"]
    D=data["allowed_moduli"]; W=data["point_weights"]
    assert type(n) is int and n>0 and type(K) is int and 1<=K<=H
    assert D and len(D)==len(set(D)) and all(type(d) is int and d>1 for d in D)
    assert len(W)==n and all(type(x) is int for x in W)
    def modulus_bound(d,check_max=False):
        z=0;count=0
        for a in range(1,d+1):
            points=[x for x in range(1,n+1) if (x-a)%d==0]
            if len(points)<K:continue
            if check_max: assert len(points)<=H
            count+=1
            z=max(z,sum(W[x-1] for x in points))
        return z,count
    bounds={};rows=0
    for d in D:
        bounds[d],nr=modulus_bound(d,True);rows+=nr
        assert bounds[d]==data["modulus_bounds"][str(d)]
    gap=sum(W)-sum(bounds.values())
    assert gap==data["gap"] and gap>0
    nonnegative=all(v>=0 for v in W)
    ans={"n":n,"allowed_moduli":len(D),"full_rows_checked":rows,
         "point_sum":sum(W),"modulus_bound_sum":sum(bounds.values()),
         "strict_gap":gap,"weights_nonnegative":nonnegative,
         "verdict":"no full cover even allowing overlaps" if nonnegative else "no exact partition"}
    if n==256 and K==3 and not nonnegative:
        new={d:modulus_bound(d)[0] for d in range(2,n+1) if d not in D}
        assert all(z<gap for d,z in new.items() if d>=99)
        ans["one_new_modulus_ge_99_excluded"]=True
        ans["max_new_capacity_ge_99"]=max(z for d,z in new.items() if d>=99)
        ans["new_moduli_individually_meeting_gap"]=[d for d,z in new.items() if z>=gap]
    return ans
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("certificates",nargs="+")
    a=p.parse_args()
    for path in a.certificates:print(json.dumps(verify(json.loads(Path(path).read_text()))))
