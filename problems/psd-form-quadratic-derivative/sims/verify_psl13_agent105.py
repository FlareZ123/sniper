#!/usr/bin/env python3
"""Exact PSL(2,13) conference-eigenspace Laplacian certificate, stdlib only.
All computations in Q(sqrt(13)); signs certified by rational square comparisons.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter

class K:
    __slots__=('a','b')
    def __init__(self,a=0,b=0):
        if isinstance(a,K):self.a,self.b=a.a,a.b
        else:self.a,self.b=F(a),F(b)
    def __add__(x,y):
        y=K(y);return K(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return K(-x.a,-x.b)
    def __sub__(x,y):return x+-K(y)
    def __rsub__(x,y):return K(y)+-x
    def __mul__(x,y):
        y=K(y);return K(x.a*y.a+13*x.b*y.b,x.a*y.b+x.b*y.a)
    __rmul__=__mul__
    def __truediv__(x,y):
        y=K(y);n=y.a*y.a-13*y.b*y.b
        assert n;return x*K(y.a/n,-y.b/n)
    def __rtruediv__(x,y):return K(y)/x
    def __pow__(x,n):
        assert n>=0
        r=K(1)
        for _ in range(n):r*=x
        return r
    def __eq__(x,y):
        y=K(y);return (x.a,x.b)==(y.a,y.b)
    def __bool__(x):return bool(x.a or x.b)
    def sign(x):
        a,b=x.a,x.b
        if not a:return (b>0)-(b<0)
        if not b or (a>0)==(b>0):return (a>0)-(a<0)
        return ((a*a>13*b*b)-(a*a<13*b*b))*((a>0)-(a<0))
    def __repr__(x):return f'({x.a},{x.b})'
s=K(0,1)
q=13;n=14;I=range(n);qr={i*i%q for i in range(1,q)}
def chi(t):return 0 if t%q==0 else 1 if t%q in qr else -1
v=[(t,1) for t in range(q)]+[(1,0)]
C=tuple(tuple(chi(a*d-b*c) for c,d in v) for a,b in v)
assert all(sum(C[i][k]*C[k][j] for k in I)==13*(i==j) for i in I for j in I)
assert all(C[i][i]==0 for i in I)
# Eigenspaces +/- sqrt(13) have dimension 7 from trace zero and C^2=13I.
P=tuple(tuple(K(int(i==j),F(C[i][j],13))/2 for j in I) for i in I)
# Signed action of each determinant-one projective transformation.
def mat_action(a,b,c,d):
    p=[];t=[]
    for x,y in v:
        X=(a*x+b*y)%q;Y=(c*x+d*y)%q
        if Y:p.append(X*pow(Y,-1,q)%q);t.append(chi(Y))
        else:p.append(q);t.append(chi(X))
    return tuple(p),tuple(t)
G=set()
for a,b,c,d in product(range(q),repeat=4):
    if (a*d-b*c)%q==1:G.add(mat_action(a,b,c,d))
assert len(G)==1092
for p,t in G:
    assert all(t[i]*t[j]*C[p[i]][p[j]]==C[i][j] for i in I for j in I)
# Both eigenspaces are exchanged by an orthogonal signed map of nonsquare determinant.
p,t=mat_action(2,0,0,1)
assert all(t[i]*t[j]*C[p[i]][p[j]]==-C[i][j] for i in I for j in I)
# Trace on the + eigenspace: tr(Pg) = sum_i t_i P_(i,p_i).
def comp(g,h):
    p,t=g;r,u=h
    return tuple(p[j] for j in r),tuple(u[i]*t[r[i]] for i in I)
identity=(tuple(I),(1,)*n)
T=[K() for _ in range(7)]
for g in G:
    p=identity;tr=[K(7)]
    for j in range(1,7):
        p=comp(p,g);perm,sgn=p
        tr.append(sum(sgn[i]*P[i][perm[i]] for i in I))
    h=[K(1)]
    for d in range(1,7):h.append(sum(tr[k]*h[d-k] for k in range(1,d+1))/d)
    for d,x in enumerate(h):T[d]+=x
assert T==[K(1092*k) for k in (1,0,1,0,2,0,4)]
print('PASS exact Molien dimensions 1,0,1,0,2,0,4 for both eigenspaces')
# Sign-vector upper bound on the l1 norm squared, hence lower quartic bound.
hist=Counter()
for z0 in product((-1,1),repeat=13):
    z=(1,)+z0;hist[sum(z[i]*C[i][j]*z[j] for i in I for j in I)]+=1
assert sorted(hist.items())==[(-42,78),(-38,182),(-26,742),(-22,910),(-10,1092),(-6,1092),(6,1092),(10,1092),(22,910),(26,742),(38,182),(42,78)]
lo=F(779,10000);hi=F(7,26)
assert (1/(7+21/s)-lo).sign()>0
print('PASS 8192 sign vectors: exact quartic profile lower bound 779/10000')
# A normalized homogeneous evaluation on E+: use y=(sqrt(13)I+C)z (twice sqrt(13) times projection).
def profile(z):
    y=[s*z[i]+sum(C[i][j]*z[j] for j in I) for i in I]
    assert all(sum(C[i][j]*y[j] for j in I)==s*y[i] for i in I)
    r=sum(t*t for t in y);assert r.sign()>0
    return [K(1),sum(t**4 for t in y)/r**2,sum(t**6 for t in y)/r**3,s*sum(C[i][j]*y[i]**3*y[j]**3 for i in I for j in I)/r**3]
# Four endpoint support seeds; they were selected numerically, all replay is algebraic.
low_seeds=[
(0,34,26,-26,-34,0,0,-26,-26,0,26,26,0,0),
(-21,-3,7,-33,-26,1,-29,-33,10,-2,-23,14,15,-34),
(-31,2,31,-3,-34,-20,1,-1,-22,-33,-2,29,1,-23),
(-13,32,27,1,-8,0,20,13,-32,-29,26,21,-28,9)]
high_seeds=[
(0,1,0,0,0,0,0,0,0,0,0,0,0,0),
(0,0,0,0,1,0,0,0,0,0,-1,0,0,0),
(1,0,1,0,0,0,0,0,1,0,0,0,-1,0),
(0,0,0,0,1,1,0,0,1,0,0,0,-1,0)]
def solve(M,b):
    rows=[list(r)+[t] for r,t in zip(zip(*M),b)]
    for i in range(len(b)):
        j=next(j for j in range(i,len(b)) if rows[j][i]);rows[i],rows[j]=rows[j],rows[i]
        piv=rows[i][i];rows[i]=[x/piv for x in rows[i]]
        for j in range(len(b)):
            if i==j:continue
            v=rows[j][i];rows[j]=[x-v*y for x,y in zip(rows[j],rows[i])]
    w=[r[-1] for r in rows]
    assert all(sum(u*c for u,c in zip(w,r))==t for r,t in zip(zip(*M),b))
    return w

def target(a):return [K(1),K(F(6+30*a,66)),K(F(15*a,66)),K(F(9+69*a,66))]
for a,seeds in [(lo,low_seeds),(hi,high_seeds)]:
    M=[profile(z) for z in seeds];w=solve(M,target(a))
    assert all(u.sign()>0 for u in w) and sum(w)==1
    # Loose exact rational intervals useful for reading certificate.
    print('PASS endpoint',a,'4 exact moment equations; weights bracketed in thousandths:')
    out=[]
    for u in w:
        k=max(k for k in range(1001) if (u-F(k,1000)).sign()>=0)
        assert (F(k+1,1000)-u).sign()>0;out.append((k,k+1))
    print(out)
# The four linearly independent columns at either endpoint prove basis independence.
# P_ii=1/2, P_ij=C_ij/(2s); tr(C)=0; Cx=sx.
# For R=||x||^2, A=sum x_i^4, B=sum x_i^6, D=s sum C_ij x_i^3 x_j^3:
# Delta R^3=66 R^2, Delta(RA)=6R^2+30A, Delta B=15A, Delta D=9R^2+69A.
# These analytic derivative and ETF Bessel identities are proved in accompanying note.
print('PASS full exact PSL(2,13) finite certificate')
