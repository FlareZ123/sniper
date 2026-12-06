#!/usr/bin/env python3
from fractions import Fraction as Q
from itertools import product, combinations_with_replacement
from collections import Counter, defaultdict
from math import factorial

r=17
sets=[1<<i for i in range(r)]
children={}
def add(u,v):
    assert not sets[u]&sets[v]
    s=sets[u]|sets[v]
    assert s not in sets
    k=len(sets);sets.append(s);children[k]=(u,v)
    return k
g=[add(2*i,2*i+1) for i in range(8)]+[16]
a=add(g[0],g[1]);b=add(a,g[2]);c=add(g[3],g[4]);d=add(g[5],g[6]);e=add(g[7],g[8])
L=add(b,c);R=add(d,e);Hout=add(c,R)
queries=[[Hout,g[2],g[1]],[Hout,g[2],g[0]],[Hout,a],
         [R,b,g[4]],[R,b,g[3]],[L,e,g[6]],[L,e,g[5]],[L,d,g[8]],[L,d,g[7]]]
parts={i:queries[i//2 if i<16 else 8] for i in range(r)}
m=len(sets)
assert m==33
for i,ps in parts.items():
    own=sets[g[i//2 if i<16 else 8]]
    s=own
    for p in ps:
        assert not s&sets[p]
        s|=sets[p]
    assert s==(1<<r)-1 and len(ps)<=3
P=defaultdict(Q)
loads=[Q(0)]*m
sq=[]
def square(c,L,h,scale):
    assert all(not sets[c]&sets[j] for j in L)
    assert h>0 and scale>0 and len(L)<=3
    coeff={**L,c:-h}
    for i,j in product(coeff,repeat=2):
        P[tuple(sorted((c,i,j)))]+=scale*coeff[i]*coeff[j]
    sq.append((c,L,h,scale))

def moment(i,j,eps):
    return Q((sets[i]&sets[j]).bit_count())+eps*(3 if i==j else 1)
def qload(poly,eps):
    out=[Q(0)]*m
    for a,c in poly.items():
        if not c:continue
        for i,k in Counter(a).items():
            b=list(a);b.remove(i)
            out[i]+=c*2*k*(2*k-1)*moment(*b,eps)
    return out
for i in range(r):
    H,scale,R=(Q(1),Q(1),15) if i<16 else (Q(16,15),Q(19,20),16)
    square(i,{j:Q(1) for j in parts[i]},H,scale)
    loads[i]+=scale*(2*R+30*H**2)
    for j in parts[i]:loads[j]-=scale*4*H
assert qload(P,Q(0))==loads
h=Q(1,10**8);tau=Q(1,100000)
for j in reversed(range(r,m)):
    assert loads[j]<-tau,(j,loads[j])
    c=next(i for i in range(r) if not sets[j]&(1<<i))
    u,v=children[j]
    T=-loads[j]-tau
    square(c,{u:Q(1),v:Q(1),j:Q(-1)},h,T/(4*h))
    loads[j]+=T;loads[u]-=T;loads[v]-=T;loads[c]+=Q(15,2)*h*T
assert qload(P,Q(0))==loads
assert all(x<0 for x in loads)
assert min(loads[:r])==Q(-351991,300000)
assert max(loads[:r])==Q(-638939968351,12000000000000)
print('dimension',m,'local squares',len(sq),'maximum unperturbed load',max(loads))
eps=Q(1,10**24);eta=Q(1,10**24)
for a in combinations_with_replacement(range(m),3):
    coeff=6
    for k in Counter(a).values():coeff//=factorial(k)
    P[a]+=eta*coeff
L=qload(P,eps)
assert max(L)<-Q(1,200000)
for i in range(m):P[i,i,i]+=-L[i]/(30*moment(i,i,eps))
assert not any(qload(P,eps))
assert all(P[tuple(sorted((i,i,j)))]!=0 for i in range(m) for j in range(m) if i!=j)
B=[[30*P[i,i,i] if i==j else 2*P[tuple(sorted((i,i,j)))] for j in range(m)] for i in range(m)]
def detmod(p):
    assert all(v.denominator%p for row in B for v in row)
    a=[[v.numerator*pow(v.denominator,-1,p)%p for v in row] for row in B]
    det=1
    for i in range(m):
        j=next((k for k in range(i,m) if a[k][i]),None)
        if j is None:return 0
        if j!=i:a[i],a[j]=a[j],a[i];det=-det
        pivot=a[i][i];det=det*pivot%p;inv=pow(pivot,-1,p)
        for k in range(i+1,m):
            q=a[k][i]*inv%p
            for l in range(i,m):a[k][l]=(a[k][l]-q*a[i][l])%p
    return det%p
assert detmod(11)==4
print('strict perturbed loads; exact annihilation; det mod 11 = 4; PASS')
