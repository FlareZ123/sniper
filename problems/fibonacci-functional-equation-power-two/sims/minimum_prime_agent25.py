#!/usr/bin/env python3
"""Generate every exact input for the Agent25 minimum-prime companion."""
from collections import Counter
from math import gcd, isqrt, lcm
from pathlib import Path


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def order(a, p):
    x, n = a, 1
    while x != 1:
        x = x * a % p
        n += 1
        assert n < p
    return n


def info(p):
    a = next(a for a in range(1, p) if (a*a-a-1) % p == 0)
    b = (1-a) % p
    A, B = order(a,p), order(b,p)
    L, d = lcm(A,B), order(a*pow(b,-1,p)%p,p)
    assert max(A,B) == L and min(A,B) in (L,L//2)
    return a,b,A,B,L,d


def rotate(s,k,m):
    return ((s<<k)|(s>>(m-k)))&((1<<m)-1)


def quotient(p,ell):
    """All labelled mixed T-orbits after quotienting by the scalar subgroup of size ell."""
    a,b,A,B,L,d=info(p)
    assert (p-1)%ell==0
    m=(p-1)//ell
    scalar=L//d
    common=gcd(scalar,ell)
    length=L//common
    translates=(p-1)//lcm(scalar,ell)
    g=next(g for g in range(2,p) if order(g,p)==p-1)
    logs={pow(g,j,p):j%m for j in range(p-1)}
    aseq=[pow(a,k,p) for k in range(L)]
    bseq=[pow(b,k,p) for k in range(L)]
    masks=Counter(); prototypes=[]
    for j in range((p-1)//d):
        r=pow(g,j,p)
        xs=[(u+r*v)%p for u,v in zip(aseq,bseq)]
        full=0 not in xs and len(set(xs))==L
        prefix=xs[:length]
        ok=0 not in prefix and len({logs[x] for x in prefix})==length
        if ell==scalar:
            assert ok==full
        if not ok:
            continue
        s=sum(1<<logs[x] for x in prefix)
        prototypes.append(s)
        for k in range(translates):
            masks[rotate(s,k,m)]+=1
    return masks,prototypes,m,translates,A//gcd(A,ell),B//gcd(B,ell),length


def words(s,m):
    return [(s>>(64*i))&((1<<64)-1) for i in range((m+63)//64)]


def pack_input(p,ell,filename):
    masks,pr,m,_,A,B,length=quotient(p,ell)
    with open(filename,'w') as f:
        print(m,len(masks),len(pr),file=f)
        for s in list(masks)+pr:
            print(*words(s,m),file=f)
    print('p',p,'ell',ell,'m',m,'pure',A,B,'mixed_length',length,
          'prototypes',len(pr),'masks',len(masks),'multiplicities',dict(Counter(masks.values())))
    return masks,pr,m,A,B,length


def clique_number_25(s,m):
    shifts=[rotate(s,30*k,m) for k in range(25)]
    assert len(set(shifts))==25
    adj=[sum(1<<j for j,y in enumerate(shifts) if not x&y) for x in shifts]
    def mc(P):
        ans=0
        while P:
            i=(P&-P).bit_length()-1
            P&=P-1
            if P.bit_count()+1<=ans:
                break
            ans=max(ans,1+mc(P&adj[i]))
        return ans
    return 1+mc(adj[0])


def main():
    counts=Counter(); exceptions=[]
    for p in range(2,3571):
        if not prime(p): continue
        if p==5 or p%5 not in (1,4):
            counts['nonsplit_or_repeated']+=1; continue
        a,b,A,B,L,d=info(p)
        k=(p-1)//L
        if k<=min((d-1)//2,(p-2)//4):
            counts['moment']+=1
        else:
            counts['exception']+=1; exceptions.append((p,a,b,L,d,k))
    assert counts=={'nonsplit_or_repeated':252,'moment':244,'exception':3}
    assert exceptions==[(521,100,422,26,26,20),(2161,47,2115,80,40,27),(3001,123,2879,100,25,30)]
    print(dict(counts),exceptions)
    a=pack_input(521,1,'masks521.txt');assert len(a[0])==7800 and len(a[1])==15
    b=pack_input(2161,2,'masks2161-compressed.txt');assert len(b[0])==21060 and len(b[1])==39
    masks,pr,m,_,A,B,length=quotient(3001,4)
    assert (m,A,B,length,len(masks),len(pr))==(750,25,25,25,36750,98)
    assert set(masks.values())=={2}
    types={}
    for s in pr:
        for k in range(30):
            x=rotate(s,k,m)
            c=[0]*30;y=x
            while y:
                i=(y&-y).bit_length()-1;c[i%30]+=1;y&=y-1
            c=tuple(c)
            if c in types:
                assert x in {rotate(types[c],30*j,m) for j in range(25)}
            else:types[c]=x
    assert len(types)==1470
    assert min(sum(v>0 for v in c) for c in types)==14
    orbits=set()
    for s in pr:
        orbit={rotate(s,k,m) for k in range(m)}
        assert len(orbit)==750
        orbits.add(min(orbit))
    assert len(orbits)==49
    generated=set(); alphacount=Counter()
    with open('types3001.txt','w') as f,open('patterns3001.txt','w') as g:
        print(len(types),m,file=f);print(len(types),30,file=g)
        for c,s in sorted(types.items()):
            shifted={rotate(s,30*k,m) for k in range(25)}
            assert len(shifted)==25 and not generated&shifted
            generated|=shifted
            alpha=clique_number_25(s,m);alphacount[alpha]+=1
            sup=sum(1<<i for i,v in enumerate(c) if v)
            print(sup,*words(s,m),file=f);print(alpha,*c,file=g)
    assert generated==set(masks)
    print('3001: masks',len(masks),'types',len(types),'alpha distribution',dict(sorted(alphacount.items())))
    for ell,expected,protos,mm in [(8,12750,68,375),(12,4500,36,250),(20,2550,34,150)]:
        q=pack_input(3001,ell,f'masks3001-ell{ell}.txt')
        assert (len(q[0]),len(q[1]),q[2],q[5])==(expected,protos,mm,25)

if __name__=='__main__':main()
