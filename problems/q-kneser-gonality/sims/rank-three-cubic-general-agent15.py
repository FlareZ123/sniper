#!/usr/bin/env python3
"""Exact coefficient checks and finite-field diagnostics for general radical-independent cubic skew."""
from itertools import product
import random
import sympy as sp

v,w,a,b,c,d,k0,k1,k2=sp.symbols('v w a b c d k0 k1 k2')
A=sp.Matrix([[0,-v,-w],[v,a,b],[w,c,d]])
K=sp.Matrix([[0,k2,-k1],[-k2,0,k0],[k1,-k0,0]])
S=sp.Matrix([[a,(b+c)/2],[(b+c)/2,d]])
z=sp.Matrix([w,-v]);h=sp.Matrix([k1,k2])
assert sp.expand(A.det()-(z.T*S*z)[0])==0
assert sp.expand(sp.trace(K.adjugate()*A)-(h.T*S*h)[0])==0
assert sp.expand(sp.trace(A.adjugate()*K)-2*(h.T*S*z)[0])==0
x,y,t0,t1,s0,s1,s2,r,V=sp.symbols('x y t0 t1 s0 s1 s2 r V')
g=sp.Matrix([x,y]);v3=sp.Matrix([t0,t1]);J=sp.Matrix([[0,1],[-1,0]]);Sg=sp.Matrix([[s0,s1],[s1,s2]])
F=sp.BlockMatrix([[sp.zeros(1,1),(V*g-v3).T],[V*g+v3,V*Sg+r*J]]).as_explicit()
expr=V*((V*V*(g.T*Sg.adjugate()*g)[0]-(v3.T*Sg.adjugate()*v3)[0])+2*r*(g.T*J.adjugate()*v3)[0])
assert sp.expand(F.det()+expr)==0
print('PASS: adapted coefficient and singularity identities',flush=True)

q=5;Z=()
def trim(a):
    a=[x%q for x in a]
    while a and not a[-1]:a.pop()
    return tuple(a)
