"""Exact finite diagnostic for primitive-direction polygon deficit construction."""
import math
from functools import cmp_to_key
from itertools import combinations

def cmp(a,b):
    z=a[1]*b[0]-b[1]*a[0]
    return (z>0)-(z<0)

def primitive(r):
    return sorted([(a,b) for a in range(1,r+1) for b in range(1,r+1)
                   if a*a+b*b<=r*r and math.gcd(a,b)==1],
                  key=lambda p:(p[0]**2+p[1]**2,p))

def capacity(ds):
    ds=sorted(ds,key=cmp_to_key(cmp));B=sum(b for a,b in ds);ans=1+B;y=1+B
    for a,b in ds:
        ans+=a*y-(a*b+a+b-1)//2;y-=b
    return ans

def select(target):
    r=2
    while True:
        ds=primitive(r)
        if capacity(ds)>target:break
        r*=2
    lo,hi=0,len(ds)
    while lo+1<hi:
        m=(lo+hi)//2
        if capacity(ds[:m])<=target:lo=m
        else:hi=m
    return ds[:lo],capacity(ds[:lo])

def shape(ds):
    ds=sorted(ds,key=cmp_to_key(cmp));y=1+sum(b for a,b in ds);x=1;h=[y];verts=[(x,y)]
    for a,b in ds:
        h.extend(y-(b*i+a-1)//a for i in range(1,a+1));x+=a;y-=b;verts.append((x,y))
    assert y==1 and x==len(h)
    return h,verts

def cut(h,verts,t):
    L=(t-sum(h)+len(h)-1)//len(h)
    assert sum(h)+L*len(h)>=t
    # q a power of two greater than horizontal differences, p odd;
    # p/q approximates sqrt(2) using only integer arithmetic.
    q=1<<len(h).bit_length();p=math.isqrt(2*q*q);p+=(p%2==0)
    def count(c):
        return sum(max(0,min(z+L,(c-p*x)//q)) for x,z in enumerate(h,1))
    lo=0;hi=max(p*x+q*(z+L) for x,z in enumerate(h,1))
    while lo<hi:
        m=(lo+hi)//2
        if count(m)>=t:hi=m
        else:lo=m+1
    assert count(lo)==t
    heights=[max(0,min(z+L,(lo-p*x)//q)) for x,z in enumerate(h,1)]
    V=[(x,y+L) for x,y in verts if p*x+q*(y+L)<=lo]
    return heights,V,L

def check(t,extra=False,full=False):
    ds,t0=select(3*t//4 if extra else t)
    h,v=shape(ds);assert sum(h)==t0
    heights,V,L=cut(h,v,t)
    core=min(heights)>=L+1 if extra else False
    assert sum(heights)==t
    omitted=4*len(V)
    if full:
        W=2*len(h);sets=[set() for _ in range(4)];U=set();E=set()
        for x,z in enumerate(heights,1):
            for y in range(1,z+1):
                for a in (x,1-x):
                    for b in (y,1-y):
                        assert (a,b) not in U;U.add((a,b));sets[2*(a%2)+b%2].add((a,b))
        for x,y in V:
            E.update((a,b) for a in (x,1-x) for b in (y,1-y))
        assert len(U)==4*t and len(E)==omitted and all(len(s)==t for s in sets)
        mid=set()
        for s in sets:
            for (a,b),(c,d) in combinations(s,2):
                assert (a+c)%2==(b+d)%2==0
                m=((a+c)//2,(b+d)//2);assert m in U and m not in E;mid.add(m)
        assert len(mid)<=4*t-omitted
        if extra and core:
            k=set(a+W*b for a,b in mid)
            block=set(range((1-len(h))+W*(1-L),len(h)+W*L+1))
            assert len(block)==2*L*W and block<=k and len(block)>=t-1
    return omitted,core

if __name__=='__main__':
    checks=pairs=cores=0
    for extra in [False,True]:
        for t in range(5,151):
            e,c=check(t,extra,full=True);checks+=1;pairs+=4*t*(t-1)//2;cores+=c
        for t in [10**k+i for k in range(3,10) for i in [0,123,987]]:
            e,c=check(t,extra,full=False);checks+=1;cores+=c
            print(t,extra,e,c)
    print("PASS",checks,pairs,cores)
