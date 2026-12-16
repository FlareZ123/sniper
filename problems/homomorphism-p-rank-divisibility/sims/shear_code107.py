"""Exact diagnostics for central quotients of linked cyclotomic shear charts.
Python 3 + SymPy. All group powers below use literal semidirect multiplication
in Z[zeta]/(zeta-1)^n, not the derived norm formula.
"""
from itertools import product
from math import prod
from collections import Counter
import random
from sympy import Matrix, eye
from sympy.matrices.normalforms import hermite_normal_form


def span(p, d, rows):
    S = {tuple([0]*d)}
    for r in rows:
        S = {tuple((x+a*y)%p for x,y in zip(s,r)) for s in S for a in range(p)}
    return S


def dim(p, S):
    n, k = len(S), 0
    while n > 1:
        assert n % p == 0
        n //= p
        k += 1
    return k


def dual(p, d, rows):
    # Row reduce, then construct the nullspace basis over F_p.
    A = [list(r) for r in rows]
    pivots = []
    for j in range(d):
        i = len(pivots)
        k = next((k for k in range(i,len(A)) if A[k][j]%p),None)
        if k is None:
            continue
        A[i],A[k]=A[k],A[i]
        a=pow(A[i][j],-1,p)
        A[i]=[(a*x)%p for x in A[i]]
        for k in range(len(A)):
            if k!=i:
                a=A[k][j]
                A[k]=[(x-a*y)%p for x,y in zip(A[k],A[i])]
        pivots.append(j)
    basis=[]
    for j in range(d):
        if j in pivots:
            continue
        x=[0]*d
        x[j]=1
        for i,k in enumerate(pivots):
            x[k]=-A[i][j]%p
        basis.append(x)
    return basis


def vp(p,n):
    assert n>0
    v=0
    while n%p==0:
        n//=p
        v+=1
    return v


def primal(p,U,b):
    return sum(prod(1+p**(a+1) if x else 1 for x,a in zip(u,b)) for u in U)


def dualsum(p,D,b,I=None,coeff=None):
    if I is None:
        I=set(range(len(b)))
    F=[1+(p-1)*p**x for x in b]
    return sum((1 if coeff is None else coeff[h])*prod(-p**b[i] if h[i] else F[i] for i in I)
               for h in D if all(not h[i] for i in range(len(b)) if i not in I))


def bound_algorithm(p,D,b,coeff=None,Gbound=0):
    d,q=len(b),dim(p,D)
    K=q+d+Gbound
    I={i for i in range(d) if b[i]==0}
    steps=0
    while True:
        DI={h for h in D if all(not h[i] for i in range(d) if i not in I)}
        v=vp(p,dualsum(p,D,b,I,coeff))
        B=sum(b[i] for i in I)
        assert v<=K+B and B+K<=K*2**steps
        candidates=[h for h in D-DI if sum(b[i] for i in range(d) if h[i] and i not in I)<=v]
        if not candidates:
            assert vp(p,dualsum(p,D,b,coeff=coeff))==v
            return v,steps
        h=min(candidates)
        I|={i for i in range(d) if h[i]}
        steps+=1
        assert steps<=q


