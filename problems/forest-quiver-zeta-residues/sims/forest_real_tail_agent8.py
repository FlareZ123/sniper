#!/usr/bin/env python3
"""Scalar and exact geometric-tail identities for the rank-two real obstruction."""
from fractions import Fraction as F
from random import Random
from itertools import product


def geom_cdf(us,h):
    # P(L+1+sum independent geometric(1-1/u) <= h)
    L=len(us)
    if h<=L:return F(0)
    N=h-L-1
    p=[F(1)]+[F(0)]*N
    for u in us:
        v=1/u
        a=[]; z=F(0)
        for k in range(N+1):
            z=p[k]+v*z
            a.append(z*(1-v))
        p=a
    return sum(p)


def alpha(us):
    vs=[F(1)]+list(us)
    a=[]
    for i,v in enumerate(vs):
        z=F(1)
        for j,w in enumerate(vs):
            if i!=j:z/=1-w/v
        a.append(z)
    return [v/a[0] for v in a]


def cdf_expansion(us,h):
    return sum(a/u**h for a,u in zip(alpha(us),[F(1)]+list(us)))


def K(uslist,lam):
    rows=[list(zip(alpha(us),[F(1)]+list(us))) for us in uslist]
    result=F(0)
    for t in product(*rows):
        a,u=F(1),F(1)
        for aa,uu in t:a*=aa;u*=uu
        result+=a/(1-lam*u)
    return result


def tests():
    assert F(19,15)**3>2 and F(26,15)**9>128
    assert F(13,5)**3>16 and F(11,5)**9>1024
    assert F(6,5)**6>2
    assert F(4,3)*F(32,7)*F(8,3)<17
    assert 1-F(8,13)*F(6,11)>F(13,20)
    assert F(228,5)*3>119
    rng=Random(8120716); cdf=tail=kernel=0
    for _ in range(500):
        l=rng.choice([1,2]); us=sorted({F(2)+F(rng.randrange(1,51),100) for i in range(l)},reverse=True)
        for h in range(1,12):
            f=geom_cdf(us,h)
            assert f==cdf_expansion(us,h)
            assert 0<=f<=1
            if len(us)==2 and h>=2:assert 1-f>=us[-1]**(2-h)
            cdf+=1
    for _ in range(500):
        ss=[F(rng.randrange(101),100) for i in range(rng.randrange(2,8))]
        v=F(1)
        for s in ss:v*=1-s
        U=1-v;Q=sum(ss)-U
        assert Q>=min(ss[0],ss[1])*U/2
        assert Q>=sum(ss)-1
        tail+=1
    for _ in range(300):
        us=sorted({F(2)+F(rng.randrange(1,51),100) for i in range(rng.choice([1,2]))},reverse=True)
        lam=rng.choice([F(1,4),F(11,20),F(5,4)])
        a=F(1,1-lam)
        for u in us:a*=F(1-u,1-lam*u)
        assert K([us],lam)==a
        kernel+=1
    print('PASS',cdf,'exact CDF comparisons,',tail,'pair-tail inequalities,',kernel,'single-kernel identities')

if __name__=='__main__':tests()

# Independent literal F_2 transfer, retaining all incoming/outgoing selections.
def series(shift,nums,dens,cut):
    if shift>cut:return 0
    assert shift>=0
    z=1<<shift;cap=(1<<(cut+1))-1
    for a in nums:z^=z<<a;z&=cap
    for a in dens:
        assert a>0
        while a<=cut:
            z^=z<<a;z&=cap;a*=2
    return z


def binary_transfer(A,d,b,eps,arms):
    M=3*A; bs=[b,d-2*b,d-b+eps]; aa=[A,d,d];cut=3*d
    outrows=[]
    for w,l in arms:
        row=[(0,0,[],[])]
        if w==0:row.append((M+l,M+l,[],[]))
        else:
            row.append((M+w+l,M+2*w+l,[M+l],[w]))
            row.append((M+l,M+l,[M+w+l],[w]))
        outrows.append(row)
    ans=0
    for j in range(8):
        for ii in product(*outrows):
            exponent=-2*M; shift=A+d-2*M;num=[M-A,M-d];den=[A+b]
            for i in range(3):
                if j>>i&1:
                    exponent+=M+bs[i];shift+=M-aa[i];num.append(aa[i]+bs[i]);den.append(M-aa[i])
            for e,v,n,de in ii:
                exponent+=e;shift+=v;num+=n;den+=de
            assert exponent!=0
            if exponent<0:shift-=exponent;exponent=-exponent
            den.append(exponent)
            if shift<=cut:ans^=series(shift,num,den,cut)
    return ans


def target_series(A,d,b,eps,arms):
    cut=2*d
    z=series(eps,[d-b],[d+eps],cut)
    if A==3*d:
        z^=series(d+2*b,[],[],cut)
        z^=series(d+b-eps,[],[],cut)
        z^=series(d,[],[2*d-3*b+eps],cut)
    for w,l in arms:
        z^=series(l,[],[b+l],cut)
        if w:z^=series(w+l,[],[b+l,b+w+l],cut)
    return z<<d


def binary_checks():
    rng=Random(8120727);count=0
    for _ in range(500):
        d=rng.choice([3,9,27,81]);A=d*rng.choice([3,9,27]);b=rng.randrange(1,(d+1)//2);eps=rng.randrange(1,2*b)
        remain=2*A-4*d+2*b-eps-1
        arms=[]
        for _ in range(rng.randrange(1,5)):
            if remain<1:break
            l=rng.randrange(1,min(remain,2*d)+1);remain-=l
            w=rng.randrange(0,min(remain,3*d)+1);remain-=w
            arms.append((w,l))
        assert binary_transfer(A,d,b,eps,arms)==target_series(A,d,b,eps,arms),(A,d,b,eps,arms)
        count+=1
    print('PASS',count,'literal binary transfer / degree-2d identity comparisons')

if __name__=='__main__':binary_checks()
