"""Exact finite and permanent count certificate for two complete transpose logs."""
from fractions import Fraction
from math import lcm
import re
import sys


def parse(path, t, sign):
    src=open(path).read()
    assert "COMPLETE h>=" in src, "unfinished/aborted run"
    params=re.search(r"PARAM n=(\d+) t=(\d+).*?sign=(-?\d+) cap=(\d+)",src)
    assert params and tuple(map(int,params.groups()[:3]))==(18,t,sign)
    cap=int(params.group(4))
    dots={}
    for m,v,s,d in re.findall(r"^dot m=(\d+) value=(\d+) scale=(\d+) denom=(\d+)$",src,re.M):
        m,v,s,d=map(int,(m,v,s,d))
        assert m not in dots and d==cap
        dots[m]=Fraction(v*s,d)
    assert dots and sorted(dots)==list(range(t,max(dots)+1))
    cycles=[]
    for h,a,b,p in re.findall(r"^cycle h=(\d+) ratio=(\d+)/(\d+) divprod=(\d+)",src,re.M):
        h,a,b,p=map(int,(h,a,b,p))
        assert h>=t and h%t==0 and b>0 and p>0
        assert all(m in dots for m in range(h,h+t))
        if a:
            cycles.append((h,Fraction(a*p,b)))
    assert cycles
    return dots,cycles


def bound(m,t,dots,cycles,lower):
    candidates=[dots[m]] if m in dots else []
    for h,gamma in cycles:
        a=h+(m-h)%t
        if a<=m:
            candidates.append(dots[a]*gamma**((m-a)//t))
    if not candidates:
        return None
    return (max if lower else min)(candidates)


def fixed(m,t,dots,cycle):
    h,g=cycle
    a=h+(m-h)%t
    if a>m:return None
    return dots[a]*g**((m-a)//t)


def main():
    dl,cl=parse(sys.argv[1],10,1)
    du,cu=parse(sys.argv[2],11,-1)
    # From an independently established short containment theorem:
    # strict for m=12,...,23; equality through 11. Never infer it from logs.
    l=max(cl,key=lambda q:q[1])
    u=min(cu,key=lambda q:q[1])
    separate=l[1]**11>u[1]**10
    print("best cycle roots (display only):",float(l[1])**.1,float(u[1])**(1/11),flush=True)
    print("exact separated:",separate,flush=True)
    period=lcm(10,11)
    tail=0
    for m in range(24,10001):
        lo,hi=bound(m,10,dl,cl,True),bound(m,11,du,cu,False)
        if lo is None or hi is None or not lo>hi:
            print("INCONCLUSIVE finite bridge at",m,"ratio",float(lo/hi) if lo is not None and hi else None)
            return 2
        a,b=fixed(m,10,dl,l),fixed(m,11,du,u)
        if separate and a is not None and b is not None and a>b:
            tail+=1
        else:tail=0
        if tail==period:
            print("PASS strict for all m>=24; exact permanent residues",m-period+1,"through",m)
            return 0
    print("INCONCLUSIVE no permanent bridge through 10000")
    return 2


if __name__=="__main__":
    raise SystemExit(main())
