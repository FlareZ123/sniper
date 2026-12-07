#!/usr/bin/env python3
"""Exact diagnostics for the Fourier/minimax theorem (not proof premises).
All phases in the finite tests are integer residues modulo a common M0.
"""
from fractions import Fraction
from itertools import combinations
from random import Random


def params(m):
    assert m >= 2
    q = 2*m-1
    l = 24*m*m*(m-1).bit_length()
    b = 4*l
    return q, l, b, b+q+4*m*m-2


def norm(x, mod):
    x %= mod
    return min(x, mod-x)


def matchings(vertices):
    if not vertices:
        yield ()
        return
    a, *tail = vertices
    for i, b in enumerate(tail):
        for rest in matchings(tail[:i]+tail[i+1:]):
            yield ((a,b),)+rest


def check_fourier_arithmetic():
    for m in range(2, 129):
        a = {r: m-abs(r) for r in range(1-m,m)}
        A = sum(v*v for v in a.values())
        C = sum(v*a.get(r+1,0) for r,v in a.items())
        assert 3*A == m*(2*m*m+1)
        assert A-C == m
        assert sum(a.values()) == m*m
        assert 8*(2*m*m+1)-3*m*m > 6*m*m
        q,l,b,k = params(m)
        assert k%2 == 1 and k-2 >= 16*q
        assert 4*q < l
    return 127


def check_matching_moments(rng):
    count=0
    for k in (3,5,7,9):
        edges=list(combinations(range(k),2))
        mats=list(matchings(list(range(k+1)))) # dummy k is isolated
        gs=(range(1<<len(edges)) if k<=5 else
            [rng.getrandbits(len(edges)) for _ in range(80)])
        for mask in gs:
            G={e for i,e in enumerate(edges) if mask>>i&1}
            xs=[sum(e in G for e in mat) for mat in mats]
            mu=Fraction(sum(xs),len(xs))
            va=Fraction(sum(x*x for x in xs),len(xs))-mu*mu
            assert mu==Fraction(len(G),k)
            assert va <= mu+2*mu*mu/Fraction(k-2)
            count+=1
    return count


def good_weights(beta, mod, m, J):
    return [r for r in range(1,J+1) if m*norm(r*beta,mod)<=mod]


def check_returns():
    count=0
    for m in range(2,12):
        for mod in range(2,50):
            for beta in range(mod):
                J=2*m*m-1
                good=good_weights(beta,mod,m,J)
                assert 2*m*len(good)>=J+1-m
                count+=1
    return count


def close_pair(indices, values, mod, weight):
    s=sorted((weight*values[i]%mod,i) for i in indices)
    d,a,b=min(((s[(h+1)%len(s)][0]-s[h][0])%mod,
              s[h][1],s[(h+1)%len(s)][1]) for h in range(len(s)))
    assert d*len(s)<=mod
    return a,b


def cluster_witness(values, mod, m, r, center):
    """Construct the fallback witness given a valid clustered frequency."""
    k=len(values); j=k//2
    assert k%2
    groups=[[] for _ in range(r)]; bad=[]
    for i,x in enumerate(values):
        z=(r*(x-center))%mod
        z=z if 2*z<=mod else z-mod
        if 4*m*abs(z)>=mod:
            bad.append(i); continue
        h=(r*(x-center)-z)//mod % r
        groups[h].append((z,i))
    good=[]
    for group in groups:
        group.sort()
        for i in range(0,len(group)-1,2):
            a,u=group[i]; b,v=group[i+1]
            # distance in the original circle is (b-a)/r.
            assert (b-a)%r==0
            gap=(b-a)//r
            assert norm(values[u]-values[v],mod)==gap
            good.append((gap,u,v))
        if len(group)%2: bad.append(group[-1][1])
    assert sum(g for g,_,_ in good)*2*m<=mod
    assert len(bad)%2
    pairs=[]; J=j
    while len(bad)>=m:
        u,v=close_pair(bad,values,mod,J)
        assert m*norm(J*(values[u]-values[v]),mod)<=mod
        pairs.append((J,u,v)); J-=1
        bad.remove(u);bad.remove(v)
    b=(len(bad)-1)//2
    assert J+1>=m*(4*b+1)
    used=set()
    for h in range(b):
        u,v=bad[2*h:2*h+2]
        w=next(w for w in good_weights(values[u]-values[v],mod,m,J)
               if w>b and w not in used)
        used.add(w);pairs.append((w,u,v))
    remain=[w for w in range(1,J+1) if w not in used]
    good.sort(reverse=True)
    assert len(good)==len(remain)
    for w,(d,u,v) in zip(remain,good):
        assert m*w*d<=mod
        pairs.append((w,u,v))
    a=[None]*k; a[bad[-1]]=0; total=0
    for w,u,v in pairs:
        z=(w*(values[u]-values[v]))%mod
        z=z if 2*z<=mod else z-mod
        if abs(total+z)>abs(total-z): w=-w;z=-z
        total+=z;a[u]=w;a[v]=-w
        assert m*abs(total)<=mod
    assert sorted(a)==list(range(-j,j+1))
    assert m*norm(sum(w*x for w,x in zip(a,values)),mod)<=mod
    return b, len(pairs)


