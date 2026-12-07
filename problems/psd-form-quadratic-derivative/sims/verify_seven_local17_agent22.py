#!/usr/bin/env python3
"""Exact 17-dimensional seven-local SOS obstruction; no numerical tolerance."""
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations_with_replacement
from math import factorial

GROUPS = [list(range(0,3)), list(range(3,6)), list(range(6,11)), list(range(11,16))]
MASKS = [1]*3+[2]*3+[4]*5+[8]*5+[3]
M = len(MASKS)
assert M == 17

def mom(a,b,eps=F(0)):
    return (MASKS[a]&MASKS[b]).bit_count()+eps*(3 if a==b else 1)

def expand(rows):
    p=defaultdict(F)
    for c,u,w in rows:
        assert len(set(u)|{c})<=7 and w>0
        for i,a in u.items():
            for j,b in u.items():
                p[tuple(sorted((c,i,j)))]+=w*a*b
    return p

def loads(p,eps=F(0)):
    ans=[F(0)]*M
    for mon,a in p.items():
        for j in set(mon):
            e=mon.count(j); r=list(mon);r.remove(j)
            ans[j]+=a*2*e*(2*e-1)*mom(*r,eps)
    return ans

def projection(l):
    return [sum(l[j] for j,mask in enumerate(MASKS) if mask>>i&1) for i in range(4)]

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

def main():
    rows=[]
    for g in (0,1):
        c=GROUPS[g][0];u={i:F(4,7) for i in GROUPS[g]};u[c]=F(-3,7)
        u.update({GROUPS[1-g][0]:F(-9,7),6:F(-1),11:F(-1),16:F(2,7)})
        rows.append((c,u,F(1)))
    for g in (2,3):
        c=GROUPS[g][0];u={i:F(2,5) for i in GROUPS[g]};u[c]=F(-3,5)
        u.update({GROUPS[5-g][0]:F(-1),16:F(-3,4)})
        rows.append((c,u,F(8,5)))
    p=expand(rows);l=loads(p)
    assert projection(l)==[F(-16,35)]*2+[F(-14,25)]*2
    assert l[16]==F(-1472,245)
    delta=F(1,100);h=F(1,1000);T=-l[16]-delta
    transfer=(6,{0:F(1),3:F(1),16:F(-1),6:-h},T/(4*h))
    rows.append(transfer)
    p=expand(rows);l2=loads(p)
    d=[b-a for a,b in zip(l,l2)]
    expected=[F(0)]*M;expected[16]=T;expected[0]=expected[3]=-T;expected[6]=F(15,2)*h*T
    assert d==expected
    assert l2[16]==-delta
    assert projection(l2)==[F(-16,35)]*2+[F(-14,25)+F(15,2)*h*T,F(-14,25)]
    assert max(projection(l2))< -delta
    # Simultaneous cyclic rotations, order lcm(3,5)=15, make group loads uniform.
    averaged=[]
    for r in range(15):
        perm={16:16}
        for g in GROUPS:
            perm.update({j:g[(i+r)%len(g)] for i,j in enumerate(g)})
        for c,u,w in rows:
            averaged.append((perm[c],{perm[j]:a for j,a in u.items()},w/15))
    p=expand(averaged);l3=loads(p)
    assert projection(l3)==projection(l2)
    assert all(len(set(l3[j] for j in g))==1 for g in GROUPS)
    assert max(l3)==-delta
    print('strict loads:',l3[0],l3[3],l3[6],l3[11],l3[16])
    # P0 + eps ||x||^6: positive diagonal Gram on all cubic monomials.
    eps=F(1,10**12)
    for mon in combinations_with_replacement(range(M),3):
        k=6
        for j in set(mon): k//=factorial(mon.count(j))
        p[mon]+=eps*k
    l4=loads(p,eps)
    assert max(l4)<-delta/2
    for j,l in enumerate(l4):p[j,j,j]+=-l/(30*mom(j,j,eps))
    assert loads(p,eps)==[0]*M
    # Q kills mixed derivatives by sign parity; every ordered pair nonzero.
    assert all(p[tuple(sorted((i,i,j)))]!=0 for i in range(M) for j in range(M) if i!=j)
    B=[[30*p[i,i,i] if i==j else 2*p[tuple(sorted((i,i,j)))] for j in range(M)] for i in range(M)]
    for prime in (11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        if any(x.denominator%prime==0 for row in B for x in row):continue
        d=detmod(B,prime)
        if d:
            print('perturbed maximum load < -1/200; exact annihilation; 272 mixed witnesses;',f'pure minor det={d} mod {prime}; PASS')
            break
    else: raise AssertionError('no invertible minor')

if __name__=='__main__':main()
