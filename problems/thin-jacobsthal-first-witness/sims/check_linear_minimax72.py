#!/usr/bin/env python3
"""Exact rational diagnostics for linear-order thin minimax (not proof premises)."""
from collections import Counter, defaultdict
from itertools import combinations
from math import isqrt
from random import Random


def prime(q):
    return q >= 2 and all(q % d for d in range(2, isqrt(q)+1))


def nextprime(n):
    while not prime(n): n += 1
    return n


def norm(x, mod):
    x %= mod
    return min(x, mod-x)


def signed(x, mod):
    x %= mod
    return x if 2*x <= mod else x-mod


def params(M):
    assert M >= 2
    P = (M+1)//2
    L = 48*(M-1).bit_length()
    return 2*P-1, L, 128*L


def check_fourier():
    for M in range(2, 513):
        P = (M+1)//2
        a = {r:P-abs(r) for r in range(1-P,P)}
        A = sum(v*v for v in a.values())
        C = sum(v*a.get(r+1,0) for r,v in a.items())
        assert 3*A == P*(2*P*P+1) and A-C == P
        assert sum(a.values()) == P*P
        assert 16*P*P-3*M*M >= M*M
        Q,L,B = params(M)
        assert Q <= M and B == 128*L and L%2 == 0
        assert 16*Q*M**6*5**L < 6**L
        assert Q < 2**L
    return 511


def matchings(vertices):
    if not vertices:
        yield ()
        return
    a,*tail=vertices
    for i,b in enumerate(tail):
        for rest in matchings(tail[:i]+tail[i+1:]):
            yield ((a,b),)+rest


def check_switching(rng):
    graphs=inequalities=switches=0
    for k in (3,5,7,9):
        edges=list(combinations(range(k),2))
        mats=list(matchings(list(range(k+1))))
        masks=range(1<<len(edges)) if k<=5 else [rng.getrandbits(len(edges)) for _ in range(60)]
        for mask in masks:
            G={e for i,e in enumerate(edges) if mask>>i&1}
            deg=Counter(v for e in G for v in e)
            b=min(deg[v] for v in range(k))
            counts=Counter(sum(e in G for e in mat) for mat in mats)
            for i,n in counts.items():
                if 2*i <= b:
                    assert n*(k-2*i)*(b-2*i) <= 2*k*((i+1)*counts[i+1]+(i+2)*counts[i+2])
                    inequalities+=1
            # Verify individual switch accounting on selected random matchings.
            rev=Counter();forward=0
            for mat in mats[:min(len(mats),25)]:
                i=sum(e in G for e in mat)
                partner={a:b for u,v in mat for a,b in ((u,v),(v,u))}
                blocked={v for e in mat if e in G for v in e}
                for a,c in G:
                    if a in blocked or c in blocked:continue
                    b1,d=partner[a],partner[c]
                    old={tuple(sorted((a,b1))),tuple(sorted((c,d)))}
                    new={tuple(sorted((a,c))),tuple(sorted((b1,d)))}
                    assert len(old)==2 and not old&G and len(new)==2
                    target=tuple(sorted((set(mat)-old)|new))
                    j=sum(e in G for e in target)
                    assert j-i in (1,2)
                    rev[(i,target)]+=1;forward+=1
            for (i,target),v in rev.items():
                j=sum(e in G for e in target)
                assert v <= k*j
            switches+=forward;graphs+=1
    return graphs,inequalities,switches


def prime_signed_weights(beta, mod, q):
    """Return signed weights, distinct nonzero magnitudes < q, circle sum <=1/q."""
    h=len(beta)
    assert 2*h <= q-1 and prime(q)
    vals=[(sum((i*t%q)*b for i,b in enumerate(beta,1))%mod,t) for t in range(q)]
    vals.sort()
    gap,t,s=min(((vals[(i+1)%q][0]-vals[i][0])%mod,
                 vals[(i+1)%q][1],vals[i][1]) for i in range(q))
    assert t != s and q*gap <= mod
    weights=[i*t%q-i*s%q for i in range(1,h+1)]
    assert len(set(map(abs,weights)))==h and all(0<abs(w)<q for w in weights)
    assert q*norm(sum(w*b for w,b in zip(weights,beta)),mod)<=mod
    return weights


def check_cliques(rng):
    checks=witnesses=0
    for q in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        h=(q-1)//2
        for t,s in combinations(range(q),2):
            ds=[i*t%q-i*s%q for i in range(1,h+1)]
            assert all(0<abs(d)<q for d in ds) and len(set(map(abs,ds)))==h
            checks+=1
        for _ in range(15):
            mod=rng.randrange(2,500)
            beta=[rng.randrange(mod) for _ in range(rng.randrange(h+1))]
            prime_signed_weights(beta,mod,q);witnesses+=1
    return checks,witnesses


