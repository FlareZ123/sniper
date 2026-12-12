"""Exact induced-transfer and derived-fiber counts, including large integer fibers.
The small cases also enumerate all kernel assignments independently.
"""
from itertools import product
from math import gcd, lcm
from collections import Counter


def phi(n):
    return sum(gcd(n,a)==1 for a in range(n))


def divs(n):
    return [d for d in range(1,n+1) if n%d==0]


def pval(n,p):
    v=0
    while n%p==0:
        v+=1; n//=p
    return v


def matvec(A,x,mod):
    return tuple(sum(a*b for a,b in zip(row,x))%mod for row in A)


def matmul(A,B,mod):
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(len(A)))%mod
                       for j in range(len(A))) for i in range(len(A)))


class Cover:
    def __init__(self,q,j,m,A):
        self.q,self.j,self.m,self.mod,self.lo=q,j,m,q**j,q**(j-1)
        self.f=len(A)
        self.pows=[tuple(tuple(int(i==k) for k in range(self.f)) for i in range(self.f))]
        for a in range(m): self.pows.append(matmul(self.pows[-1],A,self.mod))
        assert self.pows[-1]==self.pows[0]
        # Faithful fixed-point-free reduction.
        for a in range(1,m):
            assert all(matvec(self.pows[a],v,q)!=v for v in product(range(q),repeat=self.f) if any(v))
        self.W=list(product(range(q),repeat=self.f-1))
        self.omega=list(product(range(m),self.W)); self.D=len(self.omega)
        self.idx={x:i for i,x in enumerate(self.omega)}
        self.V=list(product(range(self.mod),repeat=self.f))
        def line(v):
            v=tuple(x%q for x in v)
            if not any(v):return v
            z=pow(next(x for x in v if x),-1,q)
            return tuple(x*z%q for x in v)
        self.blocked={line(matvec(A,(1,)+(0,)*(self.f-1),q))}
        self.blocked={line(matvec(P,(1,)+(0,)*(self.f-1),q)) for P in self.pows[:-1]}
        self.line=line

    def data(self,v):
        # s_(a,w)=(A^a*(0,w),a); cocycle over preimage of first-coordinate line.
        first=[]; rest=[]; perm=[]
        for a,w in self.omega:
            z=matvec(self.pows[self.m-a],v,self.mod)
            w1=tuple((u-b)%self.q for u,b in zip(w,z[1:]))
            perm.append(self.idx[a,w1])
            first.append(z[0])
            rest.append(tuple(((b+c-u)//self.q)%self.lo for u,b,c in zip(w,z[1:],w1)))
        unseen=set(range(self.D)); cycles=[]
        while unseen:
            u=min(unseen); v=u; C=[]
            while v in unseen:
                unseen.remove(v); C.append(v); v=perm[v]
            assert v==u and len(C) in (1,self.q)
            cycles.append(C)
        assert sum(first)%self.mod==0
        assert all(sum(x[k] for x in rest)%self.lo==0 for k in range(self.f-1))
        return first,rest,cycles

    def count(self,v,i,data=None):
        q,j,mod,lo=self.q,self.j,self.mod,self.lo
        n=q**i
        if any(n*x%mod for x in v): return 0,0
        first,rest,cycles=data if data is not None else self.data(v)
        total=1; off=0; step=mod
        for C in cycles:
            t=len(C)
            if n%t:return 0,0
            k=n//t
            a=sum(first[x] for x in C)
            a0=a%mod
            carry=lo*(a//mod)
            if k*a0%mod or any(k*sum(rest[x][b] for x in C)%lo for b in range(self.f-1)):
                return 0,0
            rhs=(-k*carry-lo*(k*a0//mod))%mod
            g=gcd(k,mod)
            if rhs%g:return 0,0
            d=mod//g
            b0=0 if d==1 else (rhs//g)*pow(k//g,-1,d)%d
            off+=b0; step=min(step,d)
            total*=g*mod**(t-1)
        # All orbit-sum choices are uniform on cosets of cyclic p-subgroups.
        s0=(off+lo*(sum(first)//mod))%step
        dcount=0 if s0 else total//(mod//step)
        return total,dcount

    def literal(self,v):
        mod,lo,q=self.mod,self.lo,self.q
        first,rest,cycles=self.data(v)
        ans=[[0,0] for _ in range(self.j+2)]
        for b in product(range(mod),repeat=self.D):
            S=(sum(b)+lo*(sum(first)//mod))%mod
            norms=[]
            for C in cycles:
                a=sum(first[x] for x in C)
                B=sum(b[x] for x in C)+lo*(a//mod)
                c=tuple(sum(rest[x][k] for x in C)%lo for k in range(self.f-1))
                norms.append((len(C),a%mod,B%mod,c))
            for i in range(self.j+2):
                n=q**i
                if any(n*x%mod for x in v):continue
                if all(n%t==0 and (n//t)*a%mod==0 and ((n//t)*B+lo*((n//t)*a//mod))%mod==0 and all((n//t)*x%lo==0 for x in c) for t,a,B,c in norms):
                    ans[i][0]+=1
                    ans[i][1]+=int(S==0)
        return [tuple(x) for x in ans]

    def verify(self,enumerate_limit=250000):
        q,j,mod=self.q,self.j,self.mod
        h=[0]*(j+2); hp=[0]*(j+2); normalized=[0]*(j+2)
        for v in self.V:
            d=self.data(v)
            pairs=[self.count(v,i,d) for i in range(j+2)]
            if len(self.V)*mod**self.D<=enumerate_limit:
                assert pairs==self.literal(v),(q,j,v,pairs,self.literal(v))
            for i,(a,b) in enumerate(pairs):
                eligible=all(q**i*x%mod==0 for x in v)
                block=i==j and self.line(v) in self.blocked
                assert bool(a)==bool(b)==(eligible and not block),(q,j,v,i,a,b)
                for x in [a,b]:
                    if x:
                        while x%q==0:x//=q
                        assert x==1
                h[i]+=a; hp[i]+=b;normalized[i]+=bool(a)
        for i in range(j+2):
            expected=q**(self.f*min(i,j))
            if i==j:expected-=len(self.blocked)*(q-1)*q**((j-1)*self.f)
            assert normalized[i]==expected
        assert h[-1]==len(self.V)*mod**self.D
        assert hp[-1]==len(self.V)*mod**(self.D-1)
        return h,hp,normalized

    def raw(self,h,base=False):
        q,j,m,D=self.q,self.j,self.m,self.D
        N=q**(j+1)*m; hh={}; cc={}
        for n in divs(N):
            i=pval(n,q); md=gcd(n,m)
            a=q**(self.f*min(i,j)) if base else h[i]
            for d in divs(md):
                if d>1:
                    lift=1 if base else q**(j*(D-D//d)+min(i,j)*(D//d))
                    a+=len(self.V)*phi(d)*lift
            hh[n]=a
            rest=a-sum(phi(d)*cc[d] for d in divs(n) if d<n)
            assert rest%phi(n)==0
            cc[n]=rest//phi(n)
        return cc


def parts(xs):
    if not xs:yield [];return
    x,*rest=xs
    for P in parts(rest):
        yield [[x]]+[b[:] for b in P]
        for i in range(len(P)):
            yield [b[:] if k!=i else [x]+b for k,b in enumerate(P)]


def cumulant(c,ds):
    from math import factorial,prod
    return sum((-1)**(len(P)-1)*factorial(len(P)-1)*prod(c[prod(b)] for b in P) for P in parts(ds))


def check_transfer(C,ell,rs):
    h,hp,normal=C.verify()
    q,j=C.q,C.j
    assert all((r-1)%ell==0 for r in [q]+rs)
    raw=C.raw(h); base=C.raw(h,True)
    for i in range(1,j+2):
        for levels in product(*(range(1,pval(C.m,r)+1) for r in rs)):
            ds=[q**i]+[r**a for r,a in zip(rs,levels)]
            expected=(-1)**len(rs)*len(C.blocked)*(int(i==j+1)-int(i==j))
            assert (cumulant(raw,ds)-cumulant(base,ds)-expected)%ell==0,(q,j,C.m,ds)
    return len(C.V)*C.mod**C.D*C.m, C.D, len(C.blocked),normal


if __name__=='__main__':
    for q,j,m,A in [(2,1,3,((0,-1),(1,-1))),(2,2,3,((0,-1),(1,-1))),
                    (3,1,2,((-1,0),(0,-1))),(3,2,2,((-1,),)),(3,3,2,((-1,),))]:
        C=Cover(q,j,m,A); h,hp,normal=C.verify()
        print('derived fiber',q,j,m,'size',h[-1]*m,'derived',hp[-1], 'normalized',normal)
    for q,j,m,A,ell,rs in [(7,1,3,((2,),),2,[3]),(7,2,3,((30,),),2,[3]),
                          (13,1,3,((3,),),2,[3]),(31,1,15,((9,),),2,[3,5])]:
        C=Cover(q,j,m,A)
        print('transfer',q,j,m,check_transfer(C,ell,rs))
    print('PASS')
