"""Exact small-profile check for the asymptotic 57 coefficient theorem.
All values are four times the normalized cut/slack; standard library only.
"""
from itertools import combinations

def slot_cost(p,h,k):
    assert h in (0,2) and 0<=k<=12
    base=sum(14*x-2*x*x for x in p)+32*h-4*h*h
    slots=sorted(12-4*h-2*(a+b) for a,b in combinations(p,2) for _ in range(2))
    return base+sum(slots[:k])

def check():
    corners=[]
    for h in (0,2):
        for j in range(4):
            p=[4]*j+[0]*(4-j)
            n=sum(p)+h
            cap=min(12,15-n)
            if cap<0:continue
            exp=min(slot_cost(p,h,k)-4*(n+k) for k in range(cap+1))
            mass=min(slot_cost(p,h,k)-24*h for k in range(cap+1))
            assert min(exp,mass)>=0
            corners.append((h,j,exp,mass))
    partial=[]
    for j in range(4):
        for x in (1,2,3):
            p=[4]*j+[x]+[0]*(3-j)
            row=[]
            for h in (0,2):
                k=15-h-sum(p)
                val=slot_cost(p,h,k)-60 if 0<=k<=12 else None
                assert val is None or val>=0
                row.append(val)
            partial.append((j,x,*row))
    hub=[]
    for j in (1,2,3):
        p=[4]*j+[0]*(4-j)
        q=7-2*j
        pair_cost=sorted(16-4*(a+b) for a,b in combinations(p,2))
        val=24*j+28+sum(pair_cost[:q])-60
        assert val>=0
        hub.append((j,val))
    assert hub==[(1,24),(2,0),(3,24)]
    for sigma in (0,4):
        assert 12-2*sigma>=4
    for sigma in (4,8):
        assert -4+2*sigma>=4
    print('corner minima (h, #full P, expansion, mass):',corners)
    print('partial P (full others, partial size, h=0, h=2):',partial)
    print('half hub minima:',hub)
    return corners,partial,hub

if __name__=='__main__':check()
