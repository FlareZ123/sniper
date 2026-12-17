#!/usr/bin/env python3
"""Independent exact finite certificates; analytic graph and infinite tail in note."""
from fractions import Fraction as Q
from itertools import product
from math import comb

OLD = (Q(77,500), Q(8,25), Q(61,250), Q(97,1000))
NEW = (Q(31,200), Q(8,25), Q(49,200), Q(12,125))
OLD_W = tuple(map(Q, ('508079227/976562500', '4186868923/31250000000',
    '57792826341/3906250000000', '-207678789629289/3125000000000000',
    '-6489963257854207/48828125000000000', '-3167725097301263/19073486328125000',
    '-403015620197524339/2384185791015625000')))
NEW_W = tuple(Q(i,10**6) for i in (518888,133522,13889,-67840,-132271))


def prob_at_most_one(trials):
    """Independent two-state convolution, not the author's closed form."""
    a,b=Q(1),Q(0)
    for t in trials:
        a,b=a*(1-t),b*(1-t)+a*t
    return a+b


def vals(params,c,l,r):
    p,u,v,lam=params; s=1-p; U=v if r else u
    t=(c,l)==(2,1); z=v if t else u
    f1=lambda j: 1-s**j
    f2=lambda j: 1-prob_at_most_one([p]*j)
    if l==0:
        g=min(f2(c),U*f2(c)/f2(c-1))
    elif l==1:
        g=min(f1(c)/2,U*f1(c)/f1(c-1))
    else:
        g=min(U,f1(c)/2)
    B=prob_at_most_one([1-z]*c+[p]*l)
    H=sum(Q(c)*z*Q(comb(l,j))*p**j*s**(l-j)/(c-1+j)
          for j in range(min(l,1)+1))
    return p+s*B-g-lam*(int(r)-2*int(t)),s*(H-B)


def types(d):
    return [(c,d-c,r) for c in range(2,d+1) for r in (False,True)
            if c>d-c and (r or d-c<2)]


def certificate(params,old):
    p,u,v,lam=params; s=1-p; tail=p-u
    assert 0<v<u<Q(1,2) and 0<p<1 and lam>=0
    W=tuple(max(vals(params,*a)[0] for a in types(d)) for d in range(3,10))
    if old:
        assert W==OLD_W
        bound=W[:5]
    else:
        assert all(w<=b for w,b in zip(W,NEW_W))
        bound=NEW_W
    assert all(w<=tail for w in W[5:])
    assert all(w>=tail for w in bound[2:])
    total=sum(bound)+3*tail
    f1=lambda c:1-s**c
    f2=lambda c:1-prob_at_most_one([p]*c)
    assert f2(9)>u and f1(8)>2*u and f1(6)/2>v
    assert lam-(u-v)>s*prob_at_most_one([1-u]*6)
    q=u/s
    assert 3*q/2<1
    assert s*q**8*(u+10*(1-u))/(p*p*9)<1
    assert q**7*(s*(u+9*(1-u))+u*p)/p<1
    # All small cross degrees, including c=2,l=1, and the analytic tail base.
    corrections=[(vals(params,c,l,True)[1],c,l)
                 for c in range(2,8) for l in range(c) if c+l>=3]
    largest=max(corrections)
    assert largest[0]<=Q(5,16)
    assert s*u*Q(8,7)<Q(5,16)
    limit=Q(90 if old else 92,1000)
    assert total+Q(5,16)*limit<0
    if old:
        assert total==Q(-11063969794894781,390625000000000000)
        assert s*max(2*v,3*u/2)==Q(25803,62500)
        assert total+Q(25803,62500)*Q(68,1000)<0
    print('old' if old else 'new', 'weights', W)
    print('types',sum(len(types(d)) for d in range(3,10)), 'short-cycle types',len(corrections))
    print('max finite excess',largest,'tail upper',s*u*Q(8,7))
    print('histogram upper',total,'threshold',limit,'strict margin',total+Q(5,16)*limit)


def harris_diagnostic():
    """All monotone Boolean functions on four bits, all internal subsets.
    For L a sum of such functions the inequality is linear. Finite diagnostic
    only; the manuscript proves the arbitrary finite-product covariance lemma.
    """
    p=NEW[0]; n=4; masks=list(range(1<<n)); weights=[p**i.bit_count()*(1-p)**(n-i.bit_count()) for i in masks]
    checks=0; monotone=0
    for truth in range(1<<(1<<n)):
        f=[(truth>>i)&1 for i in masks]
        if any(f[i]>f[i|(1<<j)] for i in masks for j in range(n) if not i>>j&1): continue
        monotone+=1
        Ef=sum(w*a for w,a in zip(weights,f))
        for subset,c in product(masks,range(2,8)):
            h=[Q(1,c-1+k) if (k:=(i&subset).bit_count())<=1 else Q(0) for i in masks]
            Eh=sum(w*b for w,b in zip(weights,h))
            Efh=sum(w*a*b for w,a,b in zip(weights,f,h))
            assert Efh<=Ef*Eh
            checks+=1
    assert monotone==168
    print('Harris diagnostic',monotone,'monotone functions;',checks,'inequalities')


if __name__=='__main__':
    certificate(OLD,True)
    certificate(NEW,False)
    harris_diagnostic()
    print('PASS: independent old 68M and new 92M protected-star certificates')