def check_clusters(rng):
    count=0; pairs=0; maxlow=0
    for m in range(2,18):
        q,l,B,k=params(m)
        for r in (1,2,q):
            # Choose mod divisible by r, and test with many arbitrary leftovers.
            mod=10007*r
            for _ in range(8):
                nbad=rng.randrange(1,4*m*m+1)
                j=nbad+2*m*m+q
                n=2*j+1
                center=rng.randrange(mod)
                width=mod//(8*m*r)
                values=[(center+rng.randrange(r)*(mod//r)+
                         rng.randint(-width,width))%mod for _ in range(n-nbad)]
                values+=[rng.randrange(mod) for _ in range(nbad)]
                rng.shuffle(values)
                low, np=cluster_witness(values,mod,m,r,center)
                count+=1;pairs+=np;maxlow=max(maxlow,low)
    return count,pairs,maxlow


def check_mixing(rng):
    # Full threshold instance, exact rational phases and subset-sum witness.
    m=3; q,l,B,k=params(m); j=k//2;mod=1009
    xs=[rng.randrange(mod) for _ in range(k)]
    order=list(range(k));rng.shuffle(order)
    pairs=list(zip(order[::2],order[1::2]));assert len(pairs)==j
    for r in range(1,q+1):
        assert sum(4*m*norm(r*(xs[u]-xs[v]),mod)>=mod for u,v in pairs)>=l
    # Consecutive weights on each pair; swapping gives increment x[u]-x[v].
    a=[None]*k;a[order[-1]]=j
    for h,(u,v) in enumerate(pairs): a[u]=-j+2*h;a[v]=-j+2*h+1
    base=sum(w*x for w,x in zip(a,xs))%mod
    # Ensure this diagnostic actually traverses a nonempty swap path.
    if m*norm(base,mod)<=mod:
        for u,v in pairs:
            trial=(base+xs[u]-xs[v])%mod
            if m*norm(trial,mod)>mod:
                a[u],a[v]=a[v],a[u];base=trial;break
    assert m*norm(base,mod)>mod
    seen={base:None}
    # Maintain a literal predecessor path. Stop upon reaching target.
    target=base if m*norm(base,mod)<=mod else None
    for h,(u,v) in enumerate(pairs):
        if target is not None:break
        step=((a[v]-a[u])*(xs[u]-xs[v]))%mod
        old=list(seen)
        for z in old:
            zz=(z+step)%mod
            if zz not in seen:
                seen[zz]=(z,h)
                if m*norm(zz,mod)<=mod:target=zz;break
    assert target is not None
    z=target
    while seen[z] is not None:
        z,h=seen[z];u,v=pairs[h];a[u],a[v]=a[v],a[u]
    assert z==base and sorted(a)==list(range(-j,j+1))
    assert m*norm(sum(w*x for w,x in zip(a,xs)),mod)<=mod
    return k,q,len(seen)


if __name__=='__main__':
    rng=Random(72)
    print('Fourier arithmetic:',check_fourier_arithmetic())
    print('Matching moments:',check_matching_moments(rng))
    print('Return count:',check_returns())
    print('Cluster witnesses (cases,pairs,max low):',check_clusters(rng))
    print('Full threshold mixing witness (k,frequencies,states):',check_mixing(rng))
    print('PASS')
