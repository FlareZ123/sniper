#!/usr/bin/env python3
"""Exact rational sign/transfer and contracted-hull diagnostics for sink bouquets."""
from fractions import Fraction
from itertools import product
import random, math
from forest_core_hull53 import components, val, phi_pow


def subsets(a):
    return [[a[j] for j in range(len(a)) if (mask>>j)&1] for mask in range(1<<len(a))]


def mul(xs):
    ans=1
    for x in xs: ans*=x
    return ans


def build(central,groups):
    w=[central]; E=[]; source=[]; leaves=[]
    for u,vs in groups:
        a=len(w); w.append(u); source.append(a); E.append((a,0)); L=[]
        for v in vs:
            b=len(w); w.append(v); E.append((a,b)); L.append(b)
        leaves.append(L)
    return w,E,source,leaves


def literal_h(x,n,w,E):
    """Independent ideal-chain expansion; H=(1-t^(mn))*G, t=1/x."""
    N=len(w);m=sum(w);out=[0]*N
    for a,b in E:out[a]|=1<<b
    D={0:Fraction(1)}
    for mask in range(1,(1<<N)-1):
        if any(out[a]&mask and not (mask>>a)&1 for a in range(N)):continue
        ex=sum(w[a]+m*(n-1)*(1-out[a].bit_count()) for a in range(N) if (mask>>a)&1)
        D[mask]=sum(v for j,v in D.items() if j&mask==j)/(x**ex-1)
    return sum(D.values())


def bouquet_h(x,n,central,groups):
    m=central+sum(u+sum(vs) for u,vs in groups);q=x**m;r=n-1
    pref=Fraction(1); terms=[]; singles=[]
    for u,vs in groups:
        B=x**(u+sum(vs)); U=[q**r*x**v for v in vs]
        pref*=(-1)**len(vs)*mul(1/(v-1) for v in U)/(1-1/B)
        opts=[]
        for J in subsets(U):
            X=mul(J)
            c=1 if not J else (-1)**(len(J)+1)*(B-1)/(1-B/X)
            opts.append((len(J),c,X))
            if len(J)==1:singles.append(c)
        terms.append(opts)
    J=Fraction(0); positive=Fraction(0); negative=Fraction(0)
    for groups_ in product(*terms):
        j=sum(z[0] for z in groups_); a=mul(z[1] for z in groups_); U=mul(z[2] for z in groups_)
        term=a/(1-q**(-n)*U);J+=term
        if j<=1:positive+=term
        else:negative-=term
    assert J==positive-negative
    L=Fraction(sum(len(vs)*(u+sum(vs)) for u,vs in groups),m)
    if n>=3 and L<=n-2:
        S=sum(singles); D=q**(r-1)-1
        assert S<q*(r-1) and S/q**r<1
        assert negative<q*S/(q-1)<positive
        assert J>0
    return (1-q**(-n))*pref*J,J,L


def check_faces(central,groups,n):
    w,E,src,leaves=build(central,groups);m=sum(w);r=n-1;N=len(w)
    out=[0]*N
    for a,b in E:out[a]+=1
    ex=[w[i]+m*r*(1-out[i]) for i in range(N)]
    caps=[u+sum(vs)-min(vs) for u,vs in groups]
    Ls=[]
    for l in (2,3,5,7,11,13,17):
        if m%l:continue
        u=val(m,l);m0=m//l**u
        for k in range(1,n+1):
            if n%k or (l-1)%k:continue
            gam=[max(1,k-len(vs)) for _,vs in groups]
            for b in range(u):
                s=m0*l**b;R=s*k
                Ls.append((s,R,gam))
            v=val(m,l)
            bound=sum(Fraction(sum(s<=Fraction(cap,g) for cap,g in zip(caps,gam))*phi_pow(l,b),phi_pow(l,v)) for b in range(v) for s in [m0*l**b])
            assert bound<=Fraction(l,l-1)*sum(Fraction(cap,m*g) for cap,g in zip(caps,gam))
    if not Ls:return 0
    count=0
    for mask in range(1<<N):
        Z={i for i in range(N) if mask>>i&1};S=set(range(N))-Z
        if not S or any(a in Z and b in S for a,b in E):continue
        B0=components(Z,[e for e in E if e[0] in Z and e[1] in Z]);z=len(B0)
        if z<2:continue
        ee=[e for e in E if e[0] in S and e[1] in S]
        for choose in range(1<<len(ee)):
            B1=components(S,[e for j,e in enumerate(ee) if choose>>j&1]);g=len(B1)
            gcd=math.gcd(*(sum(ex[i] for i in B) for B in B1))
            idx={i:j for j,B in enumerate(B1+B0) for i in B}
            adj=[[] for _ in range(g+z)]
            for a,b in E:
                i,j=idx[a],idx[b]
                if i!=j:adj[i].append(j);adj[j].append(i)
            # prune nonzero leaves to obtain the minimal zero-component hull
            active=set(range(g+z));deg=list(map(len,adj));queue=[i for i in range(g) if deg[i]==1]
            while queue:
                i=queue.pop()
                if i not in active or deg[i]!=1:continue
                active.remove(i)
                for j in adj[i]:
                    if j in active:
                        deg[j]-=1
                        if j<g and deg[j]==1:queue.append(j)
            H=[B1[i] for i in active if i<g]
            for s,R,gam in Ls:
                if gcd%R:continue
                ids=[]
                for B in H:
                    if 0 in B:continue
                    ii=[j for j,a in enumerate(src) if a in B]
                    assert len(ii)==1
                    i=ii[0];ids.append(i)
                    assert set(B)<=set([src[i]]+leaves[i])
                    assert any(a in Z for a in leaves[i])
                    mass=sum(w[a] for a in B)
                    assert mass<=caps[i] and mass>=s*gam[i]
                assert len(ids)==len(set(ids)) and len(H)-1<=sum(s*g<=cap for g,cap in zip(gam,caps))
                count+=1
    return count


def main():
    rng=random.Random(5337); tests=direct=sign=faces=0
    for K in range(1,5):
        for _ in range(10):
            central=rng.randint(1,4)
            groups=[(rng.randint(1,4),[rng.randint(1,3) for _ in range(rng.randint(1,2))]) for _ in range(K)]
            w,E,*_=build(central,groups)
            for n in (2,3,4,5):
                x=Fraction(rng.choice((11,12,15)),10)
                H,J,L=bouquet_h(x,n,central,groups);tests+=1
                if n>=3 and L<=n-2:sign+=1
                if len(w)<=9:
                    assert H==literal_h(x,n,w,E);direct+=1
                    faces+=check_faces(central,groups,n)
    for K in range(2,7):
        groups=[(rng.randint(1,3),[rng.randint(1,3)]) for _ in range(K)]
        H,J,L=bouquet_h(Fraction(11,10),3,1,groups);tests+=1;sign+=1
        assert J>0
    # Rank 2 real sign can change even with only two degree-two sources.
    groups=[(2,[1]),(3,[1])]
    assert bouquet_h(Fraction(11,10),2,1,groups)[1]>0
    assert bouquet_h(Fraction(3,2),2,1,groups)[1]<0
    print(f'PASS {tests} exact rational bouquet evaluations; {direct} literal ideal-chain crosschecks; {sign} sign cases; {faces} eligible contracted-face capacity checks; rank-two sign reversal verified')


if __name__=='__main__':main()
