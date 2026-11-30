"""Exact regression of primitive projective witnesses (d=2)."""
from math import gcd
from collections import Counter

def test(p):
    m = (p-1)//2
    raw, prim = Counter(), Counter()
    raw_min, prim_min = {}, {}
    def record(table, key, v):
        table[key] = min(table.get(key, v), v)
    for x in range(1,m+1):
        inv=pow(x,-1,p)
        for y in range(1,m+1):
            a=y*inv%p
            a=min(a,p-a)
            g=gcd(x,y)
            for z in range(1,m+1):
                b=z*inv%p
                b=min(b,p-b)
                v=x*y*z
                raw[v]+=1
                record(raw_min,(a,b),v)
                if gcd(g,z)==1:
                    prim[v]+=1
                    record(prim_min,(a,b),v)
    assert raw_min==prim_min and len(prim_min)==m*m
    def threshold(hist):
        n=0
        for v,c in sorted(hist.items()):
            n+=c
            if n>=m*m: return v
        raise AssertionError("too few witnesses")
    a,b=threshold(raw),threshold(prim)
    optimum=max(prim_min.values())
    assert a<=b<=optimum
    return p,a,b,optimum

if __name__=="__main__":
    print("p,raw_threshold,primitive_threshold,optimal_product")
    for p in (7,11,19,31,53,79,101,151,211):
        print(*test(p),sep=",")
