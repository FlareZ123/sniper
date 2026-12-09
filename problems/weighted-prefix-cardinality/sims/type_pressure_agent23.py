"""Exact rational diagnostics for bias-adapted rank tags, not an exhaustive proof."""
from fractions import Fraction as F
from itertools import combinations, islice
from collections import Counter
from math import comb
from random import Random

NU = F(1,16)
GAMMA = F(1,128)
assert (1+GAMMA)**16 <= F(8,7)

def interval(B,nu=NU):
    assert B>=1 and nu>0
    C=(1+(1/nu).__ceil__()).bit_length()
    k=B.bit_length()-1
    weight=lambda j:F(1,2**(j+(nu*j).__ceil__()+C))
    w=weight(k)
    l=sum((2**j*weight(j) for j in range(k)),F(0))+(B-2**k)*w
    return l,l+w

def cylinder(p,l,r):
    """Refine the cylinder containing the midpoint to width <= (r-l)/2."""
    a,b=F(0),F(1);m=(l+r)/2;word=''
    while b-a>(r-l)/2:
        t=a+(b-a)*p
        if m<t:
            b=t;word+='a'
        else:
            a=t;word+='b'
    assert l<=a<b<=r and b-a>=min(p,1-p)*(r-l)/2
    return word,a,b

def band_ref(j,gamma=GAMMA):
    return F(7,8)/(1+gamma)**j

def adapted_header(B,j,nu=NU):
    q=band_ref(j)
    v,_,_=cylinder(1-q,*interval(B,nu))
    return 'a'*j+'b'+v

def prefix_free(xs):
    s=sorted(xs)
    return all(not y.startswith(x) for x,y in zip(s,s[1:]))

def bases(rank):
    a=0
    while True:
        n=a+rank
        for pos in combinations(range(n-1),rank-1):
            pos=set(pos)
            yield ''.join('b' if i in pos or i==n-1 else 'a' for i in range(n))
        a+=1

def pack_rank(words, prefix, split):
    if not words:return []
    b=words[0].count('b');c=b+split-prefix.count('b')
    assert all(w.count('b')==b for w in words)
    if c<1:return None
    stream=bases(c);out=[]
    for w in sorted(words,key=len):
        a=w.count('a')-split-prefix.count('a')
        if a<0:return None
        for _ in range(2**split):
            v=next(stream)
            if v.count('a')>a:return None
            out.append(prefix+v+'a'*(a-v.count('a')))
    return out

def profile(words):
    d=Counter()
    for w in words:d[len(w)]+=2**w.count('a')
    return d

def main():
    hs=[];checked=0
    for j in [0,1,16,64,128,256]:
        q0=band_ref(j);q=q0/(1+GAMMA)
        for b in range(1,65):
            l,r=interval(b);v,a,z=cylinder(1-q0,l,r)
            mu0=z-a
            assert mu0==(1-q0)**v.count('a')*q0**v.count('b')
            assert mu0>=q0*(r-l)/16
            mu=(1-q)**v.count('a')*q**v.count('b')
            assert mu**16>=mu0**17
            hs.append('a'*j+'b'+v);checked+=1
    assert prefix_free(hs)
    rng=Random(423023);success=0
    for _ in range(500):
        b=rng.randrange(10,30);j=rng.randrange(3)
        h=rng.choice(['ab','ba']);v=adapted_header(b,j);prefix=h+v
        split=h.count('b');c=b+split-prefix.count('b')
        words=['a'*rng.randrange(10,65)+'b'*b for _ in range(rng.randrange(1,8))]
        demand=0;ok=c>=1
        for w in sorted(words,key=len):
            demand+=2**split;a=w.count('a')-split-prefix.count('a')
            ok &= (a>=0 and c>=1 and demand<=comb(a+c,c))
        res=pack_rank(words,prefix,split)
        assert (res is not None)==bool(ok)
        if res is not None:
            assert prefix_free(res) and profile(res)==profile(words)
            success+=1
    for j in range(1,9):
        hs=list(islice(bases(j),2048));assert prefix_free(hs)
        for b,v in enumerate(hs,1):
            assert v.count('a')**j<=(2*j)**j*b
    hs=list(islice(bases(3),40));packed=[];source=[]
    for b in range(1,41):
        w=['a'*(200+b)+'b'*b];h='bb';v=h+hs[b-1]
        res=pack_rank(w,v,h.count('b')+3+2)
        assert res is not None and profile(res)==profile(w)
        source+=w;packed+=res
    assert prefix_free(packed) and profile(source)==profile(packed)
    print('tilt and interval checks',checked,'; capacity checks 500, feasible',success,
          '; bounded-rank headers 16384; huge branch tags',len(packed))

if __name__=='__main__':main()
