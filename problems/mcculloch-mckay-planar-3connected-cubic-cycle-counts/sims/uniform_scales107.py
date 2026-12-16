"""Exact certificates for factor-5 macro and variable-scale interval centers.
Run next to matched_poles96.py. Only standard library.
"""
from fractions import Fraction
from matched_poles96 import V, T, U0, tri, state, independently_check, adj, C, PAIRS

def perm(p, order):
    return (*p[:3], tuple(p[3][i] for i in order))

def W(p):
    return tri(perm(tri(perm(p, (2,0,1)), V, T), (1,2,0)), V, V)

S4=tri(tri(T,V,V),V,V)
S7=tri(V,V,tri(V,T,T,(0,2,1)),(1,2,0))
S12=tri(V,V,tri(V,T,tri(V,V,T),(0,2,1)),(1,2,0))
for seed in (S4,S7,S12):
    a,b,t,d=state(seed)
    p=W(seed)
    assert state(p)==(2*(5*t+1),2*(5*t+1),5*t+1,d+9*t+1)
    independently_check(p)

# All ports in increasing order of neighbors.
chain={1:4,5:7,6:7,2:12}; scale=0; line=set(chain)|{scale}
units=set(adj)-line
assert len(units)==7

def coeff(cy):
    k=1
    for j,i in enumerate(cy):
        ports=sorted(adj[i]); pair=tuple(sorted((ports.index(cy[j-1]),ports.index(cy[(j+1)%len(cy)]))))
        k*=((2,2,1) if i in line else (13,24,24))[PAIRS.index(pair)]
    return k

A=sum(coeff(cy) for cy in C if line<=set(cy))
B=sum(coeff(cy) for cy in C if set(chain)<=set(cy) and scale not in cy)
assert A>0
K=Fraction(A)*Fraction(17,4)
for seed in chain.values(): K*=Fraction(7*seed+2,7)
assert (A,B,K)==(128009606712,154444706,Fraction(3650829503090005080,2401))

def endpoint(n,m):
    ts=chain.copy();ds={1:6,5:12,6:12,2:23};L=7
    for _ in range(n):
        L+=2*sum(ts.values())
        for i in chain:ds[i]+=16*ts[i]+2;ts[i]=8*ts[i]+2
    s,d=4,6
    for _ in range(m): d+=9*s+1;s=5*s+1
    ts[scale]=s
    base=sum(ds.values())+d+7*22
    for cy in C:
        k=coeff(cy)
        for i in cy:
            if i in line:k*=ts[i]
        base+=k
    return base,base+L

print('A, B, K:',A,B,K)
for n in (0,1,2,5,10):
    for m in (0,1,2,5,10):
        lo,hi=endpoint(n,m)
        assert hi-lo>=8**n-1
        lead=K*4096**n*5**m
        assert abs(Fraction(hi,1)/lead-1) <= 100*(Fraction(1,8**n)+Fraction(1,5**m))
        if n==m:print(n,m,lo,hi,hi-lo)
print('PASS: literal W graph certificates, exact core coefficients, interval endpoints')
