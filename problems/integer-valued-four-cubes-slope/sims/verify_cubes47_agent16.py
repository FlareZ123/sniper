#!/usr/bin/env python3
"""Exact degree-47 exclusion for four integer-valued cubes; stdlib only.

Checks finite Mahler coefficient bounds, simultaneous weighted coefficient
lattices, and the final F_3 polynomial residue obstruction. Mathematical
reductions are in degree47-gauss-lattice-agent16.md.
"""
from fractions import Fraction as F
from math import comb, ceil, factorial
from itertools import product, combinations_with_replacement

D=47
INF=10**9

def vp(n):
    if n==0: return INF
    n=abs(n); v=0
    while n%3==0: n//=3; v+=1
    return v

def val(a):
    return INF if not a else vp(a.numerator)-vp(a.denominator)

# Coefficients of binomial(x,j), exactly.
B=[[F(1)]]
for j in range(1,D+1):
    f=[F(0)]*(j+1)
    for k,a in enumerate(B[-1]):
        f[k]-=a*(j-1)/j; f[k+1]+=a/j
    B.append(f)
B=[f+[F(0)]*(D+1-len(f)) for f in B]

def block_basis(t,strong):
    # Mahler coefficients with indices 9t,...,9t+8 (truncated at D).
    # Conditions for t>=1: evaluation at low residues 0 and 1 is zero.
    # For 27<=index<54, each f_i has the two extra residue constraints
    # at 2 and 8. The sum auxiliary polynomial only has the first two.
    J=list(range(9*t,min(D+1,9*t+9)))
    residues=[] if t==0 else [0,1]
    if strong and t>=3: residues += [2,8]
    rows=[[int(i==j) for i in J] for j in J]
    for a in residues:
        z=[sum(comb(a,j-9*t)*c for j,c in zip(J,row))%3 for row in rows]
        p=next((i for i,x in enumerate(z) if x),None)
        if p is None: continue
        for i in range(len(rows)):
            if i!=p:
                c=z[i]*z[p]%3
                rows[i]=[x-c*y for x,y in zip(rows[i],rows[p])]
        rows[p]=[3*x for x in rows[p]]
    for row in rows:
        assert all(sum(comb(a,j-9*t)*c for j,c in zip(J,row))%3==0 for a in residues)
        yield [sum((c*B[j][k] for j,c in zip(J,row)),F(0)) for k in range(D+1)]

strong=[f for t in range(D//9+1) for f in block_basis(t,True)]
weak=[f for t in range(D//9+1) for f in block_basis(t,False)]
assert len(strong)==len(weak)==D+1
v=[min(val(f[k]) for f in strong) for k in range(D+1)]
# S=x+3 binomial(x,9)+3h, with h in the weak homogeneous lattice.
w=[min(val(F(int(k==1))+3*B[9][k]),*(1+val(f[k]) for f in weak)) for k in range(D+1)]

# A14 necessary conditions: reduced s>4/3, denominator divisible by 3,
# critical U_i supported in degree multiples of e, defect nonzero.
candidates=sorted({F(a,k) for k in range(3,D+1) for a in range(1,-v[k]+1)
                   if F(a,k)>F(4,3) and F(a,k).denominator%3==0})
remaining=[]
for s in candidates:
    e=s.denominator; m=ceil(s)
    U={k//e for k in range(e,D+1,e) if v[k]+s*k<=0}
    M={a+b for a in U for b in U}|{a+b+c for a in U for b in U for c in U}
    # The additional Gauss-radius bound is v3(S_k)>=2-m*k,
    # except k=1,m=2, when v3(S_1)=-1.
    V={3*k//e for k in range(1,D+1)
       if (s*k-F(1,3)).denominator==1
       and max(w[k], -1 if k==1 and m==2 else 2-m*k)+s*k<=F(1,3)}
    if M&V: remaining.append((s,sorted(U),sorted(M&V)))
assert remaining==[(F(17,12),[1],[2]),(F(14,9),[1],[2]),(F(5,3),[1,2],[5])],remaining
print('candidate slopes and possible defect degrees:',remaining)

# Simultaneously impose all weighted coefficient bounds on the Mahler lattice.
# Work modulo 3^(T+1), enough to determine every normalized leading residue.
T=vp(factorial(D)); mod=3**(T+1)

def encode(f):
    return [a.numerator*3**(T-vp(a.denominator))*pow(a.denominator//3**vp(a.denominator),-1,mod)%mod for a in f]

def leading_support(s):
    rows=[encode(f) for f in strong]
    for k in range(1,D+1):
        b=T+ceil(-s*k)
        if b<=0: continue
        q=3**b
        p=min(range(len(rows)),key=lambda i:vp(rows[i][k]%q))
        z=vp(rows[p][k]%q)
        if z>=b: continue
        d=3**z; scale=q//d; pivot=rows[p]
        inv=pow(pivot[k]//d,-1,scale)
        for i,r in enumerate(rows):
            if i!=p:
                assert r[k]%d==0
                c=r[k]//d*inv%scale
                if c: rows[i]=[(a-c*x)%mod for a,x in zip(r,pivot)]
        rows[p]=[a*scale%mod for a in pivot]
    out=[]
    for k in range(1,D+1):
        b=T+ceil(-s*k)
        if b<0: continue
        assert all(r[k]%3**b==0 for r in rows)
        if any(r[k]//3**b%3 for r in rows): out.append(k)
    return out

for s,_,_ in remaining[:2]:
    supp=leading_support(s)
    assert not any(k%s.denominator==0 for k in supp),(s,supp)
    print('simultaneous lattice excludes',s,'normalized support',supp)
assert leading_support(F(5,3))==list(range(1,8))
print('5/3 normalized leading support: degrees 1 through 7')

# At s=5/3, let F_i(t)=A_i(w)+pi*t^2 B_i(w)+pi^2*t C_i(w),
# w=t^3, pi^3=3. A_i(0)=1 modulo 3; deg A<=2, deg B<=1.
# Need sum A_i=1, nonzero M supported only at degree 5,
# sum B_i = -[w^5]M*w, and sum A_i^2 B_i=0 over F_3.

def add(*ps):
    return tuple(sum(p[k] if k<len(p) else 0 for p in ps)%3 for k in range(max(map(len,ps))))
def neg(p):return tuple(-x%3 for x in p)
def mul(*ps):
    out=(1,)
    for p in ps:
        q=[0]*(len(out)+len(p)-1)
        for i,a in enumerate(out):
            for j,b in enumerate(p):q[i+j]=(q[i+j]+a*b)%3
        out=tuple(q)
    return out
def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return tuple(p)

As=[(1,)+p for p in product(range(3),repeat=2)]
Bs=list(product(range(3),repeat=2))
seen=0; matching=0
for A in combinations_with_replacement(As,4):
    if trim(add(*A))!=(1,):continue
    X,Y,Z=add(A[0],A[1],(1,)),add(A[0],A[2],(1,)),add(A[1],A[2],(1,))
    M=trim(add(mul(X,X),mul(Y,Y),mul(Z,Z),neg(mul(X,Y,Z))))
    if len(M)!=6 or any(M[:5]):continue
    seen+=1; target=(0,-M[5]%3)
    for Bs0 in product(Bs,repeat=4):
        if add(*Bs0)!=target:continue
        matching+=1
        assert not all(c==0 for c in add(*(mul(a,a,b) for a,b in zip(A,Bs0)))),(A,Bs0)
assert seen==2 and matching==1458,(seen,matching)
print('two A configurations; all',matching,'B configurations excluded')
print('PASS: 3 divides P for max degree <= 47')
