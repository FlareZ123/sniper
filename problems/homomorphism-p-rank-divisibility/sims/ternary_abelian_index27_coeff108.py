"""Exact finite diagnostics for the class-five coefficient theorem.

Not an independent proof of the group reduction or the envelope inputs.
"""
from itertools import product

p = 3
F = range(p)
def add(a,b):
    return tuple((x+y)%p for x,y in zip(a,b))
def neg(a):
    return tuple(-x%p for x in a)
def scale(k,a):
    return tuple(k*x%p for x in a)
def sub(a,b):
    return add(a,neg(b))
def J(a):
    # Regular length-three module, basis dtilde, D0, z.
    return (0,a[0],a[1])
def T(a):
    return add(a,J(a))
def norm(a):
    return add(add(a,T(a)),T(T(a)))
def qJ(a):
    return (0,a[0])
def qT(a):
    return add(a,qJ(a))
def theta(m,d,rs,c):
    x,y=d
    return sum(m[i]*(x*rs[i]+y*(rs[(i-1)%3]-rs[i])) for i in F)%3 if len(m)==3 else (theta(m[:3],d,rs,c)+m[3]*x*c)%3

# On the core radical, J^2 is surjective onto Z; each cube target
# has three solutions modulo Z.
rad=list(product(F,repeat=3))
assert {norm(a) for a in rad}=={(0,0,t) for t in F}
assert {a for a in rad if norm(a)==(0,0,0)}=={J(a) for a in rad}
for t in F:
    assert len({a[:2] for a in rad if norm(a)==(0,0,t)})==3
checks=0
for b,c,r0,r1,r2 in product(F,repeat=5):
    rs=(r0,r1,r2)
    if (r0+r1+r2)%3 or b*c%3!=(r1-r2)%3 or not b*c%3:
        continue
    checks+=1
    # Fixed d is Jd0; it pairs trivially with the entire norm-zero
    # hyperplane in M and the fixed two-plane.
    for m in product(F,repeat=4):
        assert (theta(m,(0,1),rs,c)==0)==(sum(m[:3])%3==0)
    # Model D_i=T^i D0, with arbitrary nonzero norm delta
    # (rescaling the central basis covers both).
    for delta in (1,2):
        for v in F:
            for z0 in F:
                D0=(1,v,z0)
                D1=T(D0)
                D2=T(D1)
                # The actual Z-coordinate is delta times coordinate 3.
                assert norm(D0)==(0,0,1)
                assert add(add(D0,D1),D2)==(0,0,1)
                # The central component of k is unspecified. Solve Jl=-k
                # for all such components, then test the exact theta correction.
                for kcentral in F:
                    k=(0,-b%3,kcentral)
                    for l in rad:
                        if J(l)==neg(k):
                            # d0 has coordinates (1,v) and d=(0,1).
                            # theta(w,l) is c times first coordinate.
                            assert l[0]==b
                            assert (delta+2*r1+r2+c*l[0])%3==delta
assert checks==12,checks
assert sum(1 for m in product(F,repeat=4) if sum(m[:3])%3==0)==27
assert 27*3==81
for s in range(5,201):
    assert (s-2)**2+2+2*s+1==(s-1)**2+6<s*s
    assert (s-1)**2+2*(s-2)+4==s*s+1
print("class-five coefficient diagnostics passed:",checks,"pairings; 81 core root cosets")
