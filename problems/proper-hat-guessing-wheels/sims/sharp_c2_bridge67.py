#!/usr/bin/env python3
"""Consecutive-factor tight c=2 bridge. Pure Python; exact cyclic counts and caps."""
from itertools import product
from math import gcd


def cyclic_counts(inds,m,L):
    inds=set(inds); p=[0]
    for i in range(2*m): p.append(p[-1]+(i%m in inds))
    return [p[j+L]-p[j] for j in range(m)]


def bridge_c2(a,F,O):
    b=a-1;s=a*b;q=4*s;m=2*s;w=2*a*a;d=2*b*b;t=q-1-d;L=b*b+1
    assert (b%2==0 and b>=12) or (b%2==1 and b>=9)
    assert 4*s*s//t==d+2
    omitted=[[] for _ in range(m)]; labels=[[] for _ in range(m)]
    incidence=[]; own=[]; u=(1-L)%m
    if b%2==0:
        assert gcd(L,m)==1 and L-8*b+1>=4*b
        E={L*i%m for i in range(4*b)}
        A0=[(u+8*b-1+i)%m for i in range(4*b)]
        for c in range(a):
            tr=2*b*c
            incidence.append({(j+tr)%m for j in E})
            own.append([(j+tr)%m for j in A0])
    else:
        assert gcd(L,m)==2
        E={L*i%m for i in range(2*b)}; shift=s+1
        off0=1 if a%4==2 else 0; off1=0 if a%4==2 else 2*b-1
        assert max(off0,off1)+2*b<=L-4*b+1
        A0=[(u+4*b-1+off0+i)%m for i in range(2*b)]
        A1=[(u+shift+4*b-1+off1+i)%m for i in range(2*b)]
        assert (A1[0]-A0[0])%(4*b)==2*b
        E|={(j+shift)%m for j in E}
        for c in range(a):
            tr=4*b*(c//2)
            incidence.append({(j+tr)%m for j in E})
            own.append([(j+tr)%m for j in A0+A1])
    pairs=[]
    for c in range(a):
        assert len(incidence[c])==len(set(own[c]))==4*b
        for j in incidence[c]: omitted[j].append(c)
        for i,h in enumerate(range(c,m,a)):
            x0,x1=O[w][2*h:2*h+2];j0=own[c][i];j1=own[c][i+2*b]
            labels[j0].append(x0);labels[j1].append(x1)
            pairs.append((c,x0,x1,j0,j1))
    assert all(len(v)==len(set(v))==2 for v in omitted+labels)
    assert sorted(x for v in labels for x in v)==list(range(q))
    A=[0]*q
    counts=[cyclic_counts(E,m,L) for E in incidence]
    for c,x0,x1,j0,j1 in pairs:
        diag=cyclic_counts([j0,j1],m,L)
        assert max(2*L+k-h for k,h in zip(counts[c],diag))<=2*s
        parity=0
        for j,(z0,z1) in enumerate(labels):
            opts=[]
            for k,z in enumerate((z0,z1)):
                if omitted[j][k]==c: allowed=[(1,1)]
                elif z==x0: allowed=[(1,0)]
                elif z==x1: allowed=[(0,1)]
                else: allowed=[(1,0),(0,1)]
                opts.append([(v0-int(z==x0),v1-int(z==x1)) for v0,v1 in allowed])
            n=sum(sum(v[0]) for v in opts); target=n//2+(parity if n%2 else 0)
            if n%2: parity=1-parity
            v0,v1=next((v0,v1) for v0,v1 in product(*opts) if v0[0]+v1[0]==target)
            for z,v in ((z0,v0),(z1,v1)):
                A[x0]|=v[0]<<z;A[x1]|=v[1]<<z
        assert parity==0
    U=(1<<q)-1
    B=[U^(1<<x)^v for x,v in enumerate(A)]
    def cols(M): return [sum(1<<x for x in range(q) if M[x]>>z&1) for z in range(q)]
    assert all(v.bit_count()==t and not v>>x&1 for x,v in enumerate(A))
    assert all(v.bit_count()==t for v in cols(A))
    assert all((x&y).bit_count()==s for x in F[w] for y in cols(B))
    p=[0]*q
    for x,y in zip(O[d+2],[x for v in labels for x in v]): p[x]=y
    # F_(d+2) has exactly the paired length-L rows in this order.
    D=[sum(1<<x for k in range(L) for x in labels[(j+k)%m]) for j in range(m)]
    assert max((x&y).bit_count() for x in A for y in D)<=s
    return A,p


if __name__=='__main__':
    import sys
    for b in (list(map(int,sys.argv[1:])) or [11,12,9,13,14]):
        a=b+1;s=a*b;q=4*s;w=2*a*a;d=2*b*b
        order=[(j+1)%q for j in range(q)];F={w:[]};O={w:order,d+2:order}
        # F_w rows, exact paired supports; row labels irrelevant to this check.
        for j in range(q//2):
            row=sum(1<<order[(2*j+k)%q] for k in range(w));F[w].extend([row,row])
        bridge_c2(a,F,O)
        r=3*s-1;K=0
        while r>2*s: r=4*s-1-4*s*s//r;K+=1
        print('PASS tight c=2 bridge b=%d s=%d scalar p=%d'%(b,s,2*K+3),flush=True)
