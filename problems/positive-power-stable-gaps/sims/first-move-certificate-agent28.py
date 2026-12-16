#!/usr/bin/env python3
"""Integer-only conditional first-move certificates for positive-power stabilization."""
from math import gcd,isqrt,prod
from itertools import product
import sys

def ceil(n,d):return -(-n//d)
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def lattice(a,b,c):
    assert a>=2 and gcd(a,b)==1
    l,w,h,y=a,c*pow(b,-1,a)%a,1,0
    while c*h<b*w:
        q=ceil(l,w)
        if q==2:
            dl,dh=l-w,h-y
            n=max(1,min(ceil(b*w-c*h,b*dl+c*dh),(w-1)//dl))
            l,w,y,h=l-n*dl,w-n*dl,y+n*dh,h+n*dh
        else:l,w,y,h=w,q*w-l,h,q*h-y
    assert 0<=w<l and 0<=y<h and l*h-w*y==a
    assert b*l>c*y and c*h>=b*w
    assert (b*l-c*y)%a==0 and (c*h-b*w)%a==0
    return l,w,h,y

def max_digit(T,M):
    q,v=divmod(T,M);cand=[(q+v,T)]
    if q:cand.append((q+M-2,q*M-1))
    best=max(x[0] for x in cand)
    return best,[t for v,t in cand if v==best]

def certify(k):
    P=lambda b:b**k-1
    Q=2**k;M=Q+1;B=3**k;D=gcd(gcd(P(2),P(3)),P(5))
    a,b,c=[P(j)//D for j in (2,3,5)];d=gcd(a,b);ap,bp=a//d,b//d
    assert gcd(d,c)==1 and P(4)//D==M*a and P(6)//D==b+a*B
    l,w,h,y=lattice(ap,bp,c)
    e1=(bp*l-c*y)//ap;e2=(c*h-bp*w)//ap
    assert e1>0 and e2>0
    W=(d-1)*c+max((l-1)*b+(h-y-1)*d*c,(l-w-1)*b+(h-1)*d*c)
    C=d-1+max(l-1+d*(h-y-1),l-w-1+d*(h-1))
    piv=[];Wout=Cout=0;current=D;p=7
    def quotient(s):
        for p,f,prev,new,mod in reversed(piv):
            assert s%new==0
            j=(s//new)*pow((P(p)//new)%f,-1,f)%f
            s-=j*P(p);assert s%prev==0
        assert s%D==0
        return s//D
    while True:
        if not prime(p):p+=1;continue
        v=P(p)
        if current==1 and v>=Wout+D*W:break
        new=gcd(current,v);f=current//new
        if f>1:
            assert quotient(f*v)>=W,('carry',p)
            mod=f
            while True:
                g=gcd(current//mod,mod)
                if g==1:break
                mod*=g
            assert mod//gcd(mod,v)==f
            piv.append((p,f,current,new,mod))
            Wout+=(f-1)*v;Cout+=f-1;current=new
        else:assert quotient(v)>=W,('redundancy',p)
        p+=1;assert p<=max(100,4*k+10)
    assert current==1 and prod(f for _,f,_,_,_ in piv)==D
    nb=7
    while P(nb)%D:nb+=1
    assert P(nb)//D>W
    # Seed: use j copies of the everywhere-feasible positive lattice vector.
    H=e1+e2;K=l-w+d*(h-y);goal=(16*k)**k
    target=ceil(goal+Wout+D-1,D)
    ascent=10*k*(2*k).bit_length()
    bridge_cost=0;bestseed=None
    for j in range(1,13):
        q0,v0=divmod(j*H,M)
        if not v0:continue
        T0=ceil(j*H,M)*M;T1=ceil(T0+ceil(W+c,a)+1,M)*M-1
        L=W+a*T0;R=a*T1;assert R-L+1>=c
        seed=C+T1//M+max(v0-1,min(M-1,M-1-v0+j*K-q0))
        width=R-L+1;cost=0;base=5
        while width<target:
            assert P(base)%D==0
            shift=P(base)//D;assert shift<=width
            if base==5:nxt=6
            elif base&(base-1)==0:nxt=3*base//2
            else:nxt=4*base//3
            assert nxt>base and P(nxt)%D==0
            n=max(0,ceil(min(target,P(nxt)//D)-width,shift))
            width+=n*shift;cost+=n;base=nxt
        assert D*(L+width-1)-(Wout+D*L)+1>=goal
        tail=seed+cost+max(ascent,6*k*k+10*k)+Cout
        candidate=(tail,T0,T1,j,cost)
        if bestseed is None or candidate<bestseed:bestseed=candidate
        if tail<Q+Cout:bestseed=candidate;break
    assert bestseed is not None
    tail,T0,T1,j,bridge_cost=bestseed
    def first(x,z):
        moves=[(H,K)]
        if z>=y:moves.append((e1,l-d*y))
        if x>=w:moves.append((e2,d*h-w))
        if x>=1:moves.append((B,0))
        return min(moves)
    xs=sorted({0,l,w,l-w,min(1,l)});ys=sorted({0,h,y,h-y})
    best=-1;post=-1;args=[];cells=0
    for xe,ze in product(xs[1:],ys[1:]):
        x,z=xe-1,ze-1
        if x>=l-w and z>=h-y:continue
        cells+=1;E,J=first(x,z);N=d-1+x+d*z
        F,ts=max_digit(min(E-1,T1),M);value=N+F
        if value>best:best=value;args=[]
        if value==best:
            for t in ts:args.append((x,z,t))
        if E<=T1:
            q0,v0=divmod(E,M)
            cap=min(M-1,M-1-v0+J-q0)
            if v0:cap=max(cap,v0-1)
            post=max(post,N+T1//M+cap)
    G=best+Cout
    assert post<best,('post',post,best)
    assert tail<G,('tail',tail,G)
    # Each candidate must attain the upper bound in the full monoid, not just
    # in the canonical low-generator representation.
    stars=[];reps=[]
    for x,z,t in args:
        u=(d-1)*c+x*b+d*z*c+a*t;s=Wout+D*u;rem=s
        outside=[]
        for p,f,prev,new,mod in reversed(piv):
            assert rem<f*P(p),('pivot multiplicity',p)
            lo,hi=0,1<<ceil((rem+1).bit_length(),k)
            while hi-lo>1:
                mid=(lo+hi)//2
                if mid**k<=rem+1:lo=mid
                else:hi=mid
            assert p<=lo
            for b0 in range(2,lo+1):
                if b0!=p:assert pow(b0,k,mod)==1%mod,('competing base',p,b0)
            assert (rem-(f-1)*P(p))%mod==0 and rem>=(f-1)*P(p)
            rem-=(f-1)*P(p);outside.append((p,f-1))
        assert rem==D*u and rem<P(nb)
        assert t<first(x,z)[0]
        q,r=divmod(t,M);rep=(r,x,q,d-1+d*z,0)
        assert sum(n*P(b0) for b0,n in zip((2,3,4,5,6),rep))==rem
        assert sum(rep)+sum(n for _,n in outside)==G
        assert sum(n*P(b0) for b0,n in outside)+rem==s
        stars.append(s);reps.append(rep)
    assert len(set(stars))==len(stars)
    return dict(k=k,g=G,count=len(stars),stars=stars,reps=reps,D=D,pivots=piv,
                cells=cells,seedj=j,post=post+Cout,tail=tail,bridge=bridge_cost,
                l=l,w=w,h=h,y=y,e1=e1,e2=e2,T0=T0,T1=T1)

if __name__=='__main__':
    if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)
    start=int(sys.argv[1]) if len(sys.argv)>1 else 56
    stop=int(sys.argv[2]) if len(sys.argv)>2 else 1000
    passed=failed=ties=0
    for k in range(start,stop+1):
        try:
            r=certify(k);passed+=1;ties+=r['count']!=1
            print(k,r['g'],r['count'],r['stars'][0],r['post'],r['tail'],r['cells'],r['seedj'],flush=True)
        except (AssertionError,ValueError) as e:
            failed+=1;print('SKIP',k,str(e),file=sys.stderr,flush=True)
    print('passed',passed,'failed',failed,'nonunique',ties,file=sys.stderr)
    if failed:sys.exit(1)
