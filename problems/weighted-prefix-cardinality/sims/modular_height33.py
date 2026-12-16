"""Exact diagnostics for modular return pressure and mixed-rank dyadic packing.
Analytic uniform constants, Brownian survival and thickened-range estimates
are not established by these finite checks.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from random import Random
from critical_slope33 import mass, expand, greedy, subtract, tails
from return_pair33 import ud

INC=((1,2),(-2,1))


def return_tables(M,H):
    allv=[0]*M;allv[0]=1
    live=allv[:];u=[1];S=[1];f=[0]
    for j in range(1,H+1):
        nv=[0]*M;nl=[0]*M
        for x in range(M):
            for z,c in INC:
                nv[(x+z)%M]+=allv[x]*c
                nl[(x+z)%M]+=live[x]*c
        f.append(nl[0]);nl[0]=0;live=nl;allv=nv
        S.append(sum(live));u.append(allv[0])
        assert sum(allv)==3**j
        assert sum(u[i]*S[j-i] for i in range(j+1))==3**j
        assert sum(f[i]*3**(j-i) for i in range(1,j+1))+S[j]==3**j
    return u,S,f


def pair_hits(M,m,b,H):
    cap=(1<<(m+1))-1;target=sum(1<<j for j in range(m-b,m+1))
    states={(0,1):1};hits=[0];dead=0
    for k in range(1,H+1):
        nxt=defaultdict(int);hit=0
        for (x,mask),w in states.items():
            v=(mask<<1)&cap
            for dx,c in INC:
                y=(x+dx)%M
                if y==0 and v&target:hit+=w*c
                else:nxt[y,v|int(y==0)]+=w*c
        hits.append(hit);dead=3*dead+hit
        assert sum(nxt.values())+dead==3**k
        states=nxt
    return hits,Q(sum(states.values()),3**H)


def brute_pair(M,m,b,H):
    hits=[0]*(H+1);alive=0
    for seq in product(INC,repeat=H):
        x=0;roots=[0];tau=None;w=1
        for i,(dx,c) in enumerate(seq,1):
            x=(x+dx)%M;w*=c
            if x==0:
                if tau is None and any(m-b<=i-j<=m for j in roots):tau=i
                roots.append(i)
        if tau is None:alive+=w
        else:hits[tau]+=w
    return [hits[j]//3**(H-j) for j in range(H+1)],Q(alive,3**H)


def random_code(M,m,rng):
    candidates=[]
    for j in range(2,m+1):
        for A in range(1,j):
            if (3*A-2*j)%M:continue
            for _ in range(6):
                w=['a']*A+['b']*(j-A);rng.shuffle(w);candidates.append(''.join(w))
    rng.shuffle(candidates);out=[]
    for w in candidates:
        if w not in out and ud(out+[w]):out.append(w)
    return out


def pressure_checks(rng):
    cells=brute=0
    for M in range(4,11):
        for m in range(2,8):
            for b in range(m):
                if m<=5:
                    assert pair_hits(M,m,b,8)==brute_pair(M,m,b,8);brute+=1
                H=2*m+7;hits,tail=pair_hits(M,m,b,H)
                for _ in range(3):
                    C=random_code(M,m,rng);assert ud(C)
                    S=[w for w in C if len(w)<m-b];L=[w for w in C if len(w)>=m-b]
                    for t in (Q(1,2),Q(2,3),Q(m,m+1)):
                        upper=sum(Q(hits[j],3**j)*t**j for j in range(1,H+1))+tail*t**(H+1)
                        fs=sum(Q(2**w.count('a'),3**len(w))*t**len(w) for w in S)
                        fl=sum(Q(2**w.count('a'),3**len(w))*t**len(w) for w in L)
                        assert fl<=(1-fs)*upper
                        cells+=1
    return brute,cells


def mixed_trim(stock,W,a,keep_high):
    pre=expand(stock);assert all(pre);j=len(pre)
    E=[v-1 if r>=a else 0 for r,v in enumerate(pre)]
    Qw,R=divmod(W,1<<a);Qw<<=a
    if Qw>mass(E):raise ValueError('ineligible test profile')
    if keep_high:chosen=subtract(E,greedy(E,mass(E)-Qw))
    else:chosen=greedy(E,Qw)
    assert R%2==0
    for r in range(1,a):
        if (R>>r)&1:
            assert pre[r]>=2
            chosen[r]+=1
    post=subtract(pre,chosen);assert all(post);assert mass(chosen)==W
    e=mass(pre)-mass(E)
    if keep_high:
        for actual,old in zip(tails(post),tails(pre)):
            assert actual+e+(1<<j)>=min(mass(post),old)
    return post,chosen,e


def mixed_checks(rng):
    cells=profiles=band=0
    for _ in range(1500):
        h=rng.randrange(5,15);stock=[rng.randrange(1,20) for _ in range(h)]
        pre=expand(stock);j=len(pre);a=rng.randrange(1,j-1)
        counts=[0]+[rng.randrange(5) for _ in range(j-2)]+[0]
        W=mass(counts)
        try:post,leaves,e=mixed_trim(stock,W,a,True)
        except ValueError:continue
        cost=sum(v*(1<<max(0,r-a)) for r,v in enumerate(counts))
        assert sum(leaves)<=cost
        cells+=len(post);profiles+=1
        counts[a+1:]=[0]*(len(counts)-a-1);W=mass(counts)
        try:post,leaves,e=mixed_trim(stock,W,a,False)
        except ValueError:continue
        assert sum(leaves)<=sum(counts);band+=1
    return profiles,band,cells


def run():
    rng=Random(3304207);renewal=0
    for M in range(4,41):
        u,S,f=return_tables(M,100)
        assert all(S[j]>0 for j in range(101))
        renewal+=100
    print('renewal:',renewal)
    print('modular pair DP/brute and discounted pressure:',pressure_checks(rng))
    print('mixed-rank trim profiles, no-inflation selections, tail cells:',mixed_checks(rng))


if __name__=='__main__':run()