def add(a,b):return trim((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def sc(a,c):return trim(x*c for x in a)
def sub(a,b):return add(a,sc(b,-1))
def mul(a,b):
    if not a or not b:return Z
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def div(a,b):
    assert b
    a=list(a);out=[0]*max(0,len(a)-len(b)+1);iv=pow(b[-1],-1,q)
    while len(a)>=len(b):
        i=len(a)-len(b);c=a[-1]*iv%q;out[i]=c
        for j,x in enumerate(b):a[i+j]=(a[i+j]-c*x)%q
        while a and not a[-1]:a.pop()
    return trim(out),tuple(a)
def gcd(a,b):
    while b:a,b=b,div(a,b)[1]
    return sc(a,pow(a[-1],-1,q)) if a else Z
def gcds(a):
    h=Z
    for p in a:h=gcd(h,p)
    return h
def psum(a):
    r=Z
    for p in a:r=add(r,p)
    return r
def der(a):return trim(i*a[i] for i in range(1,len(a)))
def det2(a,b,c,d):return sub(mul(a,d),mul(b,c))
def adj3(M):
    return [[sc(det2(*(M[r][c] for r in range(3) if r!=j for c in range(3) if c!=i)),(-1)**(i+j)) for j in range(3)] for i in range(3)]

zero=(0,0,0);one=(1,0,0)
def fa(a,b):return tuple((a[i]+b[i])%q for i in range(3))
def fs(a,c):return tuple(x*c%q for x in a)
def fm(a,b):
    v=[0]*5
    for i,j in product(range(3),repeat=2):v[i+j]+=a[i]*b[j]
    for k in (4,3):v[k-3]-=v[k];v[k-2]-=v[k]
    return tuple(x%q for x in v[:3])
def fp(a,k):
    r=one
    while k:
        if k&1:r=fm(r,a)
        k//=2
        if k:a=fm(a,a)
    return r
def fsum(a):
    r=zero
    for x in a:r=fa(r,x)
    return r
def split(a):return (a,fp(a,q),fp(a,q*q))
def tr(a):
    r=fsum(split(a));assert r[1:]==(0,0);return r[0]
E=list(product(range(q),repeat=3));T=[a for a in E if a!=zero and tr(a)==0]
u=T[0];v=next(a for a in T if a not in {fs(u,c) for c in range(q)})
basis=(one,u,v);coords={fsum(fs(a,c) for a,c in zip(basis,z)):z for z in E}
assert len(coords)==q**3
P=[split(a) for a in basis]
def G(a):
    a=split(a);l=[fsum((fs(a[i],-1),fs(a[(i+1)%3],2),fs(a[(i+2)%3],-1))) for i in range(3)]
    H=[[zero,l[2],l[1]],[l[2],zero,l[0]],[l[1],l[0],zero]]
    M=[[fsum(fm(fm(P[i][r],H[r][s]),P[j][s]) for r,s in product(range(3),repeat=2)) for j in range(3)] for i in range(3)]
    assert all(x[1:]==(0,0) for row in M for x in row)
    return [[x[0] for x in row] for row in M]
G0,G1=G(u),G(v);Gm=[[trim((G0[i][j],G1[i][j])) for j in range(3)] for i in range(3)]
assert not Gm[0][0]
V=trim((-3*tr(fm(u,u))*pow(2,-1,q),-3*tr(fm(u,v)),-3*tr(fm(v,v))*pow(2,-1,q)))
assert len(V)==3 and all(sum(V[i]*t**i for i in range(3))%q for t in range(q))
g=(Gm[0][1],Gm[0][2]);Sg=[[Gm[i][j] for j in (1,2)] for i in (1,2)]
assert len(det2((g[0]+(0,0))[:1],(g[0]+(0,0))[1:2],(g[1]+(0,0))[:1],(g[1]+(0,0))[1:2]))
Sa=[[Sg[1][1],sc(Sg[0][1],-1)],[sc(Sg[1][0],-1),Sg[0][0]]]
def quad(x):return psum(mul(mul(x[i],Sa[i][j]),x[j]) for i,j in product(range(2),repeat=2))
Q3=quad(g);V2Q3=mul(mul(V,V),Q3)
def wedge(vv):return sub(mul(g[1],vv[0]),mul(g[0],vv[1]))
def construct(vv):
    dd=wedge(vv)
    if not dd:return None
    r,rem=div(sub(quad(vv),V2Q3),sc(dd,2))
    if rem or len(r)>4:return None
    a=[sub(mul(V,g[i]),vv[i]) for i in range(2)]
    c=[add(mul(V,g[i]),vv[i]) for i in range(2)]
    F=[[Z,a[0],a[1]],[c[0],mul(V,Sg[0][0]),add(mul(V,Sg[0][1]),r)],[c[1],sub(mul(V,Sg[1][0]),r),mul(V,Sg[1][1])]]
    return F,r,a,c
def primitive(v):
    h=gcds(v);assert h
    return [div(a,h)[0] for a in v]
Bmul=[[trim((coords[fm(u,basis[j])][i],coords[fm(v,basis[j])][i])) for j in range(3)] for i in (1,2)]
def mob(p):return [[p[i+1],psum(mul(Bmul[i][j],p[j]) for j in range(3))] for i in range(2)]
def differential(F):
    adj=adj3(F)
    assert all(not psum(mul(F[i][k],adj[k][j]) for k in range(3)) for i,j in product(range(3),repeat=2))
    p=primitive(next([adj[i][j] for i in range(3)] for j in range(3) if any(adj[i][j] for i in range(3))))
    t=primitive(next(row for row in adj if any(row)))
    if not any(p[1:]) or not any(t[1:]):return False
    P,T=mob(p),mob(t)
    assert det2(*sum(P,[])) and det2(*sum(T,[]))
    PA=[[P[1][1],sc(P[0][1],-1)],[sc(P[1][0],-1),P[0][0]]]
    C=[psum(mul(T[i][k],PA[k][j]) for k in range(2)) for i,j in product(range(2),repeat=2)]
    assert any(sub(mul(der(a),b),mul(a,der(b))) for a,b in product(C,repeat=2)),(p,t,C)
    return True
def hdeg(v,degree=3):
    return len(gcds(v))-1+degree-max(len(x)-1 for x in v)
count=0
for vals in product(range(q),repeat=4):
    v1=(trim(vals[:2]),trim(vals[2:]));vv=tuple(mul(V,a) for a in v1)
    obj=construct(vv)
    if obj is None:continue
    F,r,a,c=obj
    if not div(r,V)[1]:continue
    assert differential(F);count+=1
assert count
print(f'PASS: q=5, {count} singular non-V-divisible residual-skew examples with divisible coupling; all projective derivatives nonzero',flush=True)
rng=random.Random(153);counts={};N=40000
for _ in range(N):
    vv=tuple(trim(rng.randrange(q) for i in range(4)) for j in range(2))
    if not any(div(a,V)[1] for a in vv):continue
    obj=construct(vv)
    if obj is None:continue
    F,r,a,c=obj
    assert differential(F)
    k=(hdeg(a),hdeg(c));assert sum(k) in (1,4)
    counts[k]=counts.get(k,0)+1
assert counts and all(any(k[i]==j for k in counts for i in range(2)) for j in (1,2))
print(f'PASS: q=5, {N} seeded couplings, singular nondivisible gcd profiles {sorted(counts.items())}; all projective derivatives nonzero',flush=True)
