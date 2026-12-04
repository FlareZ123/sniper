#!/usr/bin/env python3
"""Exact diagnostics for connected Laurent reconstruction (Agent15).

Finite tests only; the counting and rigidity theorem is analytic.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product, permutations
from random import Random


def add(p, q, scale=1):
    p = p.copy()
    for i, c in q.items():
        p[i] += scale*c
        if p[i] == 0:
            del p[i]
    return p


def mul(p, q):
    a = Counter()
    for i, c in p.items():
        for j, d in q.items():
            a[i+j] += c*d
    return Counter({i:c for i,c in a.items() if c})


def poly_power(p, n):
    a = Counter({0:1})
    for _ in range(n):
        a = mul(a,p)
    return a


def numerator(g):
    # Numerator of normalized partition function after multiplying by
    # A^(2m-2), A=1-w-w^2. No division or floating point.
    a,b = Counter({0:1}),Counter()
    m=len(g)
    A=Counter({0:1,1:-1,2:-1})
    v=Counter({-2:-1,0:3,2:-1})
    for i,x in enumerate(g):
        e=int(i in (0,m-1))
        a,b = (mul(poly_power(A,2-e),add(a,b)),
               mul(Counter({2*x+2-e: 1 if e else -1}),add(a,mul(v,b))))
    return add(a,b)


def at(p,w):
    return sum(c*w**i for i,c in p.items())


def check_partition(g,w):
    z=1/w; D=z-w; A=1-w-w*w
    n=sum(g)-1; k=len(g)-1
    S=set(); s=0
    for x in g[:-1]:
        s+=x; S.add(s)
    prev,cur=0,1
    for i in range(1,n+1):
        prev,cur=cur,(z+w-int(i in S))*cur-prev
    expected=D**(k+1)*w**(n+1)*cur/(D-1)**k
    assert at(numerator(g),w)/A**(2*k)==expected,(g,w)


def monomial_log(m,v,cap=6):
    # Exact coefficients of formal log of multivariate partition function.
    Q={}
    for mask in product((0,1),repeat=m):
        if any(mask):
            Q[mask]=v**sum(a*b for a,b in zip(mask,mask[1:]))
    power={(0,)*m:1}
    out=Counter()
    for l in range(1,cap+1):
        tmp=Counter()
        for a,c in power.items():
            for b,d in Q.items():
                e=tuple(x+y for x,y in zip(a,b))
                if sum(e)<=cap:
                    tmp[e]+=c*d
        power=tmp
        for a,c in power.items():
            out[a]+=Fraction((-1)**(l+1)*c,l)
    return out


def check_log():
    checks=0
    for m in range(2,5):
        for v in (-24,-8,-3,0,1,2,5):
            C=monomial_log(m,v)
            for a in product(range(7),repeat=m):
                if not 0<sum(a)<=6:continue
                supp=[i for i,x in enumerate(a) if x]
                connected=(supp[-1]-supp[0]+1==len(supp))
                if not connected:
                    assert C[a]==0,(m,v,a,C[a]); checks+=1
                elif max(a)==1:
                    assert C[a]==(v-1)**(len(supp)-1),(m,v,a,C[a]); checks+=1
                elif len(supp)==2 and sum(a)==3:
                    assert C[a]==1-v,(m,v,a,C[a]); checks+=1
    print('PASS connected log coefficient identities',checks)


def primary(g):
    m=len(g)
    out=Counter()
    for i,x in enumerate(g):
        out[x,0,int(i in (0,m-1))]+=1
    for i in range(m-1):
        out[g[i]+g[i+1],1,int(i in (0,m-2))]+=1
    return out


def eligible(g):
    m=len(g)
    if m<8 or min(g)<3 or len(set(g))<m:return None
    if any(abs(a-b)<=1 for a,b in combinations(g,2)):return None
    edge=[a+b for a,b in zip(g,g[1:])]
    if len(set(edge))<m-1 or set(g)&set(edge):return None
    pairs={}
    for a,b in combinations(range(m),2):
        pairs.setdefault(g[a]+g[b],[]).append((a,b))
    if g[0] in pairs or g[-1] in pairs:return None
    ep={g[a]+g[b] for a,b in combinations(range(m),2) if (a in (0,m-1)) != (b in (0,m-1))}
    if any(x+1 in ep for x in g[1:-1]):return None
    if len(pairs[edge[0]])>1 or len(pairs[edge[-1]])>1:return None
    candidates=[]
    for i in range(1,m-2):
        for a,b in pairs[edge[i]]:
            if (a,b)==(i,i+1) or a==0 or b==m-1:continue
            if b==a+1:return None
            E={i,i+1}; P={a,b}; U=E|P
            if len(U)!=4 or min(U)<2 or max(U)>m-3:return None
            if any({x,y}!=E and abs(x-y)<=2 for x,y in combinations(U,2)):return None
            if any(abs(x-y)<=2 for x in U for V,_,_ in candidates for y in V):return None
            X=[(edge[i]+g[x]+1,'repeat',x) for x in U]
            for x in U:
                for y in (x-1,x+1):
                    if y not in U:X.append((edge[i]+g[y],'triple',y))
            if len({x[0] for x in X})!=len(X):return None
            if any(abs(t-p)<=1 for t,_,_ in X for p in list(g)+edge):return None
            if any(t==q for t,_,_ in X for _,Y,_ in candidates for q,_,_ in Y):return None
            candidates.append((U,X,(i,i+1,a,b)))
    return candidates


def first_primary(g,h):
    G,H=primary(g),primary(h)
    R=min((s for s,j,e in set(G)|set(H) if G[s,j,e]!=H[s,j,e]),default=None)
    return R


def exact_leading(g,h):
    p=add(numerator(g),numerator(h),-1)
    if not p:return None
    t=min(p)
    return t,p[t]


def planted(rng,count=20):
    found=0; tries=0; checked=0; early_swaps=0; examples=[]
    while found<count:
        tries+=1
        m=14
        g=[rng.randrange(10,1300) for _ in range(m)]
        g[10]=g[3]+g[4]-g[7]
        if g[10]<3:continue
        C=eligible(g)
        if C is None or not C:continue
        found+=1
        if len(examples)<2:examples.append(g)
        # Random typed reorderings plus a deliberately inserted alternative
        # pair. They are actual competitors at the same n,k, not just an
        # abstract pair-sum list. Reversal is avoided.
        for trial in range(5):
            interior=g[1:-1].copy();rng.shuffle(interior)
            if trial>=2:
                c,d=g[7],g[10]
                interior.remove(c);interior.remove(d)
                j=rng.randrange(len(interior)+1)
                interior[j:j]=[c,d]
            h=[g[0],*interior,g[-1]]
            if h==g or h==g[::-1]:continue
            assert exact_leading(g,h) is not None,(g,h)
            checked+=1
            R=first_primary(g,h)
            edg={frozenset((a,b)) for a,b in zip(g,g[1:])}
            edh={frozenset((a,b)) for a,b in zip(h,h[1:])}
            if any(sum(e)<R for e in edg^edh):early_swaps+=1
    print('PASS planted ambiguities',found,'eligible words;',tries,'draws;',checked,'competitors; balanced first swaps',early_swaps)
    print('Witnesses',examples)
    return examples


def forced_first_extensions(rng):
    # Four competitors whose primary signed counts agree until after the
    # first connected extension of a balanced low-weight swap.
    checked=[]
    for mode in ('repeat_g','repeat_h','triple_g','triple_h'):
        while True:
            g=[rng.randrange(500,4000) for _ in range(14)]
            if mode=='repeat_g':
                g[3],g[4],g[7],g[10]=13,41,19,35
            elif mode=='repeat_h':
                g[3],g[4],g[7],g[10]=19,35,13,41
            else:
                g[3],g[4],g[7],g[10]=21,51,30,42
                g[2 if mode=='triple_g' else 6]=5
            C=eligible(g)
            if C is None or len(C)!=1:continue
            h=g.copy()
            if mode.startswith('repeat'):
                h[3],h[4],h[7],h[10]=g[7],g[10],g[3],g[4]
                t=68; sign=-1 if mode=='repeat_g' else 1
            else:
                # Preserve the small neighbor edge x-a or x-c, but swap
                # the central small edge ab for cd in the competitor.
                h[4],h[11]=g[11],g[4]
                h[8],h[10]=g[10],g[8]
                t=77; sign=-1 if mode=='triple_g' else 1
            R=first_primary(g,h)
            assert R>t,(mode,g,h,R,t)
            got=exact_leading(g,h)
            assert got==(2*t+2,sign),(mode,g,h,got,t,sign)
            checked.append((mode,t,sign,R))
            break
    print('PASS forced first connected extensions',checked)


def main():
    rng=Random(153870)
    check_log()
    for _ in range(80):
        g=[rng.randrange(1,10) for _ in range(rng.randrange(3,10))]
        check_partition(g,Fraction(1,2))
        check_partition(g,Fraction(1,3))
    print('PASS partition/continuant identities',160)
    planted(rng,12)
    forced_first_extensions(rng)
    # Exhaustive smaller typed reorders, no separated planted ambiguity is
    # expected at m=8. These diagnose the primary signed residual analysis.
    checked=0
    for _ in range(3):
        while True:
            g=[rng.randrange(3,150) for _ in range(8)]
            if eligible(g) is not None:break
        p=numerator(g)
        for h0 in permutations(g[1:-1]):
            h=[g[0],*h0,g[-1]]
            if h==g:continue
            assert numerator(h)!=p,(g,h)
            checked+=1
    print('PASS exhaustive typed reorderings',checked)

if __name__=='__main__':main()