class Chart:
    def __init__(self,p,e,n):
        self.p,self.e,self.n=p,e,n
        self.k=p-1
        k=self.k
        Z=Matrix.zeros(k)
        for j in range(k-1):
            Z[j+1,j]=1
        for i in range(k):
            Z[i,k-1]=-1
        P=Z-eye(k)
        self.Z=tuple(tuple(map(int,Z.row(i))) for i in range(k))
        H=hermite_normal_form(P**n)
        self.H=tuple(tuple(map(int,H.row(i))) for i in range(k))
        self.zero=(0,)*k
        unit=Matrix([1]+[0]*(k-1))
        self.w=self.reduce(P**(n-e*k)*unit)
        self.wdiv=self.reduce(P**(n-e*k-1)*unit) if n>e*k else None
        v=P**(n-e*k)*P.inv()*p*unit
        assert all(x.q==1 for x in v)
        self.v=self.reduce(v)
        self.zlong=self.scale(-1,self.v)
        self.s=self.scale(p**(e-1),self.zlong)
        self.socle={self.scale(a,self.s):a for a in range(p)}
        assert len(self.socle)==p
        assert self.action((p,self.zlong))==(p,self.zlong)
        if self.wdiv is not None:
            assert self.action((1,self.scale(-1,self.wdiv)))==(1,self.scale(-1,self.wdiv))

    def reduce(self,x):
        x=list(map(int,x))
        for j in reversed(range(self.k)):
            a=x[j]//self.H[j][j]
            for i in range(j+1):
                x[i]-=a*self.H[i][j]
        return tuple(x)

    def plus(self,x,y):
        return self.reduce(a+b for a,b in zip(x,y))

    def scale(self,c,x):
        return self.reduce(c*a for a in x)

    def action(self,a):
        c,m=a
        return c,self.plus(self.reduce(sum(x*y for x,y in zip(row,m)) for row in self.Z),self.scale(c,self.w))

    def mul(self,g,h):
        c,m,t=g
        c2,m2,t2=h
        for _ in range(t):
            c2,m2=self.action((c2,m2))
        return (c+c2)%self.p**self.e,self.plus(m,m2),(t+t2)%self.p

    def power(self,g,n):
        h=(0,self.zero,0)
        while n:
            if n&1:
                h=self.mul(h,g)
            n//=2
            if n:
                g=self.mul(g,g)
        return h

    def points(self):
        return product(*(range(self.H[i][i]) for i in range(self.k)))

    def test(self,rng,exhaustive=False):
        p,e,n=self.p,self.e,self.n
        z=(p,self.zlong,0)
        assert self.power(z,p**e)==(0,self.zero,0)
        assert self.power(z,p**(e-1))==(0,self.s,0)
        if self.wdiv is not None:
            zz=(1,self.scale(-1,self.wdiv),0)
            assert self.power(zz,p)==z
            assert self.power(zz,p**e)==(0,self.s,0)
            assert self.power(zz,p**(e+1))==(0,self.zero,0)
        def verify(g):
            c,m,t=g
            a=self.power(g,p**e)
            want=(0,self.scale(c,self.s) if t else self.scale(p**e,m),0)
            assert a==want,(g,a,want)
            return a[1]
        table=Counter()
        if exhaustive:
            for m in self.points():
                for c,t in product(range(p**e),range(p)):
                    m1=verify((c,m,t))
                    if m1 in self.socle:
                        table[(t-c)%p,self.socle[m1]]+=1
            for u,l in product(range(p),repeat=2):
                expected=p**(e*p-1)*(int(l==0 or n>e*(p-1))+p**(n-e*(p-1))*int((u+l)%p!=0))
                assert table[u,l]==expected,(p,e,n,u,l,table[u,l],expected)
            return table,p**(n+e+1)
        for _ in range(500):
            m=tuple(rng.randrange(self.H[i][i]) for i in range(self.k))
            verify((rng.randrange(p**e),m,rng.randrange(p)))
        return None,500


