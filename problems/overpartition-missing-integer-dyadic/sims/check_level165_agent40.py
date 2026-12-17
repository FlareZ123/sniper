#!/usr/bin/env python3
"""Exact Hecke-symbol, Newton recurrence and norm-row checks; Python stdlib only."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb, gcd, isqrt, prod

PRIMES = (3, 5, 11)
SUBSETS = tuple(s for k in range(4) for s in combinations(PRIMES, k))
LEVELS = tuple(sorted(prod(s) for s in SUBSETS))
SECTORS = tuple(product((1, -1), repeat=3))


def add(v, i, a):
    z = v.get(i, 0) + a
    if z:
        v[i] = z
    else:
        v.pop(i, None)


def axpy(v, w, a):
    for i, b in w.items():
        add(v, i, a*b)


def egcd(a, b):
    if not b:
        return a, 1, 0
    g, x, y = egcd(b, a % b)
    return g, y, x-(a//b)*y


def mul(a, b):  # descending coefficients
    out = [0]*(len(a)+len(b)-1)
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            out[i+j] += u*v
    return tuple(out)


def polyprod(*factors):
    out = (1,)
    for f in factors:
        out = mul(out, f)
    return out


def matmul(a, b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]


def charpoly(a):
    n = len(a)
    # Newton identities from exact traces of the first n matrix powers.
    power = [[int(i == j) for j in range(n)] for i in range(n)]
    s = [n]
    c = [1]
    for k in range(1,n+1):
        power = matmul(power,a)
        s.append(sum(power[i][i] for i in range(n)))
        c.append(-sum(c[j]*s[k-j] for j in range(k))/Q(k))
    assert all(v.denominator == 1 for v in c)
    return tuple(map(int,c))


class Symbols:
    def __init__(self,N):
        self.N=N
        self.ps=[p for p in PRIMES if N%p==0]
        self.reps=[]; self.ids={}
        for c in range(N):
            for d in range(N):
                if gcd(gcd(c,d),N)!=1:
                    continue
                k=self.key(c,d)
                if k not in self.ids:
                    self.ids[k]=len(self.reps)
                    self.reps.append((c,d))
        assert len(self.reps)==prod(p+1 for p in self.ps)
        self.rels=[]
        for c,d in self.reps:
            self.rels.extend([
                self.vec(((c,d,1),(-d,c,1))),
                self.vec(((c,d,1),(d,-c-d,1),(-c-d,c,1))),
                self.vec(((c,d,1),(-c,d,-1))),
            ])
        self.pivots={}
        for rel in self.rels:
            v=self.reduce(rel)
            if v:
                i=min(v); f=v[i]
                self.pivots[i]={j:Q(a,f) for j,a in v.items()}
        self.free=[i for i in range(len(self.reps)) if i not in self.pivots]
        self.images=[self.hecke(c,d) for c,d in self.reps]
        for rel in self.rels:
            v={}
            for i,a in rel.items():
                axpy(v,self.images[i],a)
            assert not self.reduce(v), (N,rel,v)
        cols=[self.reduce(self.images[j]) for j in self.free]
        self.matrix=[[v.get(i,0) for v in cols] for i in self.free]

    def key(self,c,d):
        assert gcd(gcd(c,d),self.N)==1
        return tuple((c*pow(d,-1,p))%p if d%p else p for p in self.ps)

    def index(self,c,d):
        return self.ids[self.key(c,d)]

    def vec(self,triples):
        v={}
        for c,d,a in triples:
            add(v,self.index(c,d),a)
        return v

    def reduce(self,v):
        v={i:Q(a) for i,a in v.items()}
        for i in sorted(self.pivots):
            if i in v:
                axpy(v,self.pivots[i],-v[i])
        return v

    def lift(self,c,d):
        if self.N==1:
            return 1,0,0,1
        if c==0:
            c,d=0,1
        else:
            while gcd(c,d)!=1:
                d+=self.N
        g,x,y=egcd(c,d)
        assert g==1
        a,b=y,-x
        assert a*d-b*c==1
        return a,b,c,d

    def path(self,a,c):
        # Path infinity -> a/c via successive simple-CF convergents.
        if not c:
            return {}
        z=Q(a,c); p,q=z.numerator,z.denominator
        v={}; prev2=(0,1); prev=(1,0)
        while q:
            k,p,q=p//q,q,p%q
            cur=(k*prev[0]+prev2[0], k*prev[1]+prev2[1])
            det=cur[0]*prev[1]-prev[0]*cur[1]
            assert abs(det)==1
            # Columns cur,prev; flip the first if needed for det +1.
            add(v,self.index(det*cur[1],prev[1]),1)
            prev2,prev=prev,cur
        assert Q(*prev)==z
        return v

    def hecke(self,c,d):
        a,b,c,d=self.lift(c,d)
        v={}
        for x,y,z in [(2,0,1),(1,0,2),(1,1,2)]:
            axpy(v,self.path(x*a+y*c,z*c),1)
            axpy(v,self.path(x*b+y*d,z*d),-1)
        return v

    def verify(self,p):
        c=2**len(self.ps)
        e2=prod(1+(-1 if p%4==3 else 1) for p in self.ps)
        e3=prod(1+(0 if p==3 else (1 if p%3==1 else -1)) for p in self.ps)
        g=1+Q(len(self.reps),12)-Q(e2,4)-Q(e3,3)-Q(c,2)
        assert len(p)-1==g and len(self.free)==g+c-1
        assert charpoly(self.matrix)==polyprod(p,*[(1,-3)]*(c-1))


T2={1:(1,),3:(1,),5:(1,),11:(1,2),15:(1,1),
    33:polyprod((1,-1),(1,2),(1,2)),
    55:polyprod((1,-1),(1,2),(1,2),(1,-2,-1)),
    165:polyprod(*[(1,-1)]*4,*[(1,1)]*2,*[(1,2)]*4,
                 (1,0,-3),*[(1,-2,-1)]*2,(1,2,-1),(1,1,-5,-1))}


def frob(p):
    # X^g p(X+2/X) = sum_j p[j] X^j (X^2+2)^(g-j).
    g=len(p)-1; out=[0]*(2*g+1)
    for j,c in enumerate(p):
        for i in range(g-j+1):
            out[j+2*i]+=c*comb(g-j,i)*2**i
    return tuple(out)


FROB={d:frob(p) for d,p in T2.items()}


def traces(p,n,mod=None):
    d=len(p)-1; s=[d]
    for k in range(1,n+1):
        v=-sum(p[j]*s[k-j] for j in range(1,min(k-1,d)+1))
        if k<=d:
            v-=k*p[k]
        s.append(v%mod if mod else v)
    return s


def U(t,T,mod=None):
    z={}
    for r in SUBSETS:
        d=prod(r); k=2**len(r)
        q=pow(2,t,mod*k) if mod else 2**t
        a=q-2+T[d][1]-T[d][t]+k*int(set(r)<={11})
        assert a%k==0,(t,r,a)
        z[r]=a//k
    out=[]
    for e in SECTORS:
        pos=tuple(p for p,a in zip(PRIMES,e) if a==1)
        neg=tuple(p for p,a in zip(PRIMES,e) if a==-1)
        v=sum((-1)**len(r)*z[tuple(sorted(pos+r))]
              for k in range(len(neg)+1) for r in combinations(neg,k))
        out.append(v%mod if mod else v)
    return tuple(out)


def classnum(m):
    tot=0
    for a in range(1,isqrt(m//3)+1):
        for b in range(-a,a+1):
            c,rem=divmod(b*b+m,4*a)
            if rem or c<a or gcd(gcd(a,b),c)!=1:
                continue
            if b<0 and (abs(b)==a or a==c):
                continue
            tot+=1
    return tot


def census(t):
    q=2**t; out=[0]*8; seen=set()
    for u in range(1,isqrt(4*q)+1,2):
        d=4*q-u*u
        for v in range(1,isqrt(d)+1,2):
            if d%(v*v):
                continue
            m=d//(v*v)
            assert m not in seen; seen.add(m)
            e=[]
            for p in PRIMES:
                z=pow(-m%p,(p-1)//2,p)
                assert z in (1,p-1)
                e.append(1 if z==1 else -1)
            out[SECTORS.index(tuple(e))]+=classnum(m)
    return tuple(out),len(seen)


V={1:(1,1,1,0,0,1,1,0),3:(0,0,0,1,0,1,1,0),
   5:(0,0,0,1,1,0,0,1),7:(1,1,1,0,1,0,0,1)}


def main():
    for d,p in T2.items():
        Symbols(d).verify(p)
        print('T2',d,p)
    T={d:traces(p,100,64) for d,p in FROB.items()}
    for d,p in FROB.items():
        deg=len(p)-1
        # Equal *entire* states at 11 and 43; recurrence implies all later.
        assert T[d][11:11+deg]==T[d][43:43+deg]
    # Odd t>=11 repeats with period 32. Small t=3,5,7,9 checked separately.
    for t in range(3,43,2):
        assert U(t,T,2)==V[t%8]
    assert U(1,T,2)==(0,0,0,0,0,0,1,0)
    assert all(sum(V[r][i] for r in V)%2==0 for i in range(8))
    def u(t):
        return U(t if t<11 else 11+(t-11)%32,T,8)
    def boundary(exps):
        out=[0]*8
        for bits in product((0,1),repeat=sum(b>0 for b in exps)):
            t=1; f=[1]*8; k=0
            for i,b in enumerate(exps):
                if b>0:
                    bit=bits[k]; k+=1; t*=PRIMES[i]**(b-bit)
                    if bit:
                        f=[-e[i]*a for e,a in zip(SECTORS,f)]
            out=[(a+b*c)%8 for a,b,c in zip(out,u(t),f)]
        return tuple(out)
    # Each active exponent >=3 ranges over a full period modulo 8, since
    # 3,5,11 have order 8 mod32; exponent 2 is checked separately.
    for b in range(2,11):
        a=tuple(z%4 for z in boundary((b,0,0)))
        assert a==((1,1,3,3,0,0,0,0) if b==2 else (3,)*4+((2,)*4 if b%2 else (0,)*4))
        a=tuple(z%4 for z in boundary((0,b,0)))
        assert a==((1,3,1,1,3,1,3,3) if b%2 else (1,3,3,3,3,1,1,1))
        a=tuple(z%4 for z in boundary((0,0,b)))
        assert a==((1,3,1,1,0,0,2,0) if b%2 else (1,1,1,3,2,2,0,2))
    for a,b in product(range(2,11),repeat=2):
        for exps,want in [((a,b,0),(0,0,2,2,2,2,2,2)),
                          ((a,0,b),(0,2,0,2,2,2,2,2)),
                          ((0,a,b),(0,2,2,0,0,2,0,2))]:
            assert tuple(z%4 for z in boundary(exps))==want
    for exps in product(range(2,11),repeat=3):
        assert boundary(exps)==(0,0,0,4,0,4,4,0)
    exact={d:traces(p,15) for d,p in FROB.items()}
    count=0
    for t in range(1,16,2):
        c,n=census(t); count+=n
        assert c==U(t,exact),(t,c,U(t,exact))
    # Reconstruct the frozen level-33 regression as a marginal.
    def u33(t):
        v=u(t)
        return tuple((v[i]+v[i+2])%8 for i in (0,1,4,5))
    def d33(t,a,b):
        out=[0]*4
        for i,j in product(range(1+bool(a)),range(1+bool(b))):
            v=u33(t//(3**i*11**j))
            for k,(x,y) in enumerate(product((1,-1),repeat=2)):
                out[k]=(out[k]+(-x)**i*(-y)**j*v[k])%8
        return tuple(out)
    for t in range(3,256,2):
        assert tuple(v%2 for v in u33(t))==(0,1,1,1)
    for b in range(3,13):
        assert d33(3**b,True,False)==((6,2,0,0) if b%2 else (2,6,0,0))
        assert d33(11**(b-1),False,True)==((6,0,2,0) if (b-1)%2 else (2,0,6,0))
    for b,c in product(range(2,12),repeat=2):
        assert d33(3**b*11**c,True,True)==(4,0,0,0)
    for D,a,b in [(167,3,7),(271,89,1)]:
        assert a*a+D*b*b==2**13 and all(D%d for d in range(2,isqrt(D)+1))
    # Exact parity via the ordinary divisor Mobius difference.
    for t in range(3,256,2):
        ps=[p for p in range(3,t+1,2) if t%p==0 and all(p%d for d in range(2,isqrt(p)+1))]
        v=[0]*8
        for k in range(len(ps)+1):
            for ss in combinations(ps,k):
                v=[(a+b)%2 for a,b in zip(v,u(t//prod(ss))) ]
        E=(1,1,1,0,0,1,0,0); A=(1,1,1,1,0,0,0,0)
        want=[a*int(prod(ps)==t) for a in E]
        if len(ps)==1:
            r=ps[0]%8
            want=[(a+int(r in (3,7))*b+int(r in (5,7)))%2 for a,b in zip(want,A)]
        assert v==want,(t,v,want)
    print('PASS: independent level-33 parity, 20 pure/100 mixed boundaries, two prime witnesses; 127 exact triple-order parities')
    # The odd residue permutation in the 11/5 strip.
    residues=[11**i*5**j%32 for i in range(8) for j in range(2)]
    assert sorted(residues)==list(range(1,32,2))
    assert all((11**i*5**j%4==1)==(i%2==0) for i in range(8) for j in range(2))
    print(f'PASS: 8 exact Hecke spaces, 8 trace-state identities, {count} cumulative order rows, 27 pure/243 pair/729 triple boundaries')


if __name__=='__main__':
    main()
