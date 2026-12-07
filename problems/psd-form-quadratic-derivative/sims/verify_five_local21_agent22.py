#!/usr/bin/env python3
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations_with_replacement
from math import factorial,lcm

def make(counts,masklist,rows):
    groups=[];masks=[]
    for i,c in enumerate(counts):
        groups.append(list(range(len(masks),len(masks)+c)));masks += [masklist[i]]*c
    built=[]
    for c,ns,coef,w in rows:
        idx=groups[c][0];u={idx:F(coef[0])};off=1
        for j,n in enumerate(ns):
            if n:
                js=groups[j][1:] if j==c else groups[j]
                assert len(js)>=n
                u.update({i:F(coef[off]) for i in js[:n]});off+=1
        assert off==len(coef)
        built.append((idx,u,F(w)))
    return groups,masks,built

def expand(rows,k):
    p=defaultdict(F)
    for c,u,w in rows:
        assert len(set(u)|{c})<=k and w>0
        for i,a in u.items():
            for j,b in u.items():p[tuple(sorted((c,i,j)))]+=w*a*b
    return p

def mom(masks,a,b,eps=F(0)):
    return (masks[a]&masks[b]).bit_count()+eps*(3 if a==b else 1)

def loads(p,masks,eps=F(0)):
    ans=[F(0)]*len(masks)
    for mon,a in p.items():
        for j in set(mon):
            e=mon.count(j);r=list(mon);r.remove(j)
            ans[j]+=a*2*e*(2*e-1)*mom(masks,*r,eps)
    return ans

def project(l,masks):
    return [sum(l[j] for j,mask in enumerate(masks) if mask>>i&1) for i in range(max(masks).bit_length())]

def detmod(a,p):
    a=[[int(x.numerator%p)*pow(int(x.denominator%p),-1,p)%p for x in row] for row in a]
    ans=1;n=len(a)
    for j in range(n):
        i=next((i for i in range(j,n) if a[i][j]),None)
        if i is None:return 0
        if i!=j:a[i],a[j]=a[j],a[i];ans=-ans
        v=a[j][j];ans=ans*v%p;iv=pow(v,-1,p)
        for i in range(j+1,n):
            h=a[i][j]*iv%p
            for k in range(j,n):a[i][k]=(a[i][k]-h*a[j][k])%p
    return ans%p

def certificate(k,counts,masklist,rows,delta=F(1,100),h=F(1,100000)):
    groups,masks,built=make(counts,masklist,rows); n=max(masks).bit_length();m=len(masks)
    pp=expand(built,k);ll=loads(pp,masks);proj=project(ll,masks)
    print('base projected',proj,'mixed loads',ll[sum(counts[:n]):]);assert max(proj)<0
    # Complement columns are decomposed using the disjoint pair that avoids their missing atom.
    # Transfer complement loads first, then pair loads. For each relation z_j=sum(z_i),
    # choose a center c disjoint from all relation columns.
    for g in range(n,len(groups)):
        mask=masklist[g]; I=[i for i in range(n) if mask>>i&1]
        d=next(i for i in range(n) if i not in I);c=groups[d][0]
        if g<9:
            hpair=next(j for j in (9,10) if masklist[j]&mask==masklist[j])
            pieces=[groups[hpair][0]]+[groups[i][0] for i in I if not (masklist[hpair]>>i&1)]
        else:pieces=[groups[i][0] for i in I]
        assert len(pieces)+2<=k
        assert sum(masks[i] for i in pieces)==mask
        for j in groups[g]:
            ll=loads(expand(built,k),masks)
            T=-ll[j]-delta
            if not T:continue
            u={i: F(1) if T>0 else F(-1) for i in pieces};u[j]=F(-1 if T>0 else 1);u[c]=-h
            built.append((c,u,abs(T)/(4*h)))
            lnew=loads(expand(built,k),masks);dd=[F(0)]*m
            dd[j]=T
            for i in pieces:dd[i]=-T
            dd[c]=F(15,2)*h*abs(T)
            assert [b-a for a,b in zip(ll,lnew)]==dd
    # Symmetrize each group by common rotation (lcm order).
    averaged=[];period=lcm(*counts)
    for r in range(period):
        perm={}
        for g in groups:perm.update({j:g[(i+r)%len(g)] for i,j in enumerate(g)})
        for c,u,w in built:averaged.append((perm[c],{perm[j]:a for j,a in u.items()},w/period))
    p=expand(averaged,k);l=loads(p,masks);print('strict loads', [l[g[0]] for g in groups], 'squares',len(averaged));assert max(l)<0
    assert all(len(set(l[j] for j in g))==1 for g in groups)
    eps=F(1,10**12)
    for mon in combinations_with_replacement(range(m),3):
        q=6
        for j in set(mon):q//=factorial(mon.count(j))
        p[mon]+=eps*q
    l4=loads(p,masks,eps);assert max(l4)<0
    for j,a in enumerate(l4):p[j,j,j]+=-a/(30*mom(masks,j,j,eps))
    assert loads(p,masks,eps)==[0]*m
    assert all(p[tuple(sorted((i,i,j)))] for i in range(m) for j in range(m) if i!=j)
    B=[[30*p[i,i,i] if i==j else 2*p[tuple(sorted((i,i,j)))] for j in range(m)] for i in range(m)]
    for prime in (11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        if any(x.denominator%prime==0 for row in B for x in row):continue
        d=detmod(B,prime)
        if d:print('exact annihilation; det',d,'mod',prime,'PASS');break
    else:raise AssertionError('no invertible minor')
    return averaged,masks

if __name__=='__main__':
    counts=[3]*5+[1]*6
    masks=[1<<i for i in range(5)]+[31^(1<<i) for i in range(1,5)]+[6,24]
    rows=[]
    for i in range(5):
        ns=[0]*11;ns[i]=2
        if i==0:ns[9]=ns[10]=1;u=[F(-1,3),F(2,3),F(-1),F(-1)]
        else:ns[i+4]=1;ns[9 if i<3 else 10]=1;u=[F(-5,12),F(7,12),F(-17,16),F(1,4)]
        rows.append((i,tuple(ns),u,1))
    certificate(5,counts,masks,rows)
