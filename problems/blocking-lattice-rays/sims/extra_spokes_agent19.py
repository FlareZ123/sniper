#!/usr/bin/env python3
"""Integer proof witness for the directed four-spoke reduction."""
from math import gcd
from collections import Counter
from sys import argv

def primitive(v):
    g=gcd(*v)
    assert g>0
    return tuple(x//g for x in v)

def neg(v): return (-v[0],-v[1])
def add(v,w): return (v[0]+w[0],v[1]+w[1])
def sub(v,w): return (v[0]-w[0],v[1]-w[1])
def rotate(v): return (-v[1],v[0])

def construct(n,extra=True):
    assert n>=3
    h=n//2
    lo=1-h if n%2==0 else -h
    hi=h
    H=h-1 if n%2==0 else h
    dirs={(x,y) for x in range(-H,H+1) for y in range(-H,H+1)
          if (x>0 or x==0 and y>0) and gcd(x,y)==1}
    deleted=set(); arcs=[]; gadgets=0
    for x in range(max(2,h//2+1),H+1):
        for y in range(-(H-x),H-x+1):
            c=(x,y)
            if gcd(x,y)!=1 or (x+y)%2==0: continue
            d=rotate(c); a=sub(c,d); b=add(c,d)
            rays={(u if u[0]>0 or u[0]==0 and u[1]>0 else neg(u))
                  for u in (a,b,c,d)}
            assert len(rays)==4 and rays<=dirs and not rays&deleted
            deleted |= rays; gadgets+=1
            arcs.extend([(a,b),(b,neg(a)),(neg(a),neg(b)),(neg(b),a)])
    additional=0
    if extra:
        for x in range(max(2,h//2+1),H+1):
            if x%2==0 or x%3==0: continue
            for y in range(1,(H-x)//4+1,2):
                if x+6*y<=H or 2*x-y<=H: continue
                if y%5==0 or (x-3*y)%5==0 or gcd(x,y)!=1: continue
                c=(x,y); d=(3*y,x+3*y); a=sub(c,d); b=add(c,d)
                for reflect in (False,True):
                    for rot in (False,True):
                        def tr(v):
                            if reflect: v=(v[0],-v[1])
                            return rotate(v) if rot else v
                        aa,bb,cc,dd=map(tr,(a,b,c,d))
                        assert all(gcd(*u)==1 and h//2<max(map(abs,u))<=H for u in (aa,bb,cc,dd))
                        rays={u if u[0]>0 or u[0]==0 and u[1]>0 else neg(u) for u in (aa,bb,cc,dd)}
                        assert len(rays)==4 and rays<=dirs and not rays&deleted,(n,x,y,reflect,rot,rays&deleted)
                        deleted |= rays; gadgets+=1; additional+=1
                        arcs.extend([(aa,bb),(bb,neg(aa)),(neg(aa),neg(bb)),(neg(bb),aa)])
    for u in sorted(dirs-deleted):
        def endpoint(v):
            k=min((hi//z if z>0 else lo//z) for z in v if z)
            return tuple(k*z for z in v)
        a,b=endpoint(u),endpoint(neg(u))
        arcs.extend([(a,b),(b,a)])
    if n%2==0:
        for a in range(1,2*h):
            if gcd(a,h)!=1: continue
            b=a+h if a<h else a-h
            p,q=(h-a,h),(h,h-b)
            arcs.extend([(p,q),(q,p)])
    return arcs,gadgets,additional

def check(n,arcs,gadgets):
    h=n//2; lo=1-h if n%2==0 else -h
    grid={(x,y) for x in range(lo,h+1) for y in range(lo,h+1)}
    sources=Counter(a for a,b in arcs); targets=Counter(b for a,b in arcs)
    assert sources==targets and set(sources.values())=={1}
    lights=set(sources); assert lights<=grid
    seen=set(); covered=set()
    for a,b in arcs:
        v=sub(b,a); g=gcd(*v); u=primitive(v)
        assert u not in seen; seen.add(u)
        assert b in grid
        for i in range(1,g):
            p=add(a,(i*u[0],i*u[1])); assert p in grid and p not in lights
            covered.add(p)
        covered.add(b)
    assert covered==grid
    H=h-1 if n%2==0 else h
    phi=lambda r:sum(gcd(i,r)==1 for i in range(1,r+1))
    original=8*sum(phi(r) for r in range(1,H+1))+(4*phi(h) if n%2==0 else 0)
    assert len(lights)==original-4*gadgets
    return original,len(lights)

if __name__=='__main__':
    for n in range(3,int(argv[1])+1):
        arcs,gadgets,additional=construct(n); old,new=check(n,arcs,gadgets)
        if n<12 or n%20==0: print(n,gadgets,additional,old,new,round(new/n**2,6))
    print('PASS all n from 3 to',argv[1])
