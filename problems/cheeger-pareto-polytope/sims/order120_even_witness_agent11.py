#!/usr/bin/env python3
"""Fixed explicit all-even-s cut certificate. Agent11.
No breakpoint search, optimizer, or graph subset enumeration.
A table entry is mu=2 lambda; '*' is the parity-only expansion case.
We independently derive the Q component cost table (c0,c1,c2) and
check the affine lower bound for every labeled root selection.
"""
from itertools import product, combinations

TABLE = """
0000 | 0 0 0 0 | 0 0 0 0
0001 | 0 0 0 0 | 0 0 0 0
0002 | 0 0 0 0 | 0 0 0 0
0003 | 0 0 0 0 | 0 0 0 0
0011 | 0 0 0 1 | 0 0 0 0
0012 | 0 0 0 0 | 0 0 0 0
0013 | 0 2 0 8* | 0 0 0 0
0022 | 0 0 0 0 | 0 0 0 0
0023 | 0 0 0 6 | 0 0 0 0
0033 | 0 8* 4* 12 | 0 0 0 2
0111 | 0 1 0 4 | 0 0 0 0
0112 | 0 0 0 3 | 0 0 0 0
0113 | 0 4 2 7 | 0 0 0 0
0122 | 0 0 0 2 | 0 0 0 0
0123 | 0 3 1 6 | 0 0 0 0
0133 | 6 7 5 11 | 0 0 0 1
0222 | 0 0 0 0 | 0 0 0 0
0223 | 0 2 1 4 | 0 0 0 0
0233 | 4* 6 4 10 | 0 0 0 1
0333 | 12 10 10 11 | 0 0 0 2
1111 | 0 3 1 5 | 0 0 0 0
1112 | 0 2 0 4 | 0 0 0 0
1113 | 1 5 3 9 | 0 0 0 0
1122 | 0 1 0 4 | 0 0 0 0
1123 | 0 4 2 6 | 0 0 0 0
1133 | 4 8 5 11 | 0 0 0 2
1222 | 0 0 0 3 | 0 0 0 0
1223 | 0 3 2 6 | 0 0 0 0
1233 | 3 6 4 10 | 0 0 0 1
1333 | 6 10 7 12 | 0 0 0 2
2222 | 0 0 0 2 | 0 0 0 0
2223 | 0 2 1 5 | 0 0 0 0
2233 | 3 5 4 8 | 0 0 0 0
2333 | 5 9 6 11 | 0 0 0 2
3333 | 8 11 9 12 | 0 1 0 3
"""
rows={}
for line in TABLE.strip().splitlines():
    p, e, m=map(str.strip,line.split('|'))
    assert p not in rows
    rows[p]=[e.split(),m.split()]
assert len(rows)==35
checks=[0,0]
parity=set()
for ps in product(range(4),repeat=4):
    p=''.join(map(str,sorted(ps)))
    for h in range(4):
        states=(*ps,h)
        root_count=sum(x.bit_count() for x in states)
        root_cut=sum(x in (1,2) for x in states)
        for k,(a,b) in enumerate(((2,3),(1,0))):
            token=rows[p][k][h]
            star=token.endswith('*')
            mu=int(token.rstrip('*'))
            assert mu>=0
            A=-15*mu
            B=2*a*root_cut+(mu-2*b)*root_count
            if k==1:A-=24*(h&1)+12*(h>>1)
            for i,t in enumerate(states):
                q=min(2*a*t.bit_count(),2*a*(2-t.bit_count())+mu-2*b)
                A+=(2 if i==4 else 4)*q
                B-=2*q
            for i,j in combinations(range(4),2):
                np=sum(t&1 for t in (ps[i],ps[j],h))
                nm=sum(t>>1 for t in (ps[i],ps[j],h))
                c0=2*np+nm
                c1=min(4+nm,7-nm)
                c2=9-c0
                A+=min(2*a*c0,2*a*c1+mu-2*b,2*a*c2+2*(mu-2*b))
            assert A>=0,(ps,h,k,mu,A,B)
            if star:
                assert k==0 and mu>=2 and 2*A+B>=-2
                parity.add((p,h))
            else:assert 2*A+B>=0,(ps,h,k,mu,A,B)
            checks[k]+=1
assert checks==[1024,1024]
assert parity=={('0013',3),('0033',1),('0033',2),('0233',0)}
print("PASS: fixed exact witnesses, 1024 labeled root selections each for expansion/mass, four parity orbits")