def central_quotient_cases(rng,tables):
    checks=0
    for p,e,ns in [(2,2,(2,3)),(2,2,(3,4)),(3,2,(4,5)),(3,2,(5,6)),(2,2,(2,3,4)),(3,2,(4,4))]:
        d=len(ns);S={i for i,n in enumerate(ns) if n==e*(p-1)}
        J=[i for i in range(d) if i not in S];m=len(J)
        mods=[p**e if i in S else p**(e+1) for i in range(d)]
        for _ in range(25):
            Rrows=[[rng.randrange(p) for _ in range(d)] for _ in range(rng.randrange(d+1))]
            R=span(p,d,Rrows)
            # Arbitrary central subgroup. At an equality-length block its
            # center is <z_i>; at longer blocks it is <z_i/p>.
            L={(0,)*d}
            root_choices=[u for u in sorted(R) if all(u[i]==0 for i in S)]
            for _ in range(rng.randrange(1,d+2)):
                u=rng.choice(root_choices)
                row=tuple(rng.randrange(mods[i]) if i in S else (u[i]+p*rng.randrange(p**e))%mods[i] for i in range(d))
                L={tuple((x+a*y)%mod for x,y,mod in zip(v,row,mods)) for v in L for a in range(max(mods))}
                if len(L)>100000:
                    break
            C={tuple(x//(mod//p) for x,mod in zip(v,mods)) for v in L if all(x%(mod//p)==0 for x,mod in zip(v,mods))}
            L0={tuple(x%p if i in S else x//p%p for i,x in enumerate(v)) for v in L if all(v[i]%p==0 for i in J)}
            assert L0<=C
            k=dim(p,L0);t=d-k
            U=span(p,m,[tuple(u[i] for i in J) for V in (R,C) for u in V if all(u[i]==0 for i in S)])
            D=span(p,m,dual(p,m,list(U)))
            q=dim(p,D)
            assert q<=t
            g=Counter()
            for u in R:
                for l in C:
                    weight=prod(int(l[i]==0)+int((u[i]+l[i])%p!=0) for i in S)
                    g[tuple((u[i]+l[i])%p for i in J)]+=weight
            G=sum(g.values());assert G>0
            coeff={}
            for h in D:
                counts=Counter()
                for x,w in g.items():
                    counts[sum(a*b for a,b in zip(x,h))%p]+=w
                assert len({counts[j] for j in range(1,p)})==1
                coeff[h]=counts[0]-counts[1]
            assert G<=p**(3*d)
            literal=sum(prod(tables[p,e,n][u[i],l[i]] for i,n in enumerate(ns)) for u in R for l in C)
            assert literal%len(L)==0
            literal//=len(L)
            b=[ns[i]-e*(p-1)-1 for i in J]
            ell=vp(p,len(L))
            z=dualsum(p,D,b,coeff=coeff)
            assert z==sum(w*prod(1+p**(b[i]+1) if x[i] else 1 for i in range(m)) for x,w in g.items())
            exact=p**((e*p-1)*d-ell)*z
            assert literal==exact
            assert bound_algorithm(p,D,b,coeff,3*d)[0]<= (q+4*d)*2**q
            assert vp(p,literal)<=(e*p-1)*d+(q+4*d)*2**q
            checks+=1
    return checks


def main():
    rng=random.Random(10720261214)
    count=0;maxsteps=0
    for p,lim in [(2,9),(3,7),(5,5)]:
        for _ in range(350):
            d=rng.randrange(1,lim+1)
            rows=[[rng.randrange(p) for _ in range(d)] for _ in range(rng.randrange(d+1))]
            U=span(p,d,rows)
            D=span(p,d,dual(p,d,rows))
            assert len(U)*len(D)==p**d
            b=[rng.choice([0,0,1,2,3,5,11,101]) for _ in range(d)]
            assert primal(p,U,b)==len(U)*dualsum(p,D,b)
            v,steps=bound_algorithm(p,D,b)
            maxsteps=max(maxsteps,steps)
            assert v<=(d+dim(p,D))*2**dim(p,D)
            count+=1
    print('exact primal/dual code comparisons:',count,'max enlargement steps:',maxsteps,flush=True)
    for p in (2,3,5,7):
        for d in range(1,10):
            b=[2**i-1 for i in range(d)]
            # C=0, common root R=<all-ones>; exact original carry.
            U=span(p,d,[(1,)*d]);D=span(p,d,dual(p,d,[(1,)*d])) if p**(d-1)<=200000 else None
            assert primal(p,U,b)==p**(2**d)
            if D is not None:
                assert dualsum(p,D,b)==p**(2**d-1)
                assert bound_algorithm(p,D,b)[0]==2**d-1
    print('sharp carry checks: 36',flush=True)
    tables={};charts={};literal_count=0;sample_count=0
    for p,e,n in [(2,2,2),(2,2,3),(2,2,4),(2,3,4),(3,2,4),(3,2,5),(3,2,6),(3,3,7)]:
        chart=Chart(p,e,n);charts[p,e,n]=chart
        # Keep the largest block sampled to bound test runtime.
        full=(p,e,n)!=(3,3,7)
        table,k=chart.test(rng,full)
        if full:
            tables[p,e,n]=table;literal_count+=k
        else:
            sample_count+=k
    for p,e,n in [(3,2,10),(3,3,9),(5,2,8),(5,2,9),(5,3,15),(7,2,13)]:
        chart=Chart(p,e,n);_,k=chart.test(rng,False);sample_count+=k
    print('literal element powers:',literal_count,'exhaustive +',sample_count,'sampled',flush=True)
    print('arbitrary central quotient root-count comparisons:',central_quotient_cases(rng,tables),flush=True)

if __name__=='__main__':
    main()
