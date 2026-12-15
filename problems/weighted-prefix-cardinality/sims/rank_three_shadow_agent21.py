#!/usr/bin/env python3
"""Finite critical-zone closure and explicit rank-four scalar witness."""
from math import comb
from itertools import product

def expand(g):
    return tuple((g[i] if i<len(g) else 0)+(g[i-1] if 0<i<=len(g) else 0)
                 for i in range(len(g)+1))

def units(g,d):
    return sum(c*(1<<(d-i)) for i,c in enumerate(g))

def greedy(g,value,d):
    g=list(g)
    for i,c in enumerate(g):
        coin=1<<(d-i)
        use=min(c,value//coin)
        g[i]-=use
        value-=use*coin
    return None if value else tuple(g)

def nonnegative_quad(h):
    a,b,c=h
    return a>=0 and c>=0 and (b>=0 or b*b<=4*a*c)

def closure():
    # Shadow pure-a count >= actual, equal weighted residual.
    # After M>=2 the general nondecreasing-maximum theorem applies.
    seen={((1,0),(1,0))}
    queue=list(seen)
    cases=escaped=finished=0
    while queue:
        g,h=queue.pop()
        assert 0<=g[0]<=h[0]<=1 and units(g,1)==units(h,1)
        assert all(x>=0 for x in h)
        G,H=expand(g),expand(h)
        cap=units(G,2)
        for v in product(*(range(cap//(1<<(2-i))+1) for i in range(3))):
            if units(v,2)>cap:continue
            R=tuple(a-b for a,b in zip(H,v))
            if not nonnegative_quad(R):continue
            cases+=1
            q=greedy(G,units(v,2),2)
            assert q is not None
            if not any(q):finished+=1;continue
            if q[2]>0:escaped+=1;continue
            assert R[2]==0 and min(R)>=0
            assert R[0]>=q[0] and units(R,2)==units(q,2)
            nxt=(q[:2],R[:2])
            if nxt not in seen:seen.add(nxt);queue.append(nxt)
    print("critical-zone closure",len(seen),"states",cases,"transitions",escaped,"rank-two exits",finished,"empty exits")
    for x in sorted(seen):print("state",x)

def witness():
    rows=[
        (0,0,0,0,0),(0,1,0,0,0),(0,1,1,1,0),(0,1,1,1,0),
        (0,0,1,1,0),(0,6,0,1,0),(0,0,0,1,0),(0,0,0,0,1)]
    H=(1,0,0,0,0);G=H
    expected=[(1,1,0,0,0),(1,1,1,0,0),(1,1,1,0,0),(1,1,1,0,0),
              (1,2,1,0,0),(0,0,1,0,0),(0,0,1,0,0),None]
    for k,v in enumerate(rows,1):
        assert all(x<=(comb(k,j) if j<=k else 0) for j,x in enumerate(v))
        assert H[-1]==0 and G[-1]==0
        H=tuple(x-y for x,y in zip(expand(H)[:5],v))
        G=greedy(expand(G)[:5],units(v,4),4)
        assert G==expected[k-1],(k,G)
        print(k,H,G)
    assert H==(1,-1,-2,2,1)
    # Exact coefficients of (z^2+z-1)^2 + z(1-z).
    base=(-1,1,1)
    sq=[sum(base[i]*base[k-i] for i in range(3) if 0<=k-i<3) for k in range(5)]
    sq[1]+=1;sq[2]-=1
    assert tuple(sq)==H
    # Alternative positive representation for z>=1:
    assert H==(1,-1,-2,2,1)
    for i in (0,1):
        j=1-i
        u="a"*i+"b"+"a"*j
        L="a"*i+"b"+"a"*(j+4)
        R="a"*(i+4)+"b"+"a"*j
        assert u+R==L+u and (u,R)!=(L,u)
    print("rank-four scalar sharpness and forced non-UD collision PASS")

if __name__=="__main__":
    closure()
    witness()