def clustered(values, mod, r, center, B, q):
    k=len(values);j=k//2
    assert k%2 and q-1<=j and B>0
    m=(B+r-1)//r;S=r*m
    assert B<=S<=B+r-1
    cells=defaultdict(list);bad=[]
    for i,x in enumerate(values):
        z=signed(r*(x-center),mod)
        if 2*k*abs(z)>=mod:
            bad.append(i);continue
        h=(r*(x-center)-z)//mod % r
        cell=(2*k*z+mod)*m//(2*mod)
        assert 0<=cell<m
        cells[h,cell].append((z,i))
    assert len(bad)<B
    good=[]
    for points in cells.values():
        points.sort()
        for idx in range(0,len(points)-1,2):
            a,u=points[idx];b,v=points[idx+1]
            assert (b-a)%r==0
            d=(b-a)//r
            assert k*S*d<=mod and norm(values[v]-values[u],mod)==d
            good.append((d,v,u))
        if len(points)%2:bad.append(points[-1][1])
    assert len(bad)%2 and len(bad)<=q
    assert k*sum(d for d,_,_ in good)<=mod
    residual=list(zip(bad[::2],bad[1::2]))
    weights=prime_signed_weights([(values[u]-values[v])%mod for u,v in residual],mod,q)
    a=[None]*k;a[bad[-1]]=0
    for (u,v),w in zip(residual,weights):a[u]=w;a[v]=-w
    total=signed(sum(w*(values[u]-values[v]) for (u,v),w in zip(residual,weights)),mod)
    assert q*abs(total)<=mod
    skipped=set(map(abs,weights))
    remain=[w for w in range(1,j+1) if w not in skipped]
    good.sort(reverse=True)
    assert len(good)==len(remain)
    bound=max((abs(total)*k+mod-1)//mod,2)
    for i,(w,(d,u,v)) in enumerate(zip(remain,good),1):
        assert w<=i+len(weights) and k*w*d<=2*mod
        z=w*d
        if total>0:w=-w;z=-z
        total+=z;a[u]=w;a[v]=-w
        assert k*abs(total)<=bound*mod
    assert sorted(a)==list(range(-j,j+1))
    assert norm(sum(w*x for w,x in zip(a,values)),mod)==abs(signed(total,mod))
    assert q*norm(sum(w*x for w,x in zip(a,values)),mod)<=mod or k*norm(sum(w*x for w,x in zip(a,values)),mod)<=2*mod
    return len(residual),len(good)


def check_clusters(rng):
    cases=residual=good=0
    for B in (1,3,7,16,31):
        for r in (1,2,5,17,35):
            q=nextprime(2*B+r+1);k=2*q-1
            mod=10007*k*r
            for _ in range(8):
                out=rng.randrange(B);center=rng.randrange(mod)
                # Spread near points throughout arcs and cells, including wrap-around.
                vals=[(center+rng.randrange(r)*(mod//r)+
                       rng.randint(-(mod-1)//(2*k*r)+1,(mod-1)//(2*k*r)))%mod for _ in range(k-out)]
                vals += [rng.randrange(mod) for _ in range(out)]
                rng.shuffle(vals)
                h,g=clustered(vals,mod,r,center,B,q)
                cases+=1;residual+=h;good+=g
    # Full theorem threshold, with a handful of exceptional residues.
    M=3;Q,L,B=params(M);q=nextprime(M+2*B);k=2*q-1
    mod=1009*k*Q;center=mod-10
    vals=[(center+rng.randrange(Q)*(mod//Q)+rng.randint(-3,3))%mod for _ in range(k-9)]
    vals += [rng.randrange(mod) for _ in range(9)]
    rng.shuffle(vals)
    h,g=clustered(vals,mod,Q,center,B,q)
    return (cases,residual,good),(M,k,h,g)


def check_mixing(rng):
    M=3;Q,L,B=params(M);q=nextprime(M+2*B);k=2*q-1;j=k//2
    mod=1009;xs=[rng.randrange(mod) for _ in range(k)]
    order=list(range(k));rng.shuffle(order)
    pairs=list(zip(order[::2],order[1::2]));assert len(pairs)==j
    a=list(range(-j,j+1));rng.shuffle(a)
    for r in range(1,Q+1):
        assert sum(2*k*norm(r*(xs[u]-xs[v]),mod)>=mod for u,v in pairs)>=L
    base=sum(w*x for w,x in zip(a,xs))%mod
    if M*norm(base,mod)<=mod:
        for u,v in pairs:
            delta=(a[v]-a[u])*(xs[u]-xs[v])
            if M*norm(base+delta,mod)>mod:
                a[u],a[v]=a[v],a[u];base=(base+delta)%mod;break
    assert M*norm(base,mod)>mod
    seen={base:None};target=None
    for h,(u,v) in enumerate(pairs):
        step=((a[v]-a[u])*(xs[u]-xs[v]))%mod
        for z in list(seen):
            zz=(z+step)%mod
            if zz not in seen:
                seen[zz]=(z,h)
                if M*norm(zz,mod)<=mod:target=zz;break
        if target is not None:break
    assert target is not None
    z=target
    while seen[z] is not None:
        z,h=seen[z];u,v=pairs[h];a[u],a[v]=a[v],a[u]
    assert z==base and sorted(a)==list(range(-j,j+1))
    assert M*norm(sum(w*x for w,x in zip(a,xs)),mod)<=mod
    return M,k,Q,len(seen)


if __name__=='__main__':
    rng=Random(72)
    print('Fourier/threshold arithmetic:',check_fourier())
    print('Matching switch diagnostics:',check_switching(rng))
    print('Prime clique diagnostics:',check_cliques(rng))
    print('Cluster diagnostics:',check_clusters(rng))
    print('Full threshold mixing witness:',check_mixing(rng))
    print('PASS')
