#!/usr/bin/env python3
"""Exact order and tangent-cone criterion for strict 3D KW semigroups."""
from collections import defaultdict, Counter
from math import gcd
from random import Random
import argparse


def normalized(p,q,r1,r2):
    z,r2=divmod(r2,p)
    return r1+q*z,r2


def generators(p,q,r1,r2,s,extras):
    a,v,w=s*p,s*q,r1*p+r2*q
    return [a,v,w]+[-A*a+B*v+C*w for A,B,C in extras]


def height(b,c,r1,r2,extras):
    return max([0]+[A for A,B,C in extras if b>=B and c>=C]+[A-r1 for A,B,C in extras if b>=B+r2])


def minimal_extras(p,q,r1,r2,s,extras):
    extras=list(dict.fromkeys(extras))
    while True:
        drop=next((i for i,(A,B,C) in enumerate(extras) if height(B,C,r1,r2,extras[:i]+extras[i+1:])>=A),None)
        if drop is None:return extras
        del extras[drop]


def a_patterns(p,q,r1,r2,s,extras,b,c):
    """All nondominated (f,g) candidates, as in the proof."""
    r1,r2=normalized(p,q,r1,r2)
    a,v,w=s*p,s*q,r1*p+r2*q
    assert a<w
    alpha=s-r1-r2; beta=q-p
    P=p//gcd(p,r2)
    out=[]
    for i,(A,B,C) in enumerate([(0,0,0)]+extras):
        start=int(c<C)
        for k in range(start,start+(1 if alpha<=0 else P)):
            l=max(0,(B+r2*k-b+p-1)//p)
            f=A-r1*k-q*l
            g=int(i>0)+A-B-C+alpha*k-beta*l
            out.append((f,g))
    return out


def compact_a_patterns(r1,r2,s,extras,b,c):
    assert s<=r1+r2
    alpha=s-r1-r2
    out=[(0,0)]
    for A,B,C in extras:
        g=A+1-B-C
        if b>=B and c>=C:out.append((A,g))
        elif b>=B+r2 and c<C:out.append((A-r1,g+alpha))
    return out


def cm_pairs(pairs):
    f=max(f for f,g in pairs)
    return max(g for h,g in pairs if h==f)==max(g for f,g in pairs)


def compact_cm(p,q,r1,r2,s,extras):
    r1,r2=normalized(p,q,r1,r2)
    assert s*p<r1*p+r2*q
    if s>r1+r2:return False
    bs={0}|{B for A,B,C in extras}|{B+r2 for A,B,C in extras if B+r2<p}
    cs={0}|{C for A,B,C in extras}
    return all(cm_pairs(compact_a_patterns(r1,r2,s,extras,b,c)) for b in bs for c in cs)


def profiles(p,q,r1,r2,s,extras):
    """For each residue r mod multiplicity e, return (cost,score) candidates.
    Then ord(r+u*e)=u+max(score for cost<=u). Empty means not in H.
    """
    r1,r2=normalized(p,q,r1,r2)
    gs=generators(p,q,r1,r2,s,extras); a,v,w=gs[:3];e=min(a,w)
    out=defaultdict(list)
    if e==a:
        for b in range(p):
            for c in range(s):
                base=b*v+c*w;r=base%a;u0=base//a
                for f,g in a_patterns(p,q,r1,r2,s,extras,b,c):
                    out[r].append((u0-f,b+c+g-u0))
    else:
        A=w//gcd(w,a)
        for i,h in enumerate([0]+gs[3:]):
            for b in range(p):
                for u in range(A):
                    val=u*a+b*v+h;r=val%w;k=val//w
                    out[r].append((k,u+b+int(i>0)-k))
    assert len(out)==e and all(k>=0 for ps in out.values() for k,g in ps)
    return e,out


def breaks(pairs):
    best=None
    for k in sorted({k for k,g in pairs}):
        g=max(g for h,g in pairs if h<=k)
        if best is None or g>best:
            yield k,g
            best=g


def hilbert_numerator(out):
    # Each interval [k,l) gives z^(k+g)*(1-z^(l-k))/(1-z).
    num=Counter()
    for ps in out.values():
        bs=list(breaks(ps))
        for i,(k,g) in enumerate(bs):
            num[k+g]+=1
            if i+1<len(bs):num[bs[i+1][0]+g]-=1
    return {d:v for d,v in num.items() if v}


def order_literal(gs,limit):
    dp=[-1]*(limit+1);dp[0]=0
    for j in range(1,limit+1):
        dp[j]=max([dp[j-g]+1 for g in gs if g<=j and dp[j-g]>=0]+[-1])
    return dp


def test(p,q,r1,r2,s,extras):
    extras=minimal_extras(p,q,r1,r2,s,extras)
    gs=generators(p,q,r1,r2,s,extras)
    e,ps=profiles(p,q,r1,r2,s,extras)
    cm=all(len(list(breaks(x)))==1 for x in ps.values())
    if e==gs[0]:assert cm==compact_cm(p,q,r1,r2,s,extras)
    # All profile thresholds and an additional three multiplicity steps.
    limit=max(r+e*max(k for k,g in x) for r,x in ps.items())+3*e
    dp=order_literal(gs,limit)
    for j,actual in enumerate(dp):
        r,u=j%e,j//e
        got=max([u+g for k,g in ps[r] if k<=u]+[-1])
        assert got==actual,(gs,j,got,actual,ps[r])
    H=Counter(d for d in dp if d>=0)
    hnum=hilbert_numerator(ps)
    for d in range(max(hnum)+3):
        assert H[d]==sum(v for k,v in hnum.items() if k<=d),(gs,d,H[d],hnum)
    # Direct torsion from multiplication by the smallest generator.
    assert cm==all(dp[j+e]==x+1 for j,x in enumerate(dp[:-e]) if x>=0)
    return e==gs[0],cm,len(extras),limit


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=800);args=ap.parse_args()
    rng=Random(110);stats=Counter();N=0
    for _ in range(args.trials):
        p=rng.randrange(3,15);q=rng.randrange(p+1,25)
        if gcd(p,q)>1:continue
        r1=rng.randrange(1,6);r2=rng.randrange(1,p*2);s=rng.randrange(2,13)
        if gcd(s,r1*p+r2*q)>1:continue
        corners=[(rng.randrange(1,(q+1)//2),rng.randrange(p//2+1,p),rng.randrange(1,s)) for _ in range(rng.randrange(0,7))]
        a,cm,m,lim=test(p,q,r1,r2,s,corners);stats[(a,cm)]+=1;N+=lim+1
    print('PASS',sum(stats.values()),'profiles',N,'literal weight orders',dict(stats))
    for dat in [(5,7,2,1,3,[(1,4,2)]),(9,11,2,1,4,[(2,6,1),(4,7,2),(2,5,2)]),(5,17,1,1,3,[(7,3,1)]),(5,17,1,1,2,[(7,3,1)])]:
        p,q,r1,r2,s,ex=dat
        if gcd(s,r1*p+r2*q)>1:continue
        print(dat,test(*dat))

if __name__=='__main__':main()
