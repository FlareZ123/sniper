#!/usr/bin/env python3
"""Exact rational checks of fair-point Hessian identities; no numeric proof needed."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(s,a): return tuple(s*x for x in a)
Z=(F(0),F(0),F(0)); C2=(F(1,2),-F(1,2),F(0)); A3=(F(2,3),F(1,2),-F(3,4)); B3=(-F(1,3),F(0),F(1,4))

def exact_loss(n, key):
    groups=defaultdict(list)
    for bits in product((0,1), repeat=n): groups[key(bits)].append(tuple(2*b-1 for b in bits))
    D=[[((F(i==j), F(0), F(0))) for j in range(n)] for i in range(n)]
    for V in groups.values():
        m=len(V); assert m in (1,2,3)
        sums=[sum(x[i] for x in V) for i in range(n)]
        for i in range(n):
            for j in range(n):
                delta=[-F(sums[i]*sums[j],m*2**n),F(0),F(0)]
                if i!=j and m>1: delta[m-1]=-F(sum(x[i]*x[j] for x in V),2**n)
                D[i][j]=add(D[i][j],delta)
    return D, len(groups)

def three_group(lengths):
    n=sum(lengths); ids=tuple(g for g,l in enumerate(lengths) for _ in range(l)); ranges=[tuple(i for i,g in enumerate(ids) if g==h) for h in range(3)]
    def key(bits):
        a=[tuple(bits[i] for i in r) for r in ranges]
        active=[len(set(t))==1 for t in a]
        return (tuple(None if b else t for b,t in zip(active,a)),sum(t[0] for b,t in zip(active,a) if b))
    D, f=exact_loss(n,key)
    s=[F(1,2**(l-1)) for l in lengths]; s3=s[0]*s[1]*s[2]
    for i in range(n):
        for j in range(n):
            g,h=ids[i],ids[j]; expected=Z
            for u in range(3):
                for v in range(u+1,3):
                    if g in (u,v) and h in (u,v):
                        t=s[u]*s[v]*(1-s[3-u-v]); val=(F(1,2),F(0),F(0)) if i==j else mul(1 if g==h else -1,C2)
                        expected=add(expected,mul(t,val))
            val=(F(2,3),F(0),F(0)) if i==j else A3 if g==h else B3
            expected=add(expected,mul(s3,val))
            assert D[i][j]==expected,(lengths,i,j,D[i][j],expected)
    return f,n*n

def two_cylinder(lengths):
    na,nb,nc,nd=lengths;n=sum(lengths)
    types=tuple(g for g,l in enumerate(lengths) for _ in range(l))
    v=tuple((1,0,1,1)[g] for g in types);w=tuple((0,1,1,-1)[g] for g in types)
    assert na and nb and nc and nd
    def key(bits):
        a=bits[0];b=bits[na];return tuple(x-a*y-b*z for x,y,z in zip(bits,v,w))
    D,f=exact_loss(n,key)
    for i in range(n):
        for j in range(n):
            expected=Z
            for r in (v,w):
                if r[i] and r[j]:
                    h=sum(x!=0 for x in r);s=F(1,2**(h-1));val=(F(1),F(0),F(0)) if i==j else (F(r[i]*r[j]),-F(r[i]*r[j]),F(0))
                    expected=add(expected,mul(s,val))
            assert D[i][j]==expected,(lengths,i,j,D[i][j],expected)
    return f,n*n

if __name__=='__main__':
    nprofiles=nfibres=nentries=0
    for lengths in product(range(1,4),repeat=3):
        if lengths.count(1)>1:continue
        f,e=three_group(lengths);nprofiles+=1;nfibres+=f;nentries+=e
    for lengths in product(range(1,4),repeat=4):
        if sum(lengths)>10:continue
        f,e=two_cylinder(lengths);nprofiles+=1;nfibres+=f;nentries+=e
    # Strict rational row budgets in the wide-overlap proof and fair-point proof.
    assert F(4,7)+F(7,64)+F(5,16)==F(445,448)<1
    assert F(5,32)+F(13,32)*F(3,4)**2==F(197,512)<F(1,2)
    assert F(189,800)+F(9,448)<F(1,3)
    assert F(637,512)*F(3,7)==F(273,512)<F(2,3)
    assert F(131,324)+F(13,54)+F(5,24)==F(553,648)<F(7,8)
    assert F(131,324)+F(11,30)<F(7,8)
    assert F(2)*F(131,324)<F(7,8)
    assert F(1,50)+F(1,31250)<F(1,49)
    # Elementary logarithm bounds by atanh series and exponential positive terms.
    assert F(2)*(F(1,3)+F(1,81))==F(56,81)
    assert F(2)*(F(1,3)+F(1,81)+F(1,3)**5/(5*(1-F(1,9))))<F(7,10)
    assert 1+F(1,12)+F(1,80)>F(13,12)
    assert 1+F(1,12)+F(1,80)+2*F(1,2)**7/(7*(1-F(1,4)))<F(10,9)
    assert F(2,3)-F(3,4)*(1+F(1,12)+F(1,80))+F(1,2)*F(7,10)<F(1,5)
    # Concrete distinct positive weights with exactly two signed collision directions.
    weights=(111111,110889,1000,10000,100000,1,10,100)
    relations=[r for r in product((-1,0,1),repeat=8) if any(r) and sum(x*y for x,y in zip(r,weights))==0]
    assert len(relations)==4 and len(set(weights))==8
    print('PASS:',nprofiles,'profiles,',nfibres,'fibres,',nentries,'exact matrix entries, all rational row bounds, explicit rank-two example')
