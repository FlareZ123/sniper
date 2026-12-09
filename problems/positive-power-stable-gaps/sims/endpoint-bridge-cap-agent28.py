#!/usr/bin/env python3
# Exact global bridge and independent lower-witness enumeration.
from math import gcd,isqrt,prod
import sys

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def ceil(n,d):return (n+d-1)//d

def apery_cap(a,b,c):
    # Negative Euclidean reduction of a two-dimensional residue lattice.
    l,w,h,y=a,c*pow(b,-1,a)%a,1,0
    while c*h < b*w:
        q=ceil(l,w)
        if q==2:
            dw,dh=l-w,h-y
            n=min(ceil(b*w-c*h,b*dw+c*dh),(w-1)//dw)
            n=max(1,n)
            l,w,y,h=l-n*dw,w-n*dw,y+n*dh,h+n*dh
        else:l,w,y,h=w,q*w-l,h,q*h-y
    assert 0<=w<l and 0<=y<h and l*h-w*y==a
    assert b*l>c*y and c*h>=b*w
    assert (b*l-c*y)%a==0 and (c*h-b*w)%a==0
    return h-1

def check(row):
    k,D,d,J,Y,Z,cuts,events,N,M,count,arg,arg2,L,R,seed=[row[x] for x in ('k','D','d','J','Y','Z','cuts','events','N','max','count','arg','arg2','L','R','seed')]
    P=lambda b:b**k-1
    Q,B,m=2**k,3**k,2**k+1
    ps=[]
    for p in range(7,k+2):
        if prime(p) and k%(p-1)==0:
            f=p;z=k
            while z%p==0:z//=p;f*=p
            ps.append((p,f))
    pivot=(k==35 and D==71)
    assert (pivot and not ps) or D==prod(f for p,f in ps)
    assert all(P(z)%D==0 for z in (2,3,4,5,6))
    a,b,c,p6=[P(z)//D for z in (2,3,5,6)]
    assert d==gcd(a,b) and gcd(d,c)==1
    ap,bp=a//d,b//d
    assert p6==b+a*B and P(4)//D==m*a
    assert J*bp//m+J*bp%m<=J*ap
    wmax=(d-1)*c+(ap-1)*b
    config=row.get('config',1)
    assert config>=0
    T0=ceil(B,m*config)*m if config else 0
    shift=p6 if config==1 else c
    T=ceil(T0+ceil(wmax+shift,a)+1,m)*m-1
    assert (L,R,N)==(wmax+a*T0,a*T,wmax+a*T)
    N0=(ap-1)*b+a*T
    assert Z==N0//(a*B) and Z<ap
    fullY=N0//(d*c)
    assert row.get('fullY',fullY)==fullY and Y<=fullY
    if Y<fullY:
        assert Y>=apery_cap(ap,bp,c)
    nb=7
    while P(nb)%D:nb+=1
    assert N<P(nb)//D
    assert all(f*P(p)//D>wmax for p,f in ps)
    assert P(nb)//D>wmax
    # Thus <a,b,c> is the full normalized core; all later eligible bases redundant for membership.
    W=sum((f-1)*P(p) for p,f in ps);J0=sum(f-1 for p,f in ps)
    if pivot:
        assert gcd(P(7),D)==1 and P(7)>wmax
        W=70*P(7);J0=70
        assert P(11)>W+D*wmax
    assert R-L+1>=shift
    goal=(16*k)**k
    target=ceil(goal+W+D-1,D)
    w=R-L+1;cost=0;base=6 if config==1 else 5
    while w<target:
        assert P(base)%D==0
        p=P(base)//D;assert p<=w
        nxt=base+1
        while P(nxt)%D:nxt+=1
        need=min(target,P(nxt)//D);j=max(0,ceil(need-w,p))
        w+=j*p;cost+=j;base=nxt
    A=W+D*L;Rext=L+w-1
    assert D*Rext-A+1>=goal
    h=0
    while 2*k*k**h<=(446*k**6+1)*(k-1)**h:h+=1
    bound=J0+seed+cost+max(h,6*k*k+10*k)
    assert bound<M+J0,(k,bound,M+J0)
    def low_length(s):
        if s%D:return 10**100,None
        s//=D
        assert s<P(nb)//D,(k,'higher base in lower branch',s,nb)
        best=10**100;rep=None
        for y in range(s//c+1):
            v=s-y*c
            if v%d:continue
            t0=v//d*pow(bp,-1,ap)%ap
            for t in range(t0,v//b+1,ap):
                for z in range(min(t,(v-t*b)//(a*B))+1):
                    u=v-t*b-z*a*B
                    assert u>=0 and u%a==0
                    q,r=divmod(u//a,m);vlen=y+t+q+r
                    if vlen<best:best=vlen;rep=(r,t-z,q,y,z)
        return best,rep
    def lower(s):
        branches=[(s,0,[])]
        if pivot:
            assert s<P(8) and s<71*P(7) and s>=70*P(7)
            assert (s-70*P(7))%D==0 and s-70*P(7)<P(7)
            branches=[(s-70*P(7),70,[(7,70)])]
        for p,f in reversed(ps):
            nxt=[]
            for rem,cnt,rep in branches:
                assert rem<P(2*p),(k,'larger multiple of forced base fits',p)
                for j in range((-rem)%f,rem//P(p)+1,f):nxt.append((rem-j*P(p),cnt+j,rep+[(p,j)]))
            branches=nxt
        best=10**100;reps=None
        for rem,cnt,rep in branches:
            val,rr=low_length(rem)
            if val+cnt<best:best=val+cnt;reps=(rep,rr)
        return best,reps,len(branches)
    sstar=W+D*arg
    val,rep,branches=lower(sstar)
    assert val==M+J0,(k,val,M+J0)
    if count!=1:
        assert arg2>=0 and arg2!=arg
        val2,rep2,branches2=lower(W+D*arg2)
        assert val2==M+J0
        print('MULTIPLE EXTREMAL WITNESSES',k,sstar,W+D*arg2)
    print(k,'g',M+J0,'count',count,'star',sstar,'strict tail',bound,'extensions',cost,'h',h,'witness',rep,'branches',branches,flush=True)

for file in sys.argv[1:]:
    for l in open(file):
        if l.startswith('k='):
            row={k:int(v) for k,v in (p.split('=') for p in l.split())}
            check(row)
