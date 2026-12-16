from itertools import product, combinations
from math import gcd

# Integer inclusion-exclusion identity, including zero/dependent forms.
def projective(p,d):
    for i in range(d):
        for tail in product(range(p),repeat=d-i-1):
            yield (0,)*i+(1,)+tail
nchecked=0
for p,smax in [(2,5),(3,4),(5,3),(7,2)]:
    for s in range(1,smax+1):
        sets=[(j,tuple(combinations(range(s),j)),list(projective(p,j))) for j in range(1,s+1)]
        for z in product(range(p),repeat=s):
            val=0
            for j,subs,coef in sets:
                val+=(-1)**(j+1)*p**(s-j)*sum(sum(a*z[i] for a,i in zip(c,S))%p!=0 for S in subs for c in coef)
            assert val==p**(s-1)*all(z)
            nchecked+=1

# Direct finite sums for a nontrivial old weight and a homogenized quadratic-system gadget.
# One bit z, constraints x=0, z(z-1)=0, b*z=0; b=0 admits 2 assignments, b=1 admits 1.
# At the active order-p components the exact indicator phase agrees with the homogeneous form.
checks=0
for p,s,M,u,active,inactive in [(3,2,13*757,3,757,13),(5,1,11*71,5,11*71,1),(2,4,3*5*17*257,2,257,3*5*17)]:
    D=s*(p-1)
    eta=pow(u,p**(s-1),M)
    assert pow(eta,p,active)==1 and gcd(eta-1,active)==1
    assert eta%inactive==1%inactive
    for b in [0,1]:
        val=0
        for t,x,z,y0,y1,y2 in product(range(p),repeat=6):
            F=(y0*x*t**(D-2)+y1*z*(z-t)*t**(D-3)+y2*b*z*t**(D-2))%p
            val=(val+pow(u,int(x!=0),M)*pow(eta,F,M))%M
        old=1+(p-1)*u
        assert val%active==(p**4*old+(p-1)*p**3*(2-b))%active
        assert val%inactive==(p**5*old)%inactive
        checks+=1

# Comparator count: x bits and deterministic states over F_p.
cc=0
for p in (2,3,5,7):
    for n in range(1,7):
        for a in range(2**n):
            bits=tuple((a>>j)&1 for j in range(n-1,-1,-1))
            count=0
            for xs in product((0,1),repeat=n):
                e,l=1,0
                for c,x in zip(bits,xs):
                    e,l=(e*(x if c else 1-x))%p,(l+e*(1-x) if c else l)%p
                count+=l==1
            assert count==a
            cc+=1
assert pow(3,2,5)==4 and pow(5,8,17)==16
assert 1+2*3**4+6*3**6==13*349
assert 1+6*3**4+20*3**6==13*19*61
# Orders of 3 at 19,61,349 contain a nontrivial 3'-part.
for q in (19,61,349):
    a=q-1
    while a%3==0: a//=3
    assert pow(3,(q-1)//a,q)!=1
print('integer phase identities:',nchecked,'literal surgery checks:',checks,'comparator counts:',cc,'PASS')
