#!/usr/bin/env python3
"""Exact dual high-excess exclusion at mass 204 with plane residues >=3."""
from math import comb
from dual204_agent68 import verify_farkas

CERT = {
 ((3,1,7,0,0,0,0,9),32):(-42,0,93,88,27,-23,12,0,0,0,13,0,0,0,0,-9,7,-11,0,-5,10),
 ((5,0,7,0,0,0,1,7),33):(-95,28,88,-34,-3,15,0,-5,-2,0,-1,-11,2,0,-7,0,2,2,7,-3,1),
 ((9,2,6,0,1,0,0,1),38):(-1948,569,1062,1755,0,0,363,0,0,0,0,-78,-30,0,0,0,0,0,0,0,0,-154,0,0,6,0,-13,-27),
 ((9,3,5,0,0,0,0,4),36):(15,-96,303,75,39,-74,67,-65,-5,-14,54,-54,-11,6,-39,-32,24,-1,-6,-6,25),
 ((9,4,6,0,0,0,0,0),39):(-31,9,18,28,6,0,0,0,0,0,0,-1,0,-3,0),
 ((11,2,5,0,0,0,1,2),37):(-2,1,-2,9,0,3,-2,1,3,-2,0,-1,1,16,-9,0,-2,3,5,13,2,-2,0,2,-1,3,-1,1),
 ((12,0,6,0,0,0,0,4),36):(-27,0,77,25,-17,9,-25,-10,10,48,19,-19,8,-8,8),
 ((12,1,7,0,0,0,0,0),39):(-2,-2,15,7,-1,3,-6,-3,1,0,7,-3,4,-2,1),
 ((14,1,5,1,0,0,0,0),39):(-23,7,14,20,0,5,0,0,0,0,-1,0,-3,-3,-1,0,-1,-1,0,0,0),
 ((15,0,5,0,0,1,0,1),38):(-82,30,110,0,1,6,0,-17,-11,-2,3,-3,70,12,-12,0,18,-15,0,-5,4),
 ((24,0,0,0,1,0,0,3),37):(0,0,0,0,-5,0,0,0,2,0,0,-6,0,0,2),
 ((24,2,0,0,0,0,0,2),38):(-128,54,104,-30,28,-7,0,4,-4,0,9,-9,-2,2,-2),
 ((26,1,0,0,0,0,1,0),39):(-170,49,93,0,37,0,0,-15,-4,0,-24,-3,0,-1,-4),
}

def histograms(e,jmax):
    W=216+17*e
    Ebase=1596-136*e
    Emax=Ebase+17*jmax
    def rec(i,w,E,h):
        if i==9:
            if w%9==0 and (E-Ebase)%34==0:
                yield h,w//9,E
            return
        c=i*(9-i)
        for n in range(min(w//i,(Emax-E)//c)+1):
            yield from rec(i+1,w-i*n,E+c*n,h+(n,))
    yield from rec(1,W,0,())

def point_ok(h,F,E,e,jmax):
    d=(E-(1596-136*e))//17
    return any(J-d>=0 and (J==0 or sum(h)+F+(J-d)//2>=46+e)
               for J in range(0,jmax+1,2))

NS=tuple(2*(12-i)%17 for i in range(1,9))
TS=tuple((i+9*n-12)//17 for i,n in enumerate(NS,1))

def star_ok(h,F,E,e):
    I=sum(h)
    if I>=18 and sum(a for a,n in zip(h,NS) if (35-I)*n<=F)>=18:
        return True
    V=e*(e-1)+(1596-136*e-E)//17
    T=12+18*e
    Cmin=0 if I>=27 else max(1,34-I)
    cap=[a*(F//n) for a,n in zip(h,NS)]
    for C in range(Cmin,min(comb(F,2)//21,T//3,V//6)+1):
        L=max(0,2*(307-C)-18*I)
        if L>sum(cap): continue
        def lb(cost):
            todo,s=L,0
            for i in sorted(range(8),key=lambda j:cost[j]):
                z=min(todo,cap[i]);s+=z*cost[i];todo-=z
            assert todo==0
            return s
        if lb([t*(t-1) for t in TS])+6*C>V:continue
        if lb(TS)+3*C>T:continue
        if lb([comb(n,2) for n in NS])+21*C>comb(F,2):continue
        return True
    return False

def run(e,jmax,expected):
    total=point=0;surv=set()
    for h,F,E in histograms(e,jmax):
        total+=1
        if not point_ok(h,F,E,e,jmax):continue
        point+=1
        if star_ok(h,F,E,e):surv.add((h,F))
    print(e,jmax,total,point,len(surv))
    assert (total,point,len(surv))==expected
    if (e,jmax)==(10,0):
        assert surv==set(CERT)
        for h,F in sorted(surv):
            print(h,F,verify_farkas(h,F,CERT[h,F]))
    else: assert not surv

if __name__=='__main__':
    run(13,12,(2,0,0))
    run(12,12,(1141,50,0))
    run(11,0,(72,72,0))
    run(10,0,(8539,8539,13))
    print('dual residue >=3 PASS')
