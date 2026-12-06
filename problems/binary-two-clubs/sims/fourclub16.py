"""Exact all-extension algebra certificate for binary four-clubs (Agent 16).
Pure Python 3; no external CAS. Coefficients in F2[b] are bit polynomials.
Bivariate polynomials are tuples of these coefficients, ascending in r.
"""
from itertools import permutations
from functools import lru_cache


def umul(a, b):
    z = 0
    while a:
        t = a & -a
        z ^= b << (t.bit_length() - 1)
        a ^= t
    return z


def upow(a, n):
    z = 1
    while n:
        if n & 1:
            z = umul(z, a)
        a = umul(a, a)
        n >>= 1
    return z


def udiv(a, b):
    assert b
    q = 0
    while a.bit_length() >= b.bit_length():
        d = a.bit_length() - b.bit_length()
        q ^= 1 << d
        a ^= b << d
    return q, a


def trim(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return tuple(a)


def padd(a, b):
    return trim([(a[i] if i < len(a) else 0) ^ (b[i] if i < len(b) else 0)
                 for i in range(max(len(a), len(b)))])


def pmul(a, b):
    if not a or not b:
        return ()
    z = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            z[i+j] ^= umul(x, y)
    return trim(z)


def ppow(a, n):
    z = (1,)
    while n:
        if n & 1:
            z = pmul(z, a)
        a = pmul(a, a)
        n >>= 1
    return z


def poly(terms):
    z = ()
    for i, j in terms:
        z = padd(z, (0,)*j+(1 << i,))
    return z


P = poly([(6,5),(6,3),(6,1),(5,6),(5,0),(4,5),(4,3),(4,1),
          (2,3),(1,4),(1,2),(0,3)])
Dnum = poly([(6,8),(6,6),(6,4),(6,2),(6,0),(5,7),(5,1),(4,6),
             (4,4),(4,2),(3,7),(3,5),(3,3),(3,1),(2,6),(2,4),
             (2,2),(1,5),(1,3),(0,4)])
Jnum = poly([(6,2),(4,2),(2,4),(2,2),(2,0),(0,2)])
factors = ((2,), (0,1), (1,1), Jnum)
Z = (0,0,0,0)


@lru_cache(None)
def den(d):
    z = (1,)
    for f, n in zip(factors, d):
        z = pmul(z, ppow(f, n))
    return z


class Rat:
    def __init__(self, p, d=Z):
        self.p, self.d = p, d if p else Z
    def __add__(self, y):
        d = tuple(max(a,b) for a,b in zip(self.d,y.d))
        return Rat(padd(pmul(self.p, den(tuple(a-b for a,b in zip(d,self.d)))),
                        pmul(y.p, den(tuple(a-b for a,b in zip(d,y.d))))), d)
    def __mul__(self, y):
        return Rat(pmul(self.p,y.p), tuple(a+b for a,b in zip(self.d,y.d)))
    def __pow__(self,n):
        return Rat(ppow(self.p,n),tuple(a*n for a in self.d))
    def invden(self,d):
        return Rat(self.p,tuple(a+b for a,b in zip(self.d,d)))
    def __eq__(self,y):
        return not (self+y).p


one, zero = Rat((1,)), Rat(())
b, r = Rat((2,)), Rat((0,1))
x = r.invden((1,0,0,0))
y = (b**2).invden((0,1,0,0))
c = b+b**2*(r+one.invden((0,1,0,0)))
v = Rat(poly([(3,4),(2,3),(1,2),(0,3)]),(5,0,2,0))
w = Rat(poly([(5,0),(4,1),(3,2),(2,1)]),(0,2,2,0))
D = Rat(Dnum,(1,2,4,0))
J = Rat(Jnum,(0,1,2,0))


def det(M, plus, times, z, u):
    # subset dynamic programming; in characteristic two signs disappear.
    a = [z]*(1 << len(M)); a[0] = u
    for mask in range(1,len(a)):
        i = mask.bit_count()-1
        for j in range(len(M)):
            if mask >> j & 1:
                a[mask] = plus(a[mask],times(a[mask^(1 << j)],M[i][j]))
    return a[-1]


def minor(S,d,e,power,determinant,z):
    return determinant([[z if i==j else power(d[j-i],1<<i) if j>i
                         else power(e[i-j],1<<j) for j in S] for i in S])


def coefficients(A,B,C,D,N,plus,times,z,u,shear):
    h = [u]+[z]*(N-1)
    for i in range(1,N):
        for j,cc in [(1,A),(3,B),(7,C),(15,D)]:
            if i>=j:
                h[i]=plus(h[i],times(cc,h[i-j]))
    if not shear:
        return h
    H=[z]*N
    for k in range(N):
        for j in range(k+1):
            if j&k==j:
                H[k]=plus(H[k],h[j])
    return H


add=lambda a,b:a+b
mult=lambda a,b:a*b
pw=lambda a,k:a**k
ratdet=lambda M:det(M,add,mult,zero,one)
H=coefficients(one,b,c,zero,16,add,mult,zero,one,True)
d=[zero,one,x,v];e=[zero,b,y,w]
assert x*y==b and b**3*x+y==b+c
assert x**2*w+b*y**2*v==H[11] and x*w+b**4*y*v==H[13]
assert v*w+H[9]==Rat(P,(3,1,4,0))
assert D==minor(range(4),d,e,pw,ratdet,zero)+H[15]
H=coefficients(one,b,c,D,32,add,mult,zero,one,True)
a,B,C,E=b*w**2,v**2,y**5,x**5
assert J==a*E+B*C
invJ=Rat(pmul((0,1),ppow((1,1),2)),(0,0,0,1))
p=(H[19]*E+B*H[21])*invJ
q=(a*H[21]+C*H[19])*invJ
assert a*p+B*q==H[19] and C*p+E*q==H[21]
G=(minor(range(5),d+[p],e+[q],pw,ratdet,zero)+H[31]).p


def strip_safe(cs):
    # b and b+1 are nonzero in this branch.
    if not cs:
        return ()
    shift=min((c&-c).bit_length()-1 for c in cs if c)
    cs=tuple(c>>shift for c in cs)
    while all(udiv(c,3)[1]==0 for c in cs):
        cs=tuple(udiv(c,3)[0] for c in cs)
    return cs


def prem(f,g):
    # Every step preserves vanishing at a simultaneous root, since the
    # leading coefficient of P is b^5 and stripped factors are nonzero.
    f=trim(f);g=trim(g)
    while len(f)>=len(g):
        fac=f[-1];delta=len(f)-len(g)
        f=strip_safe(padd(pmul(f,(g[-1],)),pmul((0,)*delta+(fac,),g)))
    return f


def elimination_matrix(g):
    g=prem(g,P);cols=[]
    for j in range(6):
        h=prem((0,)*j+g,P);cols.append(h+(0,)*(6-len(h)))
    return list(map(list,zip(*cols)))


def product(xs,mul=umul):
    z=1
    for x in xs:
        z=mul(z,x)
    return z


xor=lambda a,b:a^b
JD=det(elimination_matrix(Jnum),xor,umul,0,1)
GD=det(elimination_matrix(G),xor,umul,0,1)
assert JD==product(upow(p,k) for p,k in [(2,18),(3,24),(7,8)])
assert GD==product(upow(p,k) for p,k in [(2,333),(3,12),(7,16),(11,4),(103,4)])
# P(1,r) = (r+1)^6; evaluate coefficient parity.
assert sum((c.bit_count()%2)<<j for j,c in enumerate(P))==upow(3,6)


class Field:
    def __init__(self,m):
        self.m=m;self.n=m.bit_length()-1;self.Q=1<<self.n
        # Any proper factorization has a monic factor of degree <= n/2.
        assert all(udiv(m,p)[1] for d in range(1,self.n//2+1)
                   for p in range(1<<d,1<<(d+1)))
    def mul(self,a,b):return udiv(umul(a,b),self.m)[1]
    def power(self,a,n):
        z=1
        while n:
            if n&1:z=self.mul(z,a)
            a=self.mul(a,a);n>>=1
        return z
    def inv(self,a):
        assert a
        return self.power(a,self.Q-2)
    def eval(self,p,b):
        v=0
        for i in reversed(range(p.bit_length())):
            v=self.mul(v,b)^((p>>i)&1)
        return v
    def spec(self,p,b):return trim(self.eval(c,b) for c in p)
    def peval(self,p,x):
        v=0
        for c in reversed(p):v=self.mul(v,x)^c
        return v
    def pdiv(self,f,g):
        f=list(trim(f));g=trim(g);assert g
        q=[0]*max(0,len(f)-len(g)+1)
        while len(f)>=len(g):
            x=self.mul(f[-1],self.inv(g[-1]));d=len(f)-len(g);q[d]=x
            for i,a in enumerate(g):f[i+d]^=self.mul(x,a)
            f=list(trim(f))
        return trim(q),tuple(f)
    def gcd(self,f,g):
        f,g=trim(f),trim(g)
        while g:f,g=g,self.pdiv(f,g)[1]
        return tuple(self.mul(x,self.inv(f[-1])) for x in f) if f else ()
    def split(self,p):
        roots=[]
        for x in range(self.Q):
            while len(p)>1 and self.peval(p,x)==0:
                roots.append(x);p,rem=self.pdiv(p,(x,1));assert not rem
        assert p==(1,), ('unsplit gcd',p)
        return sorted(set(roots))
    def rat(self,f,b,r):
        return self.mul(self.peval(self.spec(f.p,b),r),
                        self.inv(self.peval(self.spec(den(f.d),b),r)))


def solve(g,rows):
    rows=[list(r) for r in rows];pivot=0
    for col in (0,1):
        k=next((k for k in range(pivot,len(rows)) if rows[k][col]),None)
        if k is None:continue
        rows[k],rows[pivot]=rows[pivot],rows[k]
        rows[pivot]=[g.mul(x,g.inv(rows[pivot][col])) for x in rows[pivot]]
        for k in range(len(rows)):
            if k!=pivot:
                fac=rows[k][col];rows[k]=[x^g.mul(fac,y) for x,y in zip(rows[k],rows[pivot])]
        pivot+=1
    assert not any(row[0]==row[1]==0 and row[2] for row in rows)
    return pivot,rows


# Irreducible b-factors and the extension fields used to split r-gcds.
for modulus in (7,11,103,19,67):Field(modulus)
rows=[]
for m,bpoly,expected_gcd,expected_roots in [
        (19,7,(1,0,6,0,1),[8,15]), # singular b in GF4, r in GF16
        (67,11,None,[6,31]),       # b in GF8, r in GF64
        (103,103,None,[22,61])]:    # both in GF64
    g=Field(m)
    B=next(B for B in range(g.Q) if not g.eval(bpoly,B))
    pp=g.spec(P,B);jj=g.spec(Jnum,B);gg=g.spec(G,B)
    # Singular branch uses gcd(P,J); generic branch gcd(P,G), not a root census.
    # For b in GF4 both gcds agree, so a generic candidate is impossible.
    gs=g.gcd(pp,jj);gg=g.gcd(pp,gg)
    if bpoly==7:assert gs==gg and len(gs)==5
    else:assert gs==(1,) and len(gg)==3
    roots=g.split(gg);assert roots==expected_roots
    mul=g.mul;power=g.power
    detf=lambda M:det(M,xor,mul,0,1)
    for R in roots:
        assert R not in (0,1)
        X,Y,C,V,W,T=[g.rat(z,B,R) for z in [x,y,c,v,w,D]]
        assert T
        H=coefficients(1,B,C,T,64,xor,mul,0,1,True)
        d=[0,1,X,V];e=[0,B,Y,W]
        for j in (4,5):
            eqs=[[mul(e[i],power(e[j-i],1<<i)),mul(d[i],power(d[j-i],1<<i)),
                  H[1+(1<<i)+(1<<j)]] for i in range(1,j)]
            rank,sol=solve(g,eqs)
            if bpoly==7:
                assert j==4 and rank==1 and sol[0]==[1,1,0] and H[17]==1
                d.append(1);e.append(1) # p=q and p^2=1, unique in ANY field extension
            else:
                assert rank==2
                d.append(sol[0][2]);e.append(sol[1][2])
            k=(1<<(j+1))-1
            bad=[i for i in range(1,k+1) if minor([s for s in range(j+1) if i>>s&1],
                                                  d,e,power,detf,0)!=H[i]]
            if bpoly==7 or j==5:
                assert bad==[k],bad
                rows.append((m,B,R,X,Y,C,V,W,T,d[-1],e[-1],k,
                             minor(range(j+1),d,e,power,detf,0),H[k]))
                break
            assert not bad

# Explicit rank-six witness; no dependence on any literature construction.
g=Field(67); aa=[1,1,55,7,61,25]; counts=[0]*64
for z in range(1,64):
    f=0
    for j,a in enumerate(aa):f^=g.mul(a,g.power(z,1<<j))
    counts[g.mul(f,g.inv(z))]+=1
assert counts[0]==15 and counts.count(1)==48 and counts.count(0)==15
print('PASS: rational identities, two elimination determinants, irreducibility, six all-extension cases, rank-six witness')
for row in rows:print(row)
