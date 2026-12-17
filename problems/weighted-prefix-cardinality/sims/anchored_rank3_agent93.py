"""Exact local regression tests for the rank-three anchor construction.

The scalar histories need not come from UD codes. This tests payment and
comparison invariants, not the inherited A59 norm/pressure or a complete
formalization. No third-party dependencies.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb, isqrt
from random import Random

rng = Random(9320261215)
unit = [Q(1, 2**j) for j in range(256)]

def mass(g, b=0):
    return sum((n*unit[j] for j,n in g.items() if j>=b), Q(0))

def low(g,b):
    return sum((n*unit[j] for j,n in g.items() if j<b), Q(0))

def clean(g):
    assert all(n>=0 for n in g.values())
    return +g

def interval(g):
    return not g or set(g)==set(range(min(g),max(g)+1))

def expand(g):
    z=Counter(g)
    for j,n in g.items():
        z[j+1]+=n
    return clean(z)

def signed(a,h,v):
    assert a in (0,1) and v>=0
    assert h>=0 or (a==1 and h*h<=4*v)
    return Q(a)+Q(h,2)+Q(v,4)

def pre_invariant(g,a,h,v):
    R=signed(a,h,v)
    assert mass(g)==R
    assert interval(g) and 0 not in g
    if R:
        assert max(g)>=2 and R>=Q(1,4)
        assert max(h,0)<=2*R and v<=36*R
        assert low(g,3)>=Q(1,4)
        assert low(g,4)>=Q(max(h,0),8)
        assert low(g,5)>=Q(v,64)
        assert R<=24*low(g,5)
    return R

def first_exchange(d,v):
    g=clean(Counter({1:max(2-d,0),2:v-2*max(0,d-2)}))
    pre_invariant(g,1,-d,v)
    return g

def pre_step(g,old,new):
    a,h,v=old
    aa,hh,vv=new
    assert aa<=a and hh<=h+a and vv<=v+h
    R0=pre_invariant(g,*old)
    R1=signed(*new)
    x=expand(g)
    w=mass(x)-R1
    assert w>=0 and (w*8).denominator==1
    high_only=mass(x,9)>=w
    initial=w
    for j in range(max(x),2,-1):
        need=w/unit[j]
        assert need.denominator==1
        take=min(x[j],int(need))
        x[j]-=take
        w-=take*unit[j]
        if w==0:
            break
    if w:
        assert mass(x,3)==0 and (w*4).denominator==1
        S=int(R1*4)
        assert Q(S,4)==R1
        n1,n2=x[1],x[2]
        t=min(n2,S)
        t-= (t-S)%2
        assert 0<=t<=n2 and 0<=S-t<=2*n1
        if R1:
            assert t>=1
        x[2]=t
        x[1]=(S-t)//2
    x=clean(x)
    assert mass(expand(g))-mass(x)==initial
    for b in range(3,max(max(g)+2,6)):
        assert low(x,b)==min(R1,low(g,b)+low(g,b-1)/2)
    if not high_only and x:
        assert max(x)<=8
    pre_invariant(x,*new)
    return x,high_only

def trajectory(states):
    a,h,v=states[0]
    assert a==1 and h<0
    g=first_exchange(-h,v)
    run=0
    largest=max(g,default=0)
    for old,new in zip(states,states[1:]):
        if not g:
            break
        largest=max(largest,max(g)+1)
        g,high=pre_step(g,old,new)
        run=run+1 if high else 0
        assert run<100 and largest<=108
    return largest

def scalar_fixture(E):
    # A21's non-UD histogram: four rank-one words at A=3, one at A=0.
    # Its first overload is at depth 4, while first defect is E.
    u1=[]; u2=[]; tot=0
    for s in range(E):
        h=s+1-(1+4*(s>=3))
        u1.append(h)
        tot+=h
        u2.append(tot)
    return [(1,u1[k-1],u2[k-2]) for k in range(4,E+1)]

def random_history():
    d=rng.randint(1,25)
    v=(d*d+3)//4+rng.randint(1,1000)
    states=[(1,-d,v)]
    for _ in range(rng.randint(10,300)):
        a,h,v=states[-1]
        vmax=v+h
        if vmax<0:
            break
        amin=-isqrt(4*vmax) if a else 0
        hmax=h+a
        if amin>hmax:
            break
        # Bias towards long growth, but also repeated sharp overloads.
        hh=hmax if rng.random()<0.8 else rng.randint(amin,hmax)
        aa=a
        if hh>=0 and rng.random()<0.01:
            aa=0
        vmin=(hh*hh+3)//4 if hh<0 else 0
        vv=vmax if rng.random()<0.8 else rng.randint(vmin,vmax)
        if not signed(aa,hh,vv):
            break
        states.append((aa,hh,vv))
    return states

def greedy(g,w):
    g=Counter(g)
    paid=Counter()
    for j in sorted(g):
        n=min(g[j],int(w/unit[j]))
        paid[j]=n
        w-=n*unit[j]
    assert w==0
    return clean(paid)

def bundle_select(g,target_rank,n):
    """Carry-before-native order: the first bundles exhaust each high tail first."""
    assert n>=0 and n*unit[target_rank]<=mass(g)
    if n==0:
        return Counter()
    assert min(g)>=target_rank
    groups=[]
    for j in range(max(g),target_rank-1,-1):
        groups += [(j,)]*g[j]
        if j>target_rank:
            groups=[groups[i]+groups[i+1] for i in range(0,len(groups)-1,2)]
    assert len(groups)>=n
    paid=Counter(j for grp in groups[:n] for j in grp)
    assert mass(paid)==n*unit[target_rank]
    for b in range(target_rank,max(g)+2):
        assert mass(paid,b)>=min(n,int(mass(g,b)/unit[target_rank]))*unit[target_rank]
    return paid

def anchor_step(old,anchors,w,b0,T):
    x=expand(old)
    assert all(n<=old[j] for j,n in anchors.items())
    assert max(anchors)<b0 and mass(anchors)>=16
    protected=Counter(anchors)
    for j in range(min(x)+1,max(x)):
        if not protected[j]:
            protected[j]=1
    assert mass(protected)<=18
    available=clean(x-protected)
    assert interval(available) and max(available)==max(x)>=3
    assert all(protected[j]<=x[j] for j in protected)
    assert mass(x)-w>=48 and (w*8).denominator==1
    high=clean(Counter({j:n for j,n in available.items() if j>=T}))
    high_only=mass(high)>=w
    if high_only:
        paid=bundle_select(high,3,int(w*8))
    else:
        r=w-int(w)
        paid=greedy(available,r)
        avail2=clean(available-paid)
        paid+=bundle_select(avail2,0,int(w))
    assert mass(paid)==w and all(n<=available[j] for j,n in paid.items())
    out=clean(x-paid)
    assert interval(out)
    assert all(n<=out[j] for j,n in anchors.items())
    if not high_only:
        assert mass(out,T)<=5
        out=clean(Counter({j:n for j,n in out.items() if j<T}))
    assert interval(out) and max(out)>=2
    for b in range(b0,T+1):
        lo=low(old,b)+low(old,b-1)/2
        assert low(out,b)>=min(mass(out),lo)-3
        if high_only:
            assert low(out,b)==lo
    return high_only,out

def random_anchor_cases():
    high=mixed=0
    for _ in range(420):
        b0=rng.randint(3,5); T=b0+6
        M=rng.randint(2,T+3)
        old=Counter({j:rng.randint(1,250) for j in range(1,M+1)})
        old[1]+=180; old[2]+=20
        # One rank-two anchor and enough rank-one anchors for mass 16..17.
        anchors=Counter({1:32,2:1})
        x=expand(old)
        hi=mass(x,T)
        cap=int((mass(x)-48)*8)
        assert cap>=0
        if rng.random()<0.35:
            # Even after protecting one per high rank, this fits high stock.
            w=Q(rng.randint(0,max(0,int((hi-1)*8))),8)
        else:
            w=Q(rng.randint(0,cap),8)
        if w*8>cap:
            w=Q(cap,8)
        yes,out=anchor_step(old,anchors,w,b0,T)
        high+=yes; mixed+=not yes
    return high,mixed

def arithmetic_checks():
    # Bound (5), induction (10), and the reset-length arithmetic.
    assert comb(100,4)==3921225
    assert Q(comb(100,4),24*16)>5201
    for d in range(1,200):
        for v in [(d*d+3)//4,(d*d+3)//4+1,(d*d+3)//4+123]:
            R=signed(1,-d,v)
            if R:
                g=first_exchange(d,v)
                assert mass(g)==R
    # Pure arithmetic check of the abstract two-tail induction for arbitrary
    # nonnegative h,v satisfying the chosen cap bounds.
    Hc=16; Vc=64
    alpha=min(Q(1,8),Q(1,2*Hc))
    beta=min(alpha/4,Q(1,2*Vc))
    A=16
    for _ in range(10000):
        R=Q(rng.randint(48,100000))
        h=rng.randint(0,int(Hc*R))
        v=rng.randint(0,int(Vc*R))
        hh=rng.randint(0,h+1)
        vv=rng.randint(0,v+h)
        Rp=max(Q(48),Q(hh,Hc),Q(vv,Vc))
        assert min(Rp,alpha*h+A/2)-3>=alpha*hh
        assert min(Rp,beta*v+max(Q(A),alpha*h)/2)-3>=beta*vv

def main():
    arithmetic_checks()
    fixtures=[4,5,20,100,1000,10000]
    peaks=[trajectory(scalar_fixture(e)) for e in fixtures]
    steps=0; peak=max(peaks)
    for _ in range(800):
        hist=random_history()
        steps+=len(hist)-1
        peak=max(peak,trajectory(hist))
    high,mixed=random_anchor_cases()
    assert high>0 and mixed>0
    print("PASS scalar delayed-defect fixtures:",list(zip(fixtures,peaks)))
    print("PASS random quadratic steps:",steps,"max expanded rank",peak)
    print("PASS protected-anchor payments:",high,"high-only,",mixed,"mixed")
    print("PASS exact rational bounds and lower-tail induction; not full formal verification")

if __name__=="__main__":
    main()
