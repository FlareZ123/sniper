"""Exact finite diagnostics for the two index-nine closure proofs.

Tests the universal seven-vector alternating form quotient, the rank-two
orbit arithmetic, and a literal affine root count in the identity-action
cyclotomic case. Not a substitute for the analytic group reductions.
"""
from itertools import combinations, product
F=range(3)
n=7
# b, bX, bX^2, bY, bXY, bX^2Y, a, with aX=0,aY=bX^2,bY^2=0.
X=[1,2,None,4,5,None,None]
Y=[3,4,5,None,None,None,2]
pairs=list(combinations(range(n),2)); idx={p:i for i,p in enumerate(pairs)}
def add(row,i,j):
    if i is None or j is None or i==j:
        return
    if i<j: row[idx[i,j]]+=1
    else: row[idx[j,i]]-=1
A=[]
for T in (X,Y):
    for i in range(n):
        for j in range(i,n):
            row=[0]*len(pairs)
            add(row,T[i],j); add(row,i,T[j])
            A.append([v%3 for v in row])
r=0; piv=[]
for c in range(len(pairs)):
    p=next((k for k in range(r,len(A)) if A[k][c]),None)
    if p is None: continue
    A[r],A[p]=A[p],A[r]
    v=pow(A[r][c],-1,3)
    A[r]=[v*x%3 for x in A[r]]
    for k in range(len(A)):
        if k!=r and A[k][c]:
            v=A[k][c]
            A[k]=[(x-v*y)%3 for x,y in zip(A[k],A[r])]
    piv.append(c); r+=1
free=[i for i in range(len(pairs)) if i not in piv]
assert [pairs[i] for i in free]==[(0,1),(0,3),(0,6)]
# Check the only possibly nonzero matrix entries are these free variables.
for c in piv:
    assert all(A[piv.index(c)][k]==0 for k in free)
print("seven-vector skew form: exactly 3 free entries, alternating rank <=2")

# Cyclotomic f=2 counts on coordinates b,e,v1,v2 modulo the center.
# T_x has e-shift b+phi(v), chi_x=1; T_y is central, chi_y=0.
# Literal all nonzero phi and lambda detecting ker(phi).
count=0
for phi in product(F,repeat=2):
    if phi==(0,0): continue
    def ph(v):return sum(x*y for x,y in zip(phi,v))%3
    L=[v for v in product(F,repeat=2) if ph(v)==0]
    for lam in product(F,repeat=2):
        if not any(sum(x*y for x,y in zip(lam,v))%3 for v in L):
            continue
        coords=list(product(F,repeat=4)) # b,e,v1,v2
        h=[a for a in coords if ph(a[2:])==0]
        k=[c for c in coords if c[0]==0 and (c[0]+ph(c[2:]))%3==0]
        assert len(h)==27 and len(k)==9
        for c in k:
            # Inner symplectic shift vanishes on the line.
            assert all((c[2]*v[1]-c[3]*v[0])%3==0 for v in L)
        assert len(h)*len(k)==243
        count+=1
print("cyclotomic affine count:",count,"nonzero functional pairs, 243 core tuples each")

for t in range(4,101):
    l=t-1; s=t+1
    assert l*l+4*l==s*s-4
    assert 4*3**(t*t+5)<3**(t*t+7)<3**(s*s)
    # Exact projection cancellation with n=3 n_c.
    for n_c in (0,27,81,243):
        n=3*n_c
        count_lifts=n_c*3**(2*l)+n*(3**(2*l)-1)*3**(2*l-1)
        assert 3*count_lifts==n*3**(4*l)
print("orbit and square-divisibility arithmetic passed")
