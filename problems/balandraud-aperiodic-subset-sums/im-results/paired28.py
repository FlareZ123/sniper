#!/usr/bin/env python3
"""Independent scalar checks for BGGH paired-case reductions.
All arithmetic exact; m<23 and m<28 needed after analytic tails.
Run --full to check original m<512 bound as well.
"""
from math import isqrt
import sys

def F(m):
    return 1+(m+1)**2//4

def Q(c,L):
    t,s=divmod(c,L)
    return 1+(L-s)*(F(t)-1)+s*(F(t+1)-1)

def divs(n):
    ds=set()
    for i in range(2,isqrt(n)+1):
        if n%i==0: ds.update((i,n//i))
    return sorted(ds)

def ceildiv(x,y):
    return -((-x)//y)

def small_lifts():
    rows=0; allowed=[]
    for M in range(2,100,2):
        for m in range(2,20):
            if not (M//2+1<F(m) and F(m-1)<M): continue
            for h in divs(M):
                if h%2: continue
                q=M//h
                for a in range(min(m,h-2)+1):
                    if not (F(a)<h and q*F(a)<F(m)):continue
                    rows+=1
                    c=max(0,m-a-2); z=max(c+1,Q(c,h)); B=max(F(a),h//2)
                    if z<q and h*z+(q-z)*B<F(m):allowed.append((M,m,h,a))
    assert {(h,a) for M,m,h,a in allowed}=={(2,0),(4,2)}
    assert min(m for M,m,h,a in allowed if h==4)==11
    print('cost-two',rows,len(allowed),'min4=11')

def medium(limits):
    profiles=[0,0]; rows=[0,0]; survivors=[]
    for m in range(14,max(limits)):
        f=F(m); lo=max(100,F(m-1)+1); hi=f-1+(2*m-3)//4
        for M in range(ceildiv(lo,4)*4,hi+1,4):
            D=max(1,M-f+1); v2=2*m-3-4*D
            if v2<0 or m>M-2 or M>=2*f:continue
            v=isqrt(v2); v-=(v-m)%2
            if v<0:continue
            for phase in range(2):
                if m<limits[phase]:profiles[phase]+=1
            for h in divs(M):
                if h%4:continue
                q=M//h
                for phase in range(2):
                    if m>=limits[phase]:continue
                    b=4 if phase==0 else (m+v)//4+2
                    L=3*h//4 if phase==0 else h//2
                    cap=3 if phase==0 else 2
                    for a in range(max(0,m-b-q+2),min(m,L-cap)+1):
                        if not (F(a)<h and q*F(a)<f):continue
                        rows[phase]+=1
                        x=m-a; c=max(0,x-b)
                        if phase:c=max(c,1,ceildiv(3*x-v,4)-2,ceildiv(2*x,3)-2)
                        z=max(c+1,Q(c,L))
                        if phase:
                            c1=max(ceildiv(c,2),ceildiv(x,2)-1)
                            c2=max(0,c-c1)
                            z=max(z,Q(c1,h//4)+Q(c2,h//4)-1)
                        B=max(F(a),h//2)
                        if z<q and (q-z)*(h-B)>=D and h*z+(q-z)*B<f:
                            survivors.append((phase,m,M,h,a,v,z))
    assert not survivors,survivors
    print('medium m<',limits,'profiles=',profiles,'rows=',rows,'survivors=',len(survivors))

if __name__=='__main__':
    small_lifts()
    medium((23,28))
    if '--full' in sys.argv: medium((512,512))
