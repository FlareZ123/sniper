#!/usr/bin/env python3
"""Exact fourth-order cutoffs and eighth-order Euler tail certificates.
Requires SymPy; reads D8.terms and U8.terms from the GMP determinant replay.
No sampled inequalities, roots, or floating-point decisions.
"""
from itertools import permutations
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

R,Q,T=ring('Q,T',ZZ)
q=1+Q
L1=(1+8*Q)*q**5+(4+4*Q)*q**4*T+3*q**3*T*T
L2=(1+13*Q)*q**6+(4+8*Q)*q**5*T+4*q**4*T*T
G1=13*q**6+12*q**5*T+6*q**4*T*T
G2=32*q**7+32*q**6*T+16*q**5*T*T

def pref(u, label):
    """For each T degree, Abel partial sums in Q; strict at Q=1,T=1."""
    assert u and sum(u.values())>0,label
    qmax=max(i for i,j in u);tmax=max(j for i,j in u)
    count=0
    for t in range(tmax+1):
        c=0
        for i in range(qmax+1):
            c+=u.get((i,t),0)
            assert c>=0,(label,i,t)
            count+=c>0
    print(label,'terms',len(u),'positive cumulative sums',count,flush=True)

def shifted4(s):
    S,X,Y,Z=ring('Q,T,Z',ZZ);qq=1+X
    h=[S.one,S.one]
    for n in range(2,s+7):
        a=S.one
        for j in range(1,n):a*=Z+Y*qq**j+qq**n-qq**j
        h.append(a)
    f=S.zero
    for p in permutations(range(4)):
        a=S.one
        for i,j in enumerate(p):a*=h[s+i+j]
        f+=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))*a
    d=max(k for i,j,k in f)
    assert d==4*s+4
    A=[R.zero for _ in range(d+1)]
    for (i,j,k),v in f.items():A[k][i,j]=-v
    return A

def scaled_neg_at(A,L):
    d=len(A)-1;u=A[d]
    for k in range(d-1,-1,-1):u=u*L+Q**(d-k)*A[k]
    return u

for s,L,G in [(1,L1,G1),(2,L2,G2)]:
    A=shifted4(s)
    pref(scaled_neg_at(A,L),'small-Q shifted-four cutoff '+str(s))
    V=scaled_neg_at(A,G)
    assert V and all(c>0 for c in V.values())
    print('global shifted-four cutoff',s,'positive terms',len(V),flush=True)

def tail(kind,a,b):
    A=[R.zero for _ in range(64)]
    with open(kind+'8.terms') as f:
        for l in f:
            i,t,j,c=map(int,l.split())
            if j<29:continue
            for k,m in enumerate((1,a,b)):
                if m:A[j+k][i+k,t]=A[j+k].get((i+k,t),0)+m*c
    # In w=Qz, divide each coefficient by Q^(j-offset).
    # The common scalar Q^offset (offset=0 or 7) does not affect signs.
    offset=0 if kind=='D' else 7
    for j in range(32,64):
        if not A[j]:continue
        assert all(i>=j-offset for (i,t),c in A[j].items() if c)
        A[j]=R.from_dict({(i-j+offset,t):c for (i,t),c in A[j].items() if c})
    N=[R.from_dict({k:-c for k,c in p.items() if c<0}) for p in A]
    if kind=='D':
        for j in range(37,41):pref(A[j],'D positive tail '+str(j))
        pref(A[40]-2*L1*N[41]-3*L1**2*N[42],'D absorb 41,42')
        pref(A[43]-2*L1*N[44],'D absorb 44')
    else:
        for j in (35,36,37,39):pref(A[j],'U positive tail '+str(j))
        pref(A[37]-2*L2*N[38],'U absorb 38')

tail('D',6,14)
tail('U',2,0)
print('PASS exact cutoff and tail inequalities')
