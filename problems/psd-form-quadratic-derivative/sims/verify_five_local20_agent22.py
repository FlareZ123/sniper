#!/usr/bin/env python3
# Exact rational five-local twenty-coordinate SOS certificate.
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations_with_replacement
from math import factorial,lcm

counts=[3,2,3,3,3,1,1,1,1,1,1]
masklist=[1,2,4,8,16,29,27,23,15,6,24]
groups=[];masks=[]
for d,z in zip(counts,masklist):
    groups.append(list(range(len(masks),len(masks)+d)));masks += [z]*d
m=len(masks);assert m==20
rows=[]
for inds,coeff,w in [
    ([0,1,2,18,19],[F(-1,3),F(2,3),F(2,3),-1,-1],1972),
    ([3,4,14,15,18],[F(-11,40),F(29,40),F(-7,5),F(1,5),F(7,20)],1628),
    ([5,6,7,15,18],[F(-5,12),F(7,12),F(7,12),-1,F(1,4)],2175),
    ([8,9,10,16,19],[F(-5,12),F(7,12),F(7,12),-1,F(1,4)],2113),
    ([11,12,13,17,19],[F(-5,12),F(7,12),F(7,12),-1,F(1,4)],2113),
]:
    rows.append((inds[0],dict(zip(inds,map(F,coeff))),F(w)))

def expand(rows):
    p=defaultdict(F)
    for c,u,w in rows:
        assert len(set(u)|{c})<=5 and w>0
        for i,a in u.items():
            for j,b in u.items():p[tuple(sorted((c,i,j)))]+=w*a*b
    return p

def mom(a,b,eps=F(0)):
    return (masks[a]&masks[b]).bit_count()+eps*(3 if a==b else 1)

def loads(p,eps=F(0)):
    ans=[F(0)]*m
    for mon,a in p.items():
        for j in set(mon):
            e=mon.count(j);r=list(mon);r.remove(j)
            ans[j]+=a*2*e*(2*e-1)*mom(*r,eps)
    return ans

def project(l):
    return [sum(l[j] for j,mask in enumerate(masks) if mask>>i&1) for i in range(5)]

base=loads(expand(rows));proj=project(base)
print('base projected',proj,'mixed loads',base[14:]);assert max(proj)<0
print('each base projection', [project(loads(expand([r]))) for r in rows])
# Transfer parent columns before children; centers disjoint from all pieces.
delta=F(1,100);h=F(1,10**6)
for j,pieces,c in [(14,[0,5,19],3),(15,[0,3,19],5),(16,[0,18,11],8),(17,[0,18,8],11),(18,[3,5],0),(19,[8,11],0)]:
    assert sum(masks[i] for i in pieces)==masks[j]
    assert all(not(masks[a]&masks[b]) for k,a in enumerate(pieces) for b in pieces[k+1:])
    assert masks[c].bit_count()==1 and not(masks[c]&masks[j])
    ll=loads(expand(rows));T=-ll[j]-delta;assert T!=0
    sign=1 if T>0 else -1
    u={i:F(sign) for i in pieces};u[j]=F(-sign);u[c]=-h
    rows.append((c,u,abs(T)/(4*h)))
    lnew=loads(expand(rows));dd=[F(0)]*m;dd[j]=T
    for i in pieces:dd[i]=-T
    dd[c]=F(15,2)*h*abs(T)
    assert [b-a for a,b in zip(ll,lnew)]==dd
    print('transfer',j,'T',T,'projected',project(lnew))

averaged=[];period=lcm(*counts)
for r in range(period):
    perm={}
    for g in groups:perm.update({j:g[(i+r)%len(g)] for i,j in enumerate(g)})
    for c,u,w in rows:averaged.append((perm[c],{perm[j]:a for j,a in u.items()},w/period))
p=expand(averaged);l=loads(p);print('strict loads', [l[g[0]] for g in groups], 'squares',len(averaged));assert max(l)<0
assert all(len(set(l[j] for j in g))==1 for g in groups)
# Strict Gaussian moment functional and full diagonal cubic Gram perturbation.
eps=F(1,10**18)
for mon in combinations_with_replacement(range(m),3):
    q=6
    for j in set(mon):q//=factorial(mon.count(j))
    p[mon]+=eps*q
l4=loads(p,eps);print('maximum perturbed load',max(l4));assert max(l4)<-F(1,200)
for j,a in enumerate(l4):p[j,j,j]+=-a/(30*mom(j,j,eps))
assert loads(p,eps)==[0]*m
assert all(p[tuple(sorted((i,i,j)))] for i in range(m) for j in range(m) if i!=j)
B=[[30*p[i,i,i] if i==j else 2*p[tuple(sorted((i,i,j)))] for j in range(m)] for i in range(m)]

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

for prime in (11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
    if any(x.denominator%prime==0 for row in B for x in row):continue
    d=detmod(B,prime)
    if d:print('exact annihilation; det',d,'mod',prime,'PASS');break
else:raise AssertionError('no invertible minor')
