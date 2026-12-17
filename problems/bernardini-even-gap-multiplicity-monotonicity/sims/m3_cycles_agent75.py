#!/usr/bin/env python3
"""Exact directed cycle cover for multiplicity-three relative ideals."""
import argparse
MOVES={(1,0),(0,-1),(-1,1)}
def translate(cycles,x,y):
    return [[(a+x,b+y) for a,b in c] for c in cycles]
def reverse_translate(cycles,x,y):
    return [[(x-a,y-b) for a,b in reversed(c)] for c in cycles]
def trapezoid(L):
    assert L>=3
    if L==3:
        return [[(0,1),(0,0),(1,0),(2,0),(1,1),(0,2)]]
    middle=[(1,1)]
    for y in range(2,L-2):
        middle.extend([(0,y),(1,y)])
    middle.extend((2,y) for y in range(L-3,-1,-1))
    return [[(0,1),(0,0),(1,0)],[(0,L-1),(0,L-2),(1,L-2)],middle]
RECT2=[[(0,1),(0,0),(1,0)],[(1,1),(0,2),(1,2)]]
RECT4=[[(0,1),(0,0),(1,0)],[(1,1),(0,2),(1,2),(2,2),(3,2),(3,1),(3,0),(2,1),(2,0)]]
LEFT4=[[(1,0),(0,1),(1,1)],[(0,3),(0,2),(1,2)],[(2,2),(1,3),(2,3),(3,3),(3,2),(3,1)],[(2,1),(2,0),(3,0)]]
RIGHT3=[[(0,1),(0,0),(1,0)],[(1,1),(0,2),(1,2)],[(2,1),(2,0),(3,0)]]
BASE3=[[(0,2),(0,1),(1,1),(1,0),(2,0),(3,0),(2,1),(3,1),(2,2),(1,3),(1,2),(0,3)]]
def central(B,l,h):
    assert 0<=l<3 and 0<=h<3 and l!=h
    if l>h:
        return reverse_translate(central(B,h,l),l+h,B)
    if (l,h)==(0,1):
        assert B%3==1
        return [c for y in range(0,B-1,3) for c in translate(RECT2,0,y)]+translate([[(0,1),(0,0),(1,0)]],0,B-1)
    if (l,h)==(0,2):
        return trapezoid(B+1)
    assert (l,h)==(1,2) and B%3==0 and B>=3
    if B==3:return BASE3
    return LEFT4+[c for y in range(4,B-2,3) for c in translate(RECT4,0,y)]+translate(RIGHT3,0,B-2)
def cycles(B,K):
    assert B<=K<=2*B and K%3
    s=K-B;t=2*B-K;l=s%3;h=t%3
    assert l!=h
    out=[]
    for x in range(0,s-l,3):
        out+=reverse_translate(trapezoid(B-s+x+3),x+2,B)
    for x in range(s+h+1,B+1,3):
        out+=translate(trapezoid(K-x+1),x,0)
    out+=translate(central(B,l,h),s-l,0)
    return out
def verify(B,K):
    V={(x,y) for x in range(B+1) for y in range(max(0,K-x-B),min(B,K-x)+1)}
    D={}
    for c in cycles(B,K):
        assert len(c)>=3 and len(c)%3==0
        for v,w in zip(c,c[-1:]+c[:-1]):
            assert v not in D and (v[0]-w[0],v[1]-w[1]) in MOVES,(B,K,v,w)
            D[v]=w
    assert set(D)==V==set(D.values()),(B,K,len(D),len(V))
    return D
def lift(a,b,q,u):
    x,y=u;z0=x-b-1;z1=y-b-1
    assert (q-2*z0-z1)%3==0
    t=(q-2*z0-z1)//3
    return (t,t+z0,t+z0+z1)
def valid(a,b,v,odd=False):
    x,y,z=v
    ok=(y-x<=a and z-y<=a and x-z<=a+1 and z-x<=b and x-y<=b+1 and y-z<=b+1)
    return ok and (not odd or min(v)>=0 and 2*x>=a and x+y>=b and y+z+1>=a and 2*z+1>=b)
def literal(a,b,q):
    return {(x,y,q-x-y) for x in range(q+1) for y in range(q-x+1) if valid(a,b,(x,y,q-x-y),True)}
def replay(N,M):
    shapes=vertices=fibers=edges=0
    for B in range(1,N+1):
        for K in range(B,2*B+1):
            if K%3==0:continue
            D=verify(B,K);shapes+=1;vertices+=len(D)
    for a in range(1,M+1):
        for b in range(1,M+1):
            if b>2*a or a>2*b+1:continue
            D=verify(a+b+1,3*b+2)
            for q in range(2*(a+b)+2):
                A=set();image=set()
                for u,v in D.items():
                    if (q-2*(u[0]-b-1)-(u[1]-b-1))%3:continue
                    w=lift(a,b,q,u);ww=lift(a,b,q+1,v)
                    assert valid(a,b,w) and valid(a,b,ww)
                    assert sorted(yy-xx for xx,yy in zip(w,ww))==[0,0,1]
                    edges+=1
                    if valid(a,b,w,True):
                        A.add(w);assert valid(a,b,ww,True) and ww not in image;image.add(ww)
                assert A==literal(a,b,q) and image<=literal(a,b,q+1)
                fibers+=1
    print(f'PASS {shapes} hexagons {vertices} vertices; {fibers} literal fibers {edges} relative edges')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--hex',type=int,default=80);p.add_argument('--kunz',type=int,default=15);args=p.parse_args();replay(args.hex,args.kunz)
