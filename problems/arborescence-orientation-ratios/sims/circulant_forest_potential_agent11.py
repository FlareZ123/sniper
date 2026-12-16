"""Standalone exact certificate: delta >= rho^L for every admissible interval.

No LP or numerical libraries. rho^3-3*rho^2+2*rho-1=0, rho>2.
Rows encode (a+b*rho+c*rho^2)/d; assign indexes sorted reachable states.
"""
from fractions import Fraction as F
from collections import Counter,deque

CERT={
"0":{"weights":[[1,0,0,1]],"assign":"0"},
"1":{"weights":[[1,0,0,1],[-1,1,0,4],[0,0,0,1],[2,-3,1,1],[0,-2,1,2],[-1,3,-1,2],[1,-5,2,1],[-2,1,0,1]],"assign":"012320422205622072220722207222"},
"2":{"weights":[[1,0,0,1],[0,-2,1,2],[0,0,0,1],[1,-6,3,6],[1,0,0,3],[1,-2,1,2],[-1,3,-1,1],[2,-3,1,1],[0,-2,1,1],[-2,1,0,1],[-6,5,-1,1],[-4,0,1,3],[2,-3,1,3],[4,-6,2,1],[-5,7,-2,1],[3,-1,0,1],[-4,2,0,1]],"assign":"01232420125222222220678222220925222097a22209211222222209252222222209822222222209bc2220de2222220925222222220982222222220982222222220de2222220fg222222"},
"3":{"weights":[[1,0,0,1],[0,0,0,1],[0,-2,1,1],[1,-2,1,2],[-2,1,0,1],[0,-2,1,2],[-1,3,-1,1],[2,-5,2,3],[-6,6,-1,3],[9,-15,5,3],[-6,12,-4,3],[1,2,-1,1],[-1,-4,2,1],[2,-3,1,1],[-1,3,-1,2],[3,-1,0,1],[-4,2,0,1],[5,-1,0,3],[-5,0,1,1],[-4,2,0,3],[-3,6,-2,1],[5,-2,0,1],[-3,-1,1,1],[4,-6,2,1],[-5,7,-2,1],[5,-4,1,2],[-7,6,-1,2],[-5,0,1,2]],"assign":"00121310141121042105210412110561211211040789a16112110421110bc211141104210d4611211421040d42e61111210fg11hfij111g10fg2d4kb411c110fgd2l4d11441104211104d21114110421110d461121111211411040d40bm1611211111102611h24j111610262d4k4411d110nod2db44d11411141102611hd26j1111121610262dd4b44111c11b110no2dk4d4114110p0qdbrd12161"}}

CROSS=((-3,0),(-2,0),(-2,1),(-1,0),(-1,1),(-1,2))
END=(0,1,3)
R=-1
INITIAL=(R,R,R)
ZERO=(F(0),F(0),F(0));ONE=(F(1),F(0),F(0))
LO=F(2324717957244745,10**15); HI=F(2324717957244747,10**15)

def poly(x):return x**3-3*x*x+2*x-1
assert 2<LO<HI and poly(LO)<0<poly(HI)

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,k):return tuple(k*x for x in a)
def mulrho(a):return (a[2],a[0]-2*a[2],a[1]+3*a[2])
def sign(a):
    if a==ZERO:return 0
    low=a[0]+a[1]*(LO if a[1]>=0 else HI)+a[2]*(LO**2 if a[2]>=0 else HI**2)
    high=a[0]+a[1]*(HI if a[1]>=0 else LO)+a[2]*(HI**2 if a[2]>=0 else LO**2)
    if low>0:return 1
    if high<0:return -1
    raise AssertionError(('unresolved sign',a,low,high))

def transitions(s):
    bits={e:(s>>j)&1 for j,e in enumerate(CROSS)}
    h=sum(bits[CROSS[j]] for j in END)
    back=tuple(CROSS[j][0] for j in END if not bits[CROSS[j]])
    for mask in range(8):
        if mask.bit_count()!=h:continue
        future=tuple(j for j in (1,2,3) if mask>>(j-1)&1)
        fresh=bits|{(0,j):int(j in future) for j in (1,2,3)}
        t=sum(fresh[(a+1,b+1)]<<j for j,(a,b) in enumerate(CROSS))
        assert s.bit_count()==t.bit_count()
        yield t,back+future

def forest_step(x,out):
    for p in out:
        sink=x[p+3] if p<0 else p
        if sink==0:continue
        y=tuple(sink if q==0 else q for q in x[1:])+(sink,)
        y=tuple(R if q==R else q-1 for q in y)
        assert all(q in (R,0,1,2) for q in y)
        yield y

def build(flux):
    starts=[(s,INITIAL) for s in range(64) if s.bit_count()==flux]
    states=set(starts);q=deque(starts)
    while q:
        s,x=q.popleft()
        for t,out in transitions(s):
            for y in forest_step(x,out):
                z=t,y
                if z not in states:states.add(z);q.append(z)
    edges=[]
    for s,x in sorted(states):
        for t,out in transitions(s):
            edges.append(((s,x),Counter((t,y) for y in forest_step(x,out))))
    return sorted(states),edges,starts

def main():
    for flux in range(4):
        states,edges,starts=build(flux)
        data=CERT[str(flux)]
        assert len(data['assign'])==len(states)
        w={}
        for z,c in zip(states,data['assign']):
            a,b,c,d=data['weights'][int(c,36)]
            assert d>0
            w[z]=F(a,d),F(b,d),F(c,d)
            assert sign(w[z])>=0 and sign(add(ONE,scale(w[z],-1)))>=0
        assert all(w[z]==ONE for z in starts)
        tight=0
        for z,succ in edges:
            lhs=ZERO
            for u,c in succ.items():lhs=add(lhs,scale(w[u],c))
            diff=add(lhs,scale(mulrho(w[z]),-1))
            q=sign(diff);assert q>=0,(flux,z,succ,diff)
            tight+=q==0
        assert (len(states),len(edges),tight)==[(1,1,0),(30,60,30),(148,388,239),(310,886,750)][flux]
        print(flux,len(states),len(edges),tight,'PASS')

if __name__=='__main__':main()
