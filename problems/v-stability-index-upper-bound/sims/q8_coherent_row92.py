#!/usr/bin/env python3
"""Independent exact enumeration of A92's Q=8 necessary profiles.
Uses coherent row tests directly (no cheap deletion/addition prefilters).
Not a census of actual monomial ideals; the analytic bridge is in the proof.
"""
from collections import Counter
from math import gcd
Q = 8

def ceil(n,d): return -((-n)//d)
def opts(Q):
    return [(w,z) for w in range(1,Q) for z in range(Q)
            if 2*w<Q and (z+1)%gcd(w,Q)==0 and (z+w)%Q+2*w<Q]
def multisets(options,rem,i=0):
    if rem==0:
        yield ()
        return
    for j in range(i,len(options)):
        w,z=options[j]
        if w<=rem:
            for rest in multisets(options,rem-w,j): yield ((w,z),)+rest

def profiles(Q):
    O=opts(Q)
    for a in range(1,Q,2):
        for b in range(a,Q,2):
            if 2*b>=Q: continue
            mass=Q-(a+b)//2
            for hj in range(1,mass):
                for ell in range(1,min(Q//3,mass-hj)+1):
                    for rest in multisets(O,mass-hj-ell):
                        p=((hj,(-2*hj-1)%Q),(ell,Q-1))+rest
                        if sum((z+2*w)//Q for w,z in p)==2: yield a,b,p

def caps(t,p): return sum(ceil(t*w-z,Q) for w,z in p)
def hit(t,p,i): return (p[i][1]-t*p[i][0])%Q==Q-1

def axisH(a,b,p):
    H=Q-1
    if H-caps(H,p)-(a-1)//2-(b-1)//2!=2: return False
    return all(t==H or t-caps(t,p)-(a-1)//2-ceil((t-H)*a,2*Q)
               -(b-1)//2-ceil((t-H)*b,2*Q)<2 for t in range(2*Q-2))

def rowZ(a,b,p,za,zb):
    for t in range(2*Q-2):
        delta=t-caps(t,p)+caps(0,p)-ceil(t*a-za,2*Q)-ceil(t*b-zb,2*Q)
        if delta>0 or (delta==0 and (hit(t,p,0) or (t>0 and hit(t,p,1)))): return False
    return True

def rowHit(a,b,p,t,y,high):
    upper=Q-1 if high else 2*Q-3
    for tt in range(upper+1):
        l=tt-t
        delta=l-caps(tt,p)+caps(t,p)-(l*a)//(2*Q)-ceil(l*b-y,2*Q)
        if delta>0 or (delta==0 and (tt==0 or hit(tt,p,0) or hit(tt,p,1))): return False
    return True

def hitOptions(a,b,p,z):
    out=[]
    for t in range(1,2*Q-2):
        for high in (False,True):
            if high and t>=Q: continue
            if a>1 and not any(Q+z-a*t+2*l*Q<(2*Q if high else Q)
                               and Q+z+1-a*t+2*l*Q>(Q if high else 0)
                               for l in range(-2,2*Q+2)): continue
            for y in range(2*Q):
                if not rowHit(a,b,p,t,y,high): continue
                if high and t+Q<=2*Q-3 and not rowHit(a,b,p,t+Q,y,False): continue
                if not high and t>=Q and not rowHit(a,b,p,t-Q,y,True): continue
                out.append((t,high,y))
    return out
def params(P):
    for c in range(13,P//4+1,2):
        if 4*c>=P: continue
        for r in range(2,(P-1)//8+1):
            for h in range(1,P//8+1):
                x=(11*P-8*c*(r+h)-1)%(16*P)+1
                y=(-8*c*h-1)%(16*P)+1
                if 8*c-P<x<=3*P-8*c and y<=3*P: yield P,c,r,h,x,y

def main():
    C=Counter()
    for a,b,p in profiles(Q):
        C['profiles']+=1
        if not axisH(a,b,p): continue
        C['axisH']+=1
        for za in range(Q-2*a):
            for zb in range(Q-2*b):
                if not rowZ(a,b,p,za,zb): continue
                C['axisZ']+=1
                A=hitOptions(a,b,p,za); B=hitOptions(b,a,p,zb)
                if not A or not B: continue
                C['survivors']+=1
                assert (a,b)==(1,3) and za<=2 and zb==0 and caps(3,p)==1
                assert all((t==3 and not hi and y<=6) or (t==3 and hi and y==0)
                           or (t==11 and not hi and y==0) for t,hi,y in A)
                assert all(((t==3 and hi) or (t==11 and not hi)) and y<=2 for t,hi,y in B)
    assert C==Counter(profiles=540,axisH=371,axisZ=4767,survivors=57),C
    assert not [x for P in range(8,65) for x in params(P)]
    assert list(params(65))==[(65,15,6,8,75,80)]
    print(dict(C));print('PASS: survivor shape, no parameters P=8..64; first necessary survivor',list(params(65)))
if __name__=='__main__': main()
