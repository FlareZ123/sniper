"""Independent batched negative-Euclidean loop and exact arithmetic regressions.
No finite computation proves the asymptotic; the checks test the loop and capped moves.
"""
from math import gcd
from random import Random
import argparse


def lattice(a, b, c, batch=True):
    """a,b,c normalized positive; gcd(a,b,c)=1. Return l,w,h,y,e1,e2."""
    d=gcd(a,b); ap=a//d; bp=b//d
    assert ap>1
    l,w,h,y=ap,c*pow(bp,-1,ap)%ap,1,0
    steps=0
    while c*h < bp*w:
        q=(l+w-1)//w
        if batch and q==2:
            dx=l-w; dz=h-y
            gap=bp*w-c*h; gain=bp*dx+c*dz
            t=min(w//dx,(gap+gain-1)//gain)
            assert t>=1
            l,w,h,y=l-t*dx,w-t*dx,h+t*dz,y+t*dz
        else:
            l,w,h,y=w,q*w-l,q*h-y,h
        steps+=1
        assert 0<=w<l and 0<=y<h and l*h-w*y==ap
        assert (bp*l-c*y)%ap==0 and (c*h-bp*w)%ap==0
    e1=(bp*l-c*y)//ap;e2=(c*h-bp*w)//ap
    assert e1>0 and e2>=0
    assert l<=ap and h<=ap
    return l,w,h,y,e1,e2,steps


def actual(k):
    p2,p3,p5=2**k-1,3**k-1,5**k-1
    D=gcd(gcd(p2,p3),p5)
    return lattice(p2//D,p3//D,p5//D)


def capped(Q,l,x,v,w,e,C):
    n=v//e if w==0 else min(v//e,x//w)
    assert n*w<=x and n*e<=v
    assert x-n*w<w or v-n*e<e
    assert x-n*w+n*C+v-n*e <= max(Q+w,l+e)+n*C


def test():
    rng=Random(17017)
    trials=0
    for _ in range(10000):
        a,b,c=(rng.randint(2,500) for _ in range(3))
        D=gcd(gcd(a,b),c); a//=D;b//=D;c//=D
        if a//gcd(a,b)<=1:continue
        assert lattice(a,b,c)[:6]==lattice(a,b,c,False)[:6]
        trials+=1
    for _ in range(100000):
        Q,l,w,e,C=(rng.randint(1,10**6) for _ in range(5))
        if rng.randrange(8)==0:w=0
        capped(Q,l,rng.randrange(l+1),rng.randrange(Q+1),w,e,C)
    print(f'{trials} batched/unbatched lattice comparisons; 100000 exact capped-move checks')


def explore(start,stop):
    from time import monotonic
    t0=monotonic(); maxsteps=0; low_e=[]; largest=(0,1,0)
    for k in range(start,stop+1):
        l,w,h,y,e1,e2,steps=actual(k)
        Q=2**k
        maxsteps=max(maxsteps,steps)
        if e2<=Q:low_e.append(k)
        if l*largest[1]>largest[0]*Q:largest=(l,Q,k)
    print(f'k={start}..{stop}: max batched steps {maxsteps}; e2<=Q at {low_e}; largest l/Q at k={largest[2]}: {largest[0]/largest[1]:.12g}; elapsed {monotonic()-t0:.2f}s')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--start',type=int,default=56);parser.add_argument('--stop',type=int,default=1000)
    args=parser.parse_args();test();explore(args.start,args.stop)
