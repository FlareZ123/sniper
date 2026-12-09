"""Exact CRT group input and final rational arithmetic, Agent56.
Usage is documented in the corresponding mathematical report. Standard library.
"""
from math import lcm,prod,isqrt
from heapq import heappop,heappush
from fractions import Fraction as F
from dense_crt_ladder_agent56 import primes
import sys
R0=8119220889445
L0=lcm(*range(1,104))
C0=F(L0,R0)

def data(B):
    L=lcm(*range(1,B+1));xs=list(range(2,B+1));gs=[]
    for p in primes(B):
        if p*p<=B:continue
        js=list(range(1,B//p+1));d=lcm(*js)
        if d>B:continue
        c=L//(p*d);assert L%(p*d)==0 and c%p
        ds=[10**100]*p;ds[0]=0;heap=[(0,0)]
        while heap:
            h,a=heappop(heap)
            if h!=ds[a]:continue
            for j in js:
                x=d//j;b=(a+x)%p
                if h+x<ds[b]:ds[b]=h+x;heappush(heap,(h+x,b))
        assert all(0<=v<p*d for v in ds)
        gs.append((p,d,c,pow(c,-1,p),ds))
    P=prod(g[0] for g in gs);D=L//P
    smooth=[x for x in xs if all(x%g[0] for g in gs)]
    assert all(D%x==0 for x in smooth)
    assert all(d==1 or d in smooth for p,d,c,i,h in gs)
    return L,P,D,gs,smooth

def make(B,upper=None):
    L,P,D,gs,smooth=data(B);gs.sort(key=lambda g:(F(sum(g[4]),g[0]**2*g[1]),g[0]),reverse=True)
    with open(f'mitm56_{B}.txt','w') as f:
        print(len(gs),R0*(L//L0)-1 if upper is None else upper,file=f)
        for p,d,c,inv,h in gs:
            print(p,d,*(h[(-r*inv)%p] for r in range(p)),file=f)
    print('B',B,'D',D,'smooth count',len(smooth),flush=True)

def finish(B,rs,cap=None):
    L,P,D,gs,smooth=data(B);candidates=[];cap=R0*(L//L0) if cap is None else cap
    assert all(0<r<cap for r in rs)
    for r in sorted(set(rs)|{cap}):
        T=L-r-sum(c*h[(-r*inv)%p] for p,d,c,inv,h in gs)
        if T<0:continue
        assert T%P==0 and 0<=T//P<D
        candidates.append((r,T//P))
    print('B',B,'exact positive remainder candidates',candidates,flush=True)
    with open(f'mitm56_finish_{B}.txt','w') as f:
        print(D,len(smooth),len(candidates),file=f);print(*(D//x for x in smooth),file=f)
        for r,t in candidates:print(r,t,file=f)

def witnesses():
    C1=F(281021828102219985977796647226379200,571)
    W=[(7,1),(17,1),(31,2),(32,1),(36,1),(37,3),(47,1),(49,1),(50,1),(53,1),(57,2),(59,1),(61,4),(64,1),(67,1),(69,1),(73,5),(74,1),(83,1),(89,7),(91,1),(92,1),(97,3),(101,1),(103,9),(104,1),(110,1),(111,1)]
    assert max(x for x,m in W)==111 and sum(m for x,m in W)==55
    assert sum((F(m,x) for x,m in W),F(0))==1-1/C1 and C1>2*C0
    for b,d1,d2 in [(104,101,52440),(105,8549,43992),(106,101,52440),(107,634583,4987304)]:
        z=b/C0;q,p=z.numerator,z.denominator
        assert d1+d2==q and p%d1==p%d2==0
    C2=F(lcm(*range(1,108)),324288501173140)
    assert C2==F(6678761944584576789489073832692234651243440,27907788397)
    for b,d1,d2 in [(108,26797255017,1110533380),(109,115047609701,2926901325572)]:
        z=b/C2;q,p=z.numerator,z.denominator
        assert d1+d2==q and p%d1==p%d2==0
    C3=F(1237265804266773916927171439960703607513809600,314970860837)
    V=[(29,3),(49,3),(51,1),(58,1),(59,2),(61,2),(62,1),(64,1),(65,1),(67,2),(69,1),(71,2),(73,2),(74,1),(75,1),(77,2),(79,1),(82,1),(83,11),(87,2),(89,2),(90,1),(91,1),(93,1),(94,1),(95,1),(97,3),(101,2),(103,6),(107,5),(108,1),(109,12)]
    C4=F(5645596421902818512536935786428590618200,404597)
    Z=[(25,1),(31,1),(43,3),(47,5),(49,1),(54,1),(61,7),(63,1),(66,1),(67,4),(69,1),(71,7),(73,7),(74,1),(79,2),(82,1),(83,1),(86,1),(89,2),(93,2),(94,1),(95,2),(97,2),(98,1),(103,5),(104,1),(115,1),(116,1),(118,1),(119,2),(122,1),(124,1)]
    for c,w,B,J in [(C3,V,109,77),(C4,Z,124,69)]:
        assert max(x for x,m in w)==B and sum(m for x,m in w)==J
        assert sum((F(m,x) for x,m in w),F(0))==1-1/c
    from math import gcd
    q,p=(113/C3).numerator,(113/C3).denominator
    v,u,w=35606253385900,35606253379725,35606252231088
    a,d=v-u,v-w;g=gcd(a,d)
    assert p%v==p%u==p%w==0 and gcd(g,q)==1
    assert g*((a//g-1)*(d//g-1)+q-1)<=v
    assert C4>2*C3
    print('C108',C2,'witnesses',C1,C3,C4,'new bound',C3/124,float(C3/124))

if __name__=='__main__':
    if sys.argv[1]=='make':
        for B in map(int,sys.argv[2:]):make(B)
    elif sys.argv[1]=='make-cap':make(int(sys.argv[2]),int(sys.argv[3]))
    elif sys.argv[1]=='finish':
        B=int(sys.argv[2]);finish(B,[int(l) for l in sys.stdin if l.strip()],int(sys.argv[3]) if len(sys.argv)>3 else None)
    elif sys.argv[1]=='witnesses':witnesses()
    else:raise SystemExit('make B... | make-cap B U | finish B [CAP] < survivors | witnesses')
