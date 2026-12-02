#!/usr/bin/env python3
"""Exact unit invariant factors of truncated cyclotomic quadratic algebras.

R=O/(pi^D) + (O/(pi^ell))*g, g^2=a*g+b, with a,b in pi*O,
and pi^ell*b=0. O=Z_2[zeta_(2^c)], pi=1-zeta. Parameters a,b may
be supplied as binary integers encoding their pi-adic digits. The finite
unit group is computed from its filtration power relations and 2-adic
Smith elimination, not by enumerating the group. --check compares with
independent direct counts on small rings and explicit scalar families.
"""
from math import comb
from collections import Counter
from random import Random
import argparse
import json

class OArithmetic:
    def __init__(self,c,D):
        if c<2 or D<1:raise ValueError('c>=2, D>=1 required')
        self.c=c;self.d=d=2**(c-1);self.D=D
        self.f=[(-1)**i*comb(d,i) for i in range(d)];self.f[0]+=1
        self.mod=2**((D+d-1)//d)
        self.zero=(0,)*d;self.one=(1,)+(0,)*(d-1);self.pi=(0,1)+(0,)*(d-2)
        self.powers=[self.one]
        for _ in range(D):self.powers.append(self.mul(self.powers[-1],self.pi))
    def add(self,a,b):return tuple((x+y)%self.mod for x,y in zip(a,b))
    def sub(self,a,b):return tuple((x-y)%self.mod for x,y in zip(a,b))
    def mul(self,a,b):
        d=self.d;r=[0]*(2*d-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    if y:r[i+j]=(r[i+j]+x*y)%self.mod
        for k in range(2*d-2,d-1,-1):
            x=r[k]
            if x:
                for j,y in enumerate(self.f):r[k-d+j]=(r[k-d+j]-x*y)%self.mod
        return tuple(r[:d])
    def val(self,a,limit=None):
        # Polynomial division by pi over integral lifts; 2^M is inside pi^D.
        if limit is None:limit=self.D
        a=list(a)
        for k in range(limit):
            if a[0]%2:return k
            h=a[0]//2
            a=[(a[i+1] if i+1<self.d else 0)-h*(self.f[i+1] if i+1<self.d else 1) for i in range(self.d)]
        return limit
    def digits(self,code,limit):
        if code<0 or code>=1<<limit:raise ValueError('pi-digit integer out of range')
        a=self.zero
        for j in range(limit):
            if code>>j&1:a=self.add(a,self.powers[j])
        return a
    def code(self,a,limit):
        """Recover canonical pi-adic digits by subtracting each leading power."""
        out=0
        while True:
            j=self.val(a,limit)
            if j==limit:return out
            out|=1<<j
            a=self.sub(a,self.powers[j])


def smith_logs_2(M):
    """2-adic Smith exponents of a square presentation of determinant 2^n.

    Unit-pivot elimination over Z/2^n, then divide an all-even matrix by
    two. The determinant valuation is n, so the modulus suffices. Pure
    powers of two are assumed (proved by the triangular presentation).
    """
    n=len(M);mod=1<<(n+1);depth=0;out=[]
    M=[[x%mod for x in row] for row in M]
    while M:
        q=len(M)
        pivot=next(((i,j) for i in range(q) for j in range(q) if M[i][j]&1),None)
        if pivot is None:
            if mod<=2:raise ArithmeticError('singular presentation or valuation exceeds bound')
            M=[[x//2 for x in row] for row in M];mod//=2;depth+=1
            continue
        i,j=pivot
        M[0],M[i]=M[i],M[0]
        for row in M:row[0],row[j]=row[j],row[0]
        inv=pow(M[0][0],-1,mod)
        M=[[(M[i][j]-M[i][0]*inv*M[0][j])%mod for j in range(1,q)] for i in range(1,q)]
        if depth:out.append(depth)
    assert sum(out)==n,(n,out)
    return out

class Quadratic:
    def __init__(self,c,D,ell,a,b,*,vectors=False):
        if not 1<=ell<=D:raise ValueError('1<=ell<=D required')
        self.c=c;self.D=D;self.ell=ell;self.n=D-1+ell;self.O=O=OArithmetic(c,D)
        self.a=a if vectors else O.digits(a,ell)
        self.b=b if vectors else O.digits(b,D)
        if O.val(self.a,ell)<1 or O.val(self.b)<max(1,D-ell):
            raise ValueError('require a,b in pi*O and pi^ell*b=0')
        self.one=(O.one,O.zero);self.zero=(O.zero,O.zero)
        self.spec=[(0,1)]
        for j in range(1,D):
            self.spec.append((j,0))
            if j<ell:self.spec.append((j,1))
        self.generators=[]
        for j,t in self.spec:
            self.generators.append((O.one,O.powers[j]) if t else (O.add(O.one,O.powers[j]),O.zero))
        assert len(self.generators)==self.n
    def add(self,u,v):
        O=self.O;return (O.add(u[0],v[0]),O.add(u[1],v[1]))
    def mul(self,u,v):
        O=self.O;s,x=u;t,y=v
        xy=O.mul(x,y)
        return (O.add(O.mul(s,t),O.mul(self.b,xy)),O.add(O.add(O.mul(s,y),O.mul(t,x)),O.mul(self.a,xy)))
    def equal(self,u,v):
        O=self.O
        return O.val(O.sub(u[0],v[0]),self.D)==self.D and O.val(O.sub(u[1],v[1]),self.ell)==self.ell
    def power(self,u,k):
        out=self.one
        while k:
            if k&1:out=self.mul(out,u)
            u=self.mul(u,u);k>>=1
        return out
    def order_log(self,u):
        for j in range(self.n+1):
            if self.equal(u,self.one):return j
            u=self.mul(u,u)
        raise ArithmeticError('nonunit or group-order bound failed')
    def inverse(self,u):
        k=self.order_log(u)
        return self.power(u,(1<<k)-1)
    def collect(self,u,inverses):
        """Unique binary coordinates in the ordered filtration generators."""
        O=self.O;out=[]
        for i,(j,t) in enumerate(self.spec):
            val=O.val(u[1],self.ell) if t else O.val(O.sub(u[0],O.one),self.D)
            if val<j:raise ArithmeticError('filtration collection lost a leading term')
            bit=int(val==j);out.append(bit)
            if bit:u=self.mul(u,inverses[i])
        assert self.equal(u,self.one),('uncollected unit',u)
        return out
    def presentation(self):
        inv=[self.inverse(g) for g in self.generators]
        rows=[]
        for i,g in enumerate(self.generators):
            bits=self.collect(self.mul(g,g),inv)
            assert not any(bits[:i+1]),('nontriangular relation',i,bits)
            row=[-x for x in bits];row[i]=2;rows.append(row)
        return rows
    def profile(self):return smith_logs_2(self.presentation())
    def coset_profile(self):
        """Independent root-count algorithm through H=1+2N.

        Enumerates only |K/H|=2^dim(N/2N) representatives. At deep powers,
        test membership in H^(2^j)=1+2^(j+1)N using one fixed power and
        additive valuations; no iteration through the whole group.
        """
        O=self.O;d=O.d;L1=self.D-1;L2=self.ell
        k1=min(d,L1);k2=min(d,L2);j0=(k1+k2).bit_length()
        xs=[O.digits(x,k2) for x in range(1<<k2)]
        counts=Counter()
        def vals(u):
            v=O.val(O.sub(u[0],O.one),self.D)-1
            w=O.val(u[1],L2)
            assert v>=0
            return v,w
        for s in range(1<<k1):
            z=O.add(O.one,O.mul(O.pi,O.digits(s,k1)))
            for x in xs:
                u=(z,x)
                for j in range(j0+1):
                    v,w=vals(u);th=(j+1)*d
                    if v>=min(L1,th) and w>=min(L2,th):
                        counts[j]+=1;break
                    if j<j0:u=self.mul(u,u)
                else:
                    # At j0 the quotient K/H has been killed. Further
                    # squaring multiplies the difference by 2 times a unit.
                    assert v>=min(L1,d) and w>=min(L2,d)
                    q=j0
                    for L,zv in ((L1,v),(L2,w)):
                        if zv<min(L,th):q=max(q,j0+(L-zv+d-1)//d)
                    counts[q]+=1
        assert sum(counts.values())==1<<(k1+k2)
        logs=[];total=0
        for j in range(self.n+2):
            total+=counts[j];assert total&(total-1)==0,(j,counts)
            h=min(j*d,max(0,L1-d))+min(j*d,max(0,L2-d))
            logs.append(total.bit_length()-1+h)
        assert logs[-1]==self.n
        return sorted(j for j in range(1,len(logs)-1) for _ in range(2*logs[j]-logs[j-1]-logs[j+1]))
    def direct(self):
        """Exhaustive independent counts; use only for small n."""
        if self.n>17:raise ValueError('direct enumeration limited to n<=17')
        O=self.O;counts=Counter();xs=[O.digits(x,self.ell) for x in range(1<<self.ell)]
        for s in range(1,1<<self.D,2):
            z=O.digits(s,self.D)
            for x in xs:
                counts[self.order_log((z,x))]+=1
        logs=[];total=0
        for j in range(max(counts)+2):
            total+=counts[j];assert total&(total-1)==0;logs.append(total.bit_length()-1)
        return sorted(j for j in range(1,len(logs)-1) for _ in range(2*logs[j]-logs[j-1]-logs[j+1]))

def scalar_sequences(c,D):
    d=2**(c-1);out=[[2**i for i in range(c) if 2**i<D]]
    for k in range(3,2*d,2):
        a=k;vs=[]
        while a<D:vs.append(a);a=2*a if a<d else a+d
        out.append(vs)
    out.append(list(range(2*d,D,d)))
    return out

def scalar_profile(c,D):return sorted(len(x) for x in scalar_sequences(c,D) if x)
def additive_profile(d,ell):return sorted((ell+d-1-j)//d for j in range(min(d,ell)))

def checks():
    rng=Random(20261202);cnt=Counter()
    # Small arbitrary parameters, compared to direct element-order counts.
    for c in (2,3,4):
        for D,ell in ((2,1),(3,2),(4,4),(5,3),(6,4)):
            for _ in range(3):
                a=2*rng.randrange(1<<(ell-1));k=max(1,D-ell)
                b=(1<<k)*rng.randrange(1<<(D-k))
                R=Quadratic(c,D,ell,a,b)
                got=R.profile();want=R.direct();assert got==want,(c,D,ell,a,b,got,want)
                assert R.coset_profile()==want;cnt['coset_direct_rings']+=1
                cnt['direct_rings']+=1;cnt['direct_units']+=1<<R.n
    print('direct completed',dict(cnt),flush=True)
    # Independent Smith-normal-form library on random triangular relations.
    from sympy import Matrix, ZZ
    from sympy.matrices.normalforms import smith_normal_form
    for n in range(1,15):
        M=[[2 if i==j else (-rng.randrange(2) if i<j else 0) for j in range(n)] for i in range(n)]
        S=smith_normal_form(Matrix(M),domain=ZZ)
        want=sorted(abs(int(S[i,i])).bit_length()-1 for i in range(n) if abs(int(S[i,i]))>1)
        assert smith_logs_2(M)==want;cnt['smith_matrices']+=1
    print('Smith completed',dict(cnt),flush=True)
    # Square-zero and g^2=pi^v*g split families.
    for c in (3,4):
        d=2**(c-1)
        for D,ell in ((2*d+1,2*d),(3*d+2,2*d+1),(4*d+1,3*d),(5*d+1,4*d+1)):
            for v in (0,1,d-1,d,d+1):
                if v>=ell:continue
                R=Quadratic(c,D,ell,0 if not v else 1<<v,0)
                other=additive_profile(d,ell) if not v else [sum(k>=v for k in seq) for seq in scalar_sequences(c,v+ell)]
                want=sorted(scalar_profile(c,D)+[x for x in other if x])
                got=R.profile();assert got==want,(c,D,ell,v,got,want)
                cnt['split_rings']+=1
    print('split completed',dict(cnt),flush=True)
    # O_(c+1)/(rho^(2D or 2D-1)) in the O_c basis, g=rho and g^2=2g-pi.
    for c in (3,4):
        d=2**(c-1)
        for D in (2*d+1,3*d+2,4*d+1):
            O=OArithmetic(c,D)
            a=O.add(O.one,O.one);b=O.sub(O.zero,O.pi)
            for ell in (D-1,D):
                R=Quadratic(c,D,ell,a,b,vectors=True)
                want=scalar_profile(c+1,D+ell);got=R.profile()
                assert got==want,(c,D,ell,got,want);cnt['larger_cyclotomic_rings']+=1
    # Deep c=3 coefficient pairs with identical first C pi-adic digits.
    c=3;d=4;C=(c+2)*d+1
    for D,ell in ((24,22),(29,27),(34,24),(36,32),(39,22),(44,40)):
        k=max(1,D-ell)
        a=2*rng.randrange(1<<(ell-1));b=(1<<k)*rng.randrange(1<<(D-k))
        R=Quadratic(c,D,ell,a,b)
        want=R.profile();assert R.coset_profile()==want
        mask=(1<<C)-1
        R0=Quadratic(c,D,ell,a&mask,b&mask)
        assert R0.profile()==want and R0.coset_profile()==want
        cnt['deep_precision_pairs']+=1
    print(dict(cnt))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--check',action='store_true');p.add_argument('--cosets',action='store_true');p.add_argument('--c',type=int,default=3)
    p.add_argument('--D',type=int,default=17);p.add_argument('--ell',type=int,default=12)
    p.add_argument('--a',type=int,default=0);p.add_argument('--b',type=int,default=0)
    args=p.parse_args()
    if args.check:checks()
    else:
        R=Quadratic(args.c,args.D,args.ell,args.a,args.b);print(json.dumps(R.coset_profile() if args.cosets else R.profile()))
