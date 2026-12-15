#!/usr/bin/env python3
"""Exact scalar and coarse-path regression checks. Not a prime-window census."""
from fractions import Fraction as Q
from math import isqrt
from random import Random
from functools import lru_cache


def mod5_check():
    corridor=0
    for t in range(5,22,2):
        n=2**t
        for s in (-1,1):
            v0=n+s
            divisors=set()
            for k in range(1,isqrt(v0)+1):
                if v0%k==0: divisors.update((k,v0//k))
            for U in divisors:
                J=v0//U
                vlo=(49*U+10*n-1)//(10*n)
                vhi=51*U//(10*n)
                for V in range(max(1,vlo),vhi+1):
                    F=n*V-U
                    assert 39*U<=10*F<=41*U
                    assert J*V==5
                    assert J==1 and V==5
                    assert all((2**u+1)%V for u in range(1,256,2))
                    corridor+=1
    return corridor


def is_dyadic_ratio(a,b):
    r=abs(a/b)
    return (r.numerator & (r.numerator-1)==0 and
            r.denominator & (r.denominator-1)==0)


def quadratic_check():
    vals=[Q(s,k) for k in range(1,13) for s in (-1,1)]
    offsets=[i for i in range(-10,11,2) if i]
    count=reflections=dyadic=0
    for y in offsets:
        for z in offsets:
            D=100*(max(abs(y),abs(z))+1)**2
            for r in vals:
                for s in vals:
                    c,cp=r*y,s*z
                    d=(cp-c)/D
                    A,Ap=d-D,d+D
                    gy=c+A*y+y*y
                    gz=cp+Ap*z+z*z
                    I=z*gy+y*gz
                    assert I==z*c+y*cp+y*z*(2*d+y+z)
                    assert abs(I)<min(abs(gy),abs(gz))
                    if is_dyadic_ratio(gy,gz):
                        dyadic+=1
                        # Scale both by a positive rational into pure powers;
                        # the smaller signed magnitude divides the other.
                        assert I==0
                    if I==0:
                        assert y+z==0 and c==cp and gy==gz
                        reflections+=1
                    count+=1
    return count,reflections,dyadic


def cubic_check():
    rng=Random(9206144)
    cases=strong_checks=0
    for _ in range(2000):
        d=rng.randrange(2,32)
        offsets=[i for i in range(-d,d+1) if i]
        y,z=rng.sample(offsets,2)
        u,v=rng.sample(offsets,2)
        D=1000*(d+1)**2
        c=Q(rng.choice((-1,1))*y*z*(z-y),rng.randrange(1,25))
        cp=Q(rng.choice((-1,1))*u*v*(v-u),rng.randrange(1,25))
        B=Q(rng.randrange(-100,101)*D,rng.randrange(1,15))
        A=D*D-B*D+(cp-c)/D
        Ap=A+2*B*D-3*D*D
        Bp=B-3*D
        S=abs(B)+D
        assert max(abs(A),abs(Ap))*8>=S*D
        for C,T,U,Y,Z in ((c,A,B,y,z),(cp,Ap,Bp,u,v)):
            gy=C+T*Y+U*Y*Y-Y**3
            gz=C+T*Z+U*Z*Z-Z**3
            I=Z*gy-Y*gz
            assert I==(Z-Y)*(C-Y*Z*U+Y*Z*(Y+Z))
            if 8*abs(T)>=S*D:
                assert abs(gy)*16>=S*D*abs(Y)
                assert abs(gz)*16>=S*D*abs(Z)
                assert abs(I)<min(abs(gy),abs(gz))
                if is_dyadic_ratio(gy,gz):
                    assert I==0
                    assert U==Y+Z+C/Q(Y*Z)
                    assert abs(U)<=4*d
                strong_checks+=1
        cases+=1
    return cases,strong_checks


LABEL=(2,4,1,3,0,2)
CAP=(1,2,1,2,1)


def path_check(full_group=False):
    seen=set()
    max_open=max_closed=0
    witness_open=witness_closed=None
    def go(start,cur,fw,bw,walk,A,B):
        nonlocal max_open,max_closed,witness_open,witness_closed
        key=(start,cur,fw,bw,A,B) if full_group else (start,cur,fw,bw)
        if key in seen:return
        seen.add(key)
        n=sum(fw)+sum(bw)
        assert n==len(walk)-1
        for t in range(5):
            assert fw[t]-bw[t]==int(cur>t)-int(start>t)
            assert min(fw[t],bw[t])<=CAP[t]
        assert n<=19
        if n>max_open:max_open,witness_open=n,walk
        if cur==start:
            assert n<=14
            if n>max_closed:max_closed,witness_closed=n,walk
        for nxt in (cur-1,cur+1):
            if not 0<=nxt<=5:continue
            t=min(cur,nxt)
            f=list(fw);b=list(bw)
            (f if nxt>cur else b)[t]+=1
            if min(f[t],b[t])>CAP[t]:continue
            aa=list(A);bb=list(B)
            (aa if t%2==0 else bb)[LABEL[nxt]]+=1
            if full_group and (sum(x>=2 for x in aa)>1 or sum(x>=3 for x in bb)>1):continue
            if len(walk)>=2:
                assert (LABEL[cur]-LABEL[walk[-2]])*(LABEL[nxt]-LABEL[cur])<0
            assert abs(LABEL[nxt]-LABEL[cur])==(2 if t%2==0 else 3)
            go(start,nxt,tuple(f),tuple(b),walk+(nxt,),tuple(aa),tuple(bb))
    for i in range(6):go(i,i,(0,)*5,(0,)*5,(i,),(0,)*5,(0,)*5)
    return len(seen),max_open,max_closed,witness_open,witness_closed


def main():
    print('mod5 finite corridors:',mod5_check())
    print('quadratic cases, exact reflections, dyadic ratios:',quadratic_check())
    print('cubic cases, strong derivative checks:',cubic_check())
    print('path state count, max edges open, max edges closed, witnesses:',path_check())
    print('path with global rich group constraint:',path_check(True))

if __name__=='__main__':main()
