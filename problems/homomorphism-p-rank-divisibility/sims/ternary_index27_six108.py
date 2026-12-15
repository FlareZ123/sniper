"""Exact finite diagnostics for the class-six deep-socle and radical-two arguments.
These do not replace the analytic group-theoretic proofs."""
from itertools import product
P=3
def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def sub(a,b): return tuple((x-y)%3 for x,y in zip(a,b))
def mul(c,a): return tuple(c*x%3 for x in a)
def unit(n,i): return tuple(int(i==j) for j in range(n))
def basis(vs,n):
    a=[list(v) for v in vs if any(v)]
    i=0
    for j in range(n):
        k=next((k for k in range(i,len(a)) if a[k][j]),None)
        if k is None: continue
        a[i],a[k]=a[k],a[i]
        a[i]=[(a[i][j]*x)%3 for x in a[i]]
        for k in range(len(a)):
            if k!=i and a[k][j]:
                c=a[k][j];a[k]=[(x-c*y)%3 for x,y in zip(a[k],a[i])]
        i+=1
    return tuple(tuple(x) for x in a[:i])
def span(vs,n):
    return {tuple(sum(c*v[j] for c,v in zip(cs,vs))%3 for j in range(n)) for cs in product(range(3),repeat=len(vs))}
def shift(v,t=1):
    return tuple(v[(j-t)%3] for j in range(3))
def trans(v,u):
    e,f,c=v[:3],v[3:6],v[6:]
    return e+tuple((f[j]+u[j]*e[j])%3 for j in range(3))+tuple((c[j]+u[j]*f[j]+(u[j]*(u[j]-1)//2)*e[j])%3 for j in range(3))
def sh9(v): return shift(v[:3])+shift(v[3:6])+shift(v[6:])
E=[unit(9,j) for j in range(3)]
F=[unit(9,j) for j in range(3,6)]
C=[unit(9,j) for j in range(6,9)]
def aug(xs): return [sub(xs[0],xs[1]),sub(xs[1],xs[2])]
def diag(xs): return [add(add(xs[0],xs[1]),xs[2])]
for full in (False,True):
    us=[unit(3,j) for j in range(3)] if full else [(1,2,0),(0,1,2)]
    gens=[sh9]+[lambda v,u=u:trans(v,u) for u in us]
    expect=[aug(E)+F+C,diag(E)+F+C,F+C if full else aug(F)+C,aug(F)+C if full else diag(F)+C,diag(F)+C if full else aug(C)]
    V=tuple(E+F+C)
    dims=[]
    for ex in expect:
        V=basis([sub(g(v),v) for g in gens for v in V],9)
        assert V==basis(ex,9)
        dims.append(len(V))
    print("full" if full else "sumzero","augmentation dimensions",dims)
# Enumerate dimension-two submodules of (F+C)/C0.
# F is 3D, C/C0 is the sum of C coefficients, one-dimensional.
all4=list(product(range(3),repeat=4))
U=set()
for a in all4:
    if not any(a): continue
    for b in all4:
        R=basis((a,b),4)
        if len(R)!=2 or R in U: continue
        U.add(R)
invariant=[]
for R in U:
    sp=span(R,4)
    if all(shift(v[:3])+(v[3],) in sp and all((v[0],v[1],v[2],(v[3]+sum(u[i]*v[i] for i in range(3)))%3) in sp for u in [(1,2,0),(0,1,2)]) for v in R):
        invariant.append(R)
assert len(invariant)==1 and invariant[0]==basis(((1,1,1,0),(0,0,0,1)),4)
print("sum-zero borderline kernel unique",len(U),"planes")
# Full-base quotient E + F/diag; covectors are (a,c), c sum zero.
# w=F0/diag, choose (1,-1,0).  f(w)!=0 iff c0!=c1.
count=0
for a in product(range(3),repeat=3):
    for c in product(range(3),repeat=3):
        if sum(c)%3 or c[0]==c[1]: continue
        assert sorted(c)==[0,1,2]
        stab=[(u,t) for u in product(range(3),repeat=3) for t in range(3) if shift(c,t)==c and add(shift(a,t),tuple(u[j]*c[j]%3 for j in range(3)))==a]
        assert len(stab)==3
        assert shift(c)!=c
        for j in range(3):
            assert any(c[i] for i in range(3) if i!=j)
        count+=1
print("full-base normalized dual functionals",count,"all stabilizer order 3")
# Radical-two automorphism calculation in a symplectic transvection plane:
# J(x,y)=(y,0), J^2=0, phi=-rho J, lambda_V J+lambda_a phi=0.
ct=0
for rho in product(range(3),repeat=2):
    phi=(0,-rho[0]%3)
    for la in range(3):
        for lv in product(range(3),repeat=2):
            if (lv[0]+la*phi[1])%3: continue
            eta=sub(lv,mul(la,rho))
            assert eta[0]==0
            ct+=1
print("radical-two transvection centralizer functionals",ct,"all vanish on radical")
# Stronger elementary-center rank-two divisibility and incidence thresholds.
for t in range(4,100):
    assert (t+1)**2-3>=t*t+6
    l=t-1
    for nc in (0,1,3,9,27):
        n=3*nc
        assert 3*(nc*3**(2*l)+n*(3**(2*l)-1)*3**(2*l-1))==n*3**(4*l)
print("rank-two projection identity and lower-order gap checks passed")
