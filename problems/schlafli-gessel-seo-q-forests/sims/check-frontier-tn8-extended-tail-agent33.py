#!/usr/bin/env python3
"""Exact weighted-Abel cutoff/tail inequalities for 1 < q <= 5.
Input D8.terms, U8.terms from compute-frontier-tn8-agent10.cpp.
Requires SymPy. All arithmetic and decisions are integral.
"""
from itertools import permutations
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

R,Q,T=ring('Q,T',ZZ)
q=1+Q
L1=(1+8*Q)*q**5+(4+4*Q)*q**4*T+3*q**3*T*T
L2=(1+13*Q)*q**6+(4+8*Q)*q**5*T+4*q**4*T*T

def pref(u,label):
    n=max(i for i,j in u); m=max(j for i,j in u)
    power=[4**i for i in range(n+1)]; count=0; total=0
    for t in range(m+1):
        c=0
        for i in range(n+1):
            c+=u.get((i,t),0)*power[i]
            assert c>=0,(label,i,t)
            count+=c>0
        total+=c
    assert total>0,label
    print(label,'terms',len(u),'positive weighted prefixes',count,flush=True)

def shifted4(s):
    S,X,Y,Z=ring('Q,T,Z',ZZ); qq=1+X; h=[S.one,S.one]
    for n in range(2,s+7):
        a=S.one
        for j in range(1,n): a*=Z+Y*qq**j+qq**n-qq**j
        h.append(a)
    f=S.zero
    for p in permutations(range(4)):
        a=S.one
        for i,j in enumerate(p): a*=h[s+i+j]
        f+=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))*a
    d=max(k for i,j,k in f)
    assert d==4*s+4
    A=[R.zero for _ in range(d+1)]
    for (i,j,k),v in f.items(): A[k][i,j]=-v
    return A

def scaled_neg_at(A,L,den):
    d=len(A)-1; u=A[d]
    for k in range(d-1,-1,-1): u=u*L+(Q*den)**(d-k)*A[k]
    return u

pref(scaled_neg_at(shifted4(1),5*L1,2),'D fourth cutoff (5/2)L1/Q')
pref(scaled_neg_at(shifted4(2),2*L2,1),'U fourth cutoff 2L2/Q')

def tail(kind,mult,offset,start):
    A=[R.zero for _ in range(64)]; raw=0
    with open(kind+'8.terms') as f:
        for l in f:
            i,t,j,c=map(int,l.split()); raw+=1
            for k,m in enumerate(mult):
                if j+k>=start:
                    p=A[j+k]; key=(i+k,t)
                    p[key]=p.get(key,0)+m*c
    assert raw==(562369 if kind=='D' else 363563)
    for j in range(start,64):
        A[j]=R.from_dict({k:c for k,c in A[j].items() if c})
        if A[j]:
            assert all(i>=j-offset for i,t in A[j])
            A[j]=R.from_dict({(i-j+offset,t):c for (i,t),c in A[j].items()})
    N=[R.from_dict({k:-c for k,c in p.items() if c<0}) for p in A]
    if kind=='D':
        for j in (37,38,39,40,43): pref(A[j],'D positive tail '+str(j))
        pref(4*A[40]-20*L1*N[41]-75*L1**2*N[42],'D absorb 41,42')
        pref(2*A[43]-10*L1*N[44],'D absorb 44')
    else:
        for j in (35,36,37,39): pref(A[j],'U positive tail '+str(j))
        pref(A[37]-4*L2*N[38],'U absorb 38')

tail('D',[1,6,14],0,37)
tail('U',[1,2],7,35)
print('PASS extended exact cutoff and tail inequalities')
