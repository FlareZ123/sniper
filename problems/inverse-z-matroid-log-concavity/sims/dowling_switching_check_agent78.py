#!/usr/bin/env python3
"""Independent exact checks for the Dowling equivariant partition and switching theorem.
No external libraries. Run: python dowling_switching_check_agent78.py
The direct fixed-flat recursion is independent of the cycle/record coupling proof.
"""
from fractions import Fraction as Q
from math import factorial, comb
from functools import lru_cache
from itertools import permutations, product

@lru_cache(None)
def partitions(n):
    if n==0: return ((),)
    out=[]
    for p in partitions(n-1):
        out.append(p+((n-1,),))
        for k,b in enumerate(p):
            out.append(p[:k]+(b+(n-1,),)+p[k+1:])
    return tuple(out)

def parity(p):
    return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))

def mul(f,g):
    h=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g):h[i+j]+=a*b
    return tuple(h)

@lru_cache(None)
def c(s):
    return tuple(Q(s,2)**min(i,s-i)/factorial(min(i,s-i)) for i in range(s+1)) if s else (Q(1),)

@lru_cache(None)
def C(s):
    f=tuple(factorial(s-1)*x for x in c(s))
    assert all(x.denominator==1 for x in f)
    return tuple(int(x) for x in f)

def K(f):
    n=len(f)-1
    return f==f[::-1] and min(f)>=0 and all(2*i*f[i]>=n*f[i-1] for i in range(1,n//2+1))

@lru_cache(None)
def rays(n):
    return tuple(tuple(x if k<=i<=n-k else Q(0) for i,x in enumerate(c(n))) for k in range(n//2+1))

def cone_check(N=22):
    count=0
    for a in range(N+1):
        for b in range(N+1-a):
            for f in rays(a):
                for g in rays(b):
                    assert K(f) and K(g) and K(mul(f,g)),(a,b,f,g)
                    count+=1
    print('Cone extreme-ray product checks:',count,flush=True)


def cyclic(h):
    return tuple(tuple((a+b)%h for b in range(h)) for a in range(h))
def s3():
    ps=list(permutations(range(3)))
    return tuple(tuple(ps.index(tuple(a[b[i]] for i in range(3))) for b in ps) for a in ps)

class Dowling:
    def __init__(self,n,M):
        self.n=n;self.M=M;self.h=h=len(M)
        self.inv=inv=[next(b for b in range(h) if M[a][b]==0) for a in range(h)]
        self.atoms=atoms=[(i,) for i in range(n)]+[(i,j,a) for i in range(n) for j in range(i+1,n) for a in range(h)]
        self.ix=ix={a:i for i,a in enumerate(atoms)}
        flats={}; decorated={}
        for mask in range(1<<n):
            Z=tuple(i for i in range(n) if mask>>i&1)
            rest=tuple(i for i in range(n) if not(mask>>i&1))
            base=mask
            for i in Z:
                for j in Z:
                    if i<j:
                        for a in range(h):base|=1<<ix[i,j,a]
            for pp in partitions(len(rest)):
                blocks=tuple(tuple(rest[i] for i in b) for b in pp)
                choices=[list(product(range(h),repeat=len(b)-1)) for b in blocks]
                for labs in product(*choices):
                    flat=base
                    for b,l in zip(blocks,labs):
                        u=(0,)+l
                        for i in range(len(b)):
                            for j in range(i+1,len(b)):
                                flat|=1<<ix[b[i],b[j],M[u[i]][inv[u[j]]]]
                    r=n-len(blocks)
                    assert flat not in flats
                    flats[flat]=r
                    if not Z:decorated[flat]=blocks
        self.flats=flats;self.decorated=decorated
        self.top=(1<<len(atoms))-1
        assert self.top in flats and flats[self.top]==n
        self.sorted=sorted(flats,key=lambda f:flats[f])

    def action(self,p,u):
        M,inv,ix=self.M,self.inv,self.ix
        out=[]
        for a in self.atoms:
            if len(a)==1:out.append(ix[p[a[0]],]);continue
            i,j,g=a;x,y=p[i],p[j]
            v=M[M[u[x]][g]][inv[u[y]]]
            if x>y:x,y,v=y,x,inv[v]
            out.append(ix[x,y,v])
        assert len(set(out))==len(out)
        return tuple(out)

    @lru_cache(None)
    def fixed(self,act):
        def image(f):
            out=0
            while f:
                b=f&-f;f-=b;out|=1<<act[b.bit_length()-1]
            return out
        return tuple(f for f in self.sorted if image(f)==f)

    @lru_cache(None)
    def actual(self,act):
        # Recursion on the actual fixed flat poset, via the general truncation identity.
        values={}
        for F in self.fixed(act):
            r=self.flats[F]
            if r==0:values[F]=(1,);continue
            a=[0]*(r//2+1)
            for G,v in values.items():
                if F&G!=G:continue
                sign=(-1)**(r-1-self.flats[G])
                for i in range(min(len(a),len(v))):a[i]+=sign*v[i]
            values[F]=tuple(a+a[(r-1)//2::-1])
        return values[self.top]

    def predicted(self,p,u):
        out=[0]*(self.n+1);act=self.action(p,u)
        for F in self.fixed(act):
            blocks=self.decorated.get(F)
            if blocks is None:continue
            byv={v:k for k,b in enumerate(blocks) for v in b}
            seen=set();f=(1,)
            for k,b in enumerate(blocks):
                if k in seen:continue
                d=0;l=k
                while l not in seen:
                    seen.add(l);d+=1;l=byv[p[blocks[l][0]]]
                assert l==k
                ret=[]
                for v in b:
                    for _ in range(d):v=p[v]
                    ret.append(b.index(v))
                q=braid(tuple(ret))
                s=len(b);ext=tuple(parity(ret)*q[min(i,s-i)] for i in range(s+1))
                stretch=[0]*(s*d+1)
                for i,v in enumerate(ext):stretch[i*d]=v
                f=mul(f,stretch)
            assert len(f)==len(out)
            out=[x+y for x,y in zip(out,f)]
        return tuple(out)

@lru_cache(None)
def braid(p):
    n=len(p);values={}
    for F in sorted(partitions(n),key=lambda p:-len(p)):
        image={frozenset(p[v] for v in b) for b in F}
        if image!={frozenset(b) for b in F}:continue
        r=n-len(F)
        if r==0:values[F]=(1,);continue
        a=[0]*(r//2+1);Fsets=[set(b) for b in F]
        for G,v in values.items():
            if not all(any(set(b)<=c for c in Fsets) for b in G):continue
            sign=(-1)**(r-1-(n-len(G)))
            for i in range(min(len(a),len(v))):a[i]+=sign*v[i]
        values[F]=tuple(a+a[(r-1)//2::-1])
    return values[(tuple(range(n)),)]


def lattice_check():
    total=0
    for name,M,N in [('C2',cyclic(2),4),('C3',cyclic(3),4),('S3',s3(),3)]:
        for n in range(1,N+1):
            D=Dowling(n,M);count=0
            for p in permutations(range(n)):
                for u in product(range(len(M)),repeat=n):
                    act=D.action(p,u)
                    a=tuple(parity(p)*x for x in D.actual(act))
                    b=D.predicted(p,u)
                    assert a==b,(name,n,p,u,a,b)
                    count+=1
            total+=count
            print('Fixed-flat vs equivariant species:',name,n,len(D.flats),count,flush=True)
    print('Total exact equivariant trace comparisons:',total,flush=True)


def compositions(n,k):
    if k==1:yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,k-1):yield (a,)+b


def profiles(name,h,N):
    if name=='S3':
        def m(v):
            a,b,c=v
            x=2**c+3*(-1)**b*0**c+2*(-1)**c
            assert x%6==0
            return x//6
    else:
        def m(v):return int(sum(i*x for i,x in enumerate(v))%h==0)
    @lru_cache(None)
    def D(v):
        n=sum(v)
        if n==0:return (1,)
        if not m(v):return (0,)*(n+1)
        r=next(i for i,x in enumerate(v) if x);u=list(v);u[r]-=1
        out=[0]*(n+1)
        for sub in product(*(range(x+1) for x in u)):
            b=list(sub);b[r]+=1;s=sum(b);mB=m(tuple(b))
            if not mB:continue
            weight=mB
            for x,y in zip(u,sub):weight*=comb(x,y)
            f=mul(C(s),D(tuple(x-y for x,y in zip(u,sub))))
            for j,x in enumerate(f):out[j]+=weight*x
        return tuple(out)
    count=0;rates=0
    for n in range(1,N+1):
        # normalized coefficients of the uniform permutation-cycle baseline
        upper=tuple(Q(n+1,2)**min(i,n-i)/factorial(min(i,n-i)) for i in range(n+1))
        for v in compositions(n,h):
            f=D(v)
            if not m(v):assert not any(f);continue
            assert f[0]>0
            norm=tuple(Q(x,f[0]) for x in f)
            assert K(tuple(x-y for x,y in zip(norm,c(n))))
            assert K(tuple(x-y for x,y in zip(upper,norm)))
            for i in range(1,n//2+1):
                e=2*i*f[i]-n*f[i-1]
                assert 0<=e and Q(e,f[i-1])<=Q(n+1,n)**(i-1)<2
                rates+=1
            count+=1
    print('Invariant-tensor profiles:',name,N,count,'rate inequalities',rates,flush=True)

if __name__=='__main__':
    cone_check()
    lattice_check()
    profiles('C2',2,32)
    profiles('C3',3,20)
    profiles('C4',4,13)
    profiles('S3',3,20)
