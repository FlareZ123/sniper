#!/usr/bin/env python3
"""Exact arithmetic diagnostics for square-field third-trace residue theorem.
No external packages. All Gaussian and real cyclotomic computations use integers.
"""
from itertools import product
import random


def ga(a,b): return (a[0]+b[0],a[1]+b[1])
def gs(a,b): return (a[0]-b[0],a[1]-b[1])
def gm(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def sc(a,k): return (a[0]*k,a[1]*k)
I=((1,0),(0,1),(-1,0),(0,-1))
ZERO=(0,0)


def walsh(x):
    x=list(x); h=1
    while h<len(x):
        for i in range(0,len(x),2*h):
            for j in range(i,i+h):
                a,b=x[j],x[j+h];x[j]=ga(a,b);x[j+h]=gs(a,b)
        h*=2
    return x


class Binary:
    def __init__(self,r,poly):
        self.r=r;self.q=1<<r;self.poly=poly
        self.mul=[[self._mul(x,y) for y in range(self.q)] for x in range(self.q)]
        self.square=[self.mul[x][x] for x in range(self.q)]
        self.cube=[self.mul[x][self.square[x]] for x in range(self.q)]
        self.trace=[]
        for x in range(self.q):
            t=0;y=x
            for _ in range(r):t^=y;y=self.square[y]
            assert t in (0,1);self.trace.append(t)
        self.mask=[sum(self.trace[self.mul[x][1<<j]]<<j for j in range(r)) for x in range(self.q)]
        assert len(set(self.mask))==self.q
        self.inverse=[0]+[self.mul[x].index(1) for x in range(1,self.q)]
    def _mul(self,a,b):
        s=0
        while b:
            if b&1:s^=a
            b>>=1;a<<=1
            if a&self.q:a^=self.poly
        return s


def check_binary(r,poly):
    K=Binary(r,poly);q=K.q;M=K.mul;T=K.trace;Q=K.square;C=K.cube;mask=K.mask
    # One explicit Z/4 quadratic refinement of Tr(b*u*v) for every b.
    forms=[]
    for b in range(q):
        basis=[1<<j for j in range(r)]
        f=[]
        for u in range(q):
            bits=[e for e in basis if u&e]
            f.append((sum(T[M[b][Q[e]]] for e in bits)+2*sum(T[M[b][M[e][e2]]] for i,e in enumerate(bits) for e2 in bits[:i]))%4)
        for u in range(q):
            for v in range(q):assert (f[u^v]-f[u]-f[v]-2*T[M[b][M[u][v]]])%4==0
        forms.append(f)
    # Direct Gaussian integer Euler coefficients, no classification assumption.
    # For c!=0, P(X)=X^2+A1 X+A2; q^4 is the product of its powered roots.
    # A powered root -q^2 thus forces both powered roots -q^2. The exact
    # coefficient of that base in the residue-two Fourier series is -p_2.
    per_u=[[ZERO]*(q*q) for _ in range(q)]
    odd_per_u=[[ZERO]*(q*q) for _ in range(q)] if r%2 else None
    chars=negative_chars=third_chars=0
    for b,c in product(range(q),repeat=2):
        f=[(forms[b][u]+2*T[M[c][C[u]]])%4 for u in range(q)]
        A1s=walsh([I[x] for x in f]);coef=[];other=[]
        for ell in range(q): # ordinary bit-dot mask of additive twist
            A1=A1s[ell];chars+=1;alt=ZERO
            if c:
                z=M[b][K.inverse[c]]
                A2=sc(I[(f[z]+2*((ell&z).bit_count()%2))%4],q)
                p2=gs(gm(A1,A1),sc(A2,2))
                p4=gs(gm(p2,p2),sc(gm(A2,A2),2))
                assert p4[1]==0 # zero-residue powered polynomial invariant
                term=sc(p2,-1) if p4==(-2*q*q,0) else ZERO
                if p4==(q*q,0):alt=p2 # normalized coefficient at -q^2*rho and -q^2*rho^2
            elif b:
                a4=gm(gm(A1,A1),gm(A1,A1));assert a4[1]==0
                term=sc(gm(A1,A1),-1) if a4==(-q*q,0) else ZERO
            else:term=ZERO
            negative_chars+=term!=ZERO;coef.append(term);third_chars+=alt!=ZERO;other.append(alt)
        trans=walsh(coef);trans2=walsh(other) if r%2 else None
        for u in range(q):
            # Twist sign and untwisted phase; v,w Fourier coordinate is
            # b+c*u,c, respectively. All q^3 chars used including zero terms.
            z=gm(trans[u],I[(-f[u])%4]);key=(b^M[c][u])*q+c
            per_u[u][key]=ga(per_u[u][key],z)
            if r%2:odd_per_u[u][key]=ga(odd_per_u[u][key],gm(trans2[u],I[(-f[u])%4]))
    bad=0
    if r%2:
        D0=[s for s in range(1,q) if T[s] and all(M[s][C[y]^y]!=1 for y in range(q))]
        assert len(D0)==(q+1)//3 and len(D0)%2
        H=[sum(1-2*T[M[s][z]] for s in D0) for z in range(q)]
        assert all(H)
    for u in range(q):
        vals=walsh(per_u[u]);vals2=walsh(odd_per_u[u]) if r%2 else None
        for v,w in product(range(q),repeat=2):
            expected=0
            key=mask[v]*q+mask[w];actual=vals[key]
            if r%2:
                e=0;h=0
                if u:
                    z=M[w][K.inverse[C[u]]];eps=1-2*T[M[v][K.inverse[Q[u]]]];h=H[z]
                    e=(q//2)*(int(z==0)-int(z==1))-h-eps*(q//2)*int(z in (0,1))
                assert actual==(e*q*q,0),(r,u,v,w,actual,e)
                assert vals2[key]==(-h*q*q,0),(r,u,v,w,vals2[key],h)
                bad+=h!=0
            else:
                if u and T[M[v][K.inverse[Q[u]]]]:
                    if w==0:expected=1
                    elif w==C[u]:expected=-1
                assert actual==(expected*q**3,0),(r,u,v,w,actual,expected)
                bad+=expected!=0
    assert bad==(q*(q-1) if not r%2 else q*q*(q-1))
    print(f'binary q={q}: {chars} character polynomials, {negative_chars} nonzero negative-base Fourier terms, {third_chars} nonzero nonreal-base terms, {q**3} targets, {bad} bad: PASS')


def digits(a,p):
    s=0
    while a:s+=a%p;a//=p
    return s

def check_carries():
    n=0
    for r in range(1,8):
        Q=5**r-1
        for j in range(1,Q):
            k=(-3*j)%Q
            assert digits(j,5)+digits(k,5)>=2*r
            n+=1
    print(f'quinary cyclic digit inequality: {n} pairs, r=1..7: PASS')


class Quinary:
    def __init__(self,r,poly):
        self.r=r;self.q=5**r;self.poly=poly
        self.digits=[tuple((x//5**i)%5 for i in range(r)) for x in range(self.q)]
        self.cube=[self.mul(x,self.mul(x,x)) for x in range(self.q)]
        self.trace=[]
        for x in range(self.q):
            t=0;y=x
            for _ in range(r):t=self.add(t,y);y=self.pow(y,5)
            assert t<5;self.trace.append(t)
    def add(self,x,y):return sum(((a+b)%5)*5**i for i,(a,b) in enumerate(zip(self.digits[x],self.digits[y])))
    def mul(self,x,y):
        p=[0]*(2*self.r-1)
        for i,a in enumerate(self.digits[x]):
            for j,b in enumerate(self.digits[y]):p[i+j]+=a*b
        for i in range(2*self.r-2,self.r-1,-1):
            a=p[i]%5
            for j,b in enumerate(self.poly):p[i-self.r+j]-=a*b
        return sum((p[i]%5)*5**i for i in range(self.r))
    def pow(self,x,e):
        y=1
        while e:
            if e&1:y=self.mul(y,x)
            e>>=1;x=self.mul(x,x)
        return y


def check_quinary(r,poly,all_pairs):
    K=Quinary(r,poly);q=K.q;s=5**(r//2);rng=random.Random(40+r)
    # Assert chosen polynomial really defines a field (all nonzero inverses).
    for x in range(1,q):assert K.pow(x,q-1)==1
    pairs=list(product(range(1,q),range(q))) if all_pairs else [(a,0) for a in range(1,q)]+[(rng.randrange(1,q),rng.randrange(q)) for _ in range(320)]
    allowed={(k,0) for k in range(-2,3)}|{(0,1),(0,-1),(1,1),(-1,-1)}
    counts={}
    for a,t in pairs:
        m=[0]*5
        for x in range(q):m[K.trace[K.add(K.mul(a,K.cube[x]),K.mul(t,x))]]+=1
        assert m[1]==m[4] and m[2]==m[3]
        # A=(m0-m2)+(m1-m2)*(zeta+zeta^-1).
        b0,b1=m[0]-m[2],m[1]-m[2]
        assert b0%s==b1%s==0
        B=(b0//s,b1//s);assert B in allowed,(q,a,t,B)
        counts[B]=counts.get(B,0)+1
    print(f'quinary q={q}: {len(pairs)} direct sums, normalized values {sorted(counts.items())}: PASS')


if __name__=='__main__':
    check_binary(1,0b11)
    check_binary(2,0b111)
    check_binary(3,0b1011)
    check_binary(4,0b10011)
    check_binary(5,0b100101)
    check_binary(6,0b1000011)
    check_carries()
    check_quinary(2,(2,0),True) # X^2+2
    check_quinary(4,(2,0,0,0),False) # X^4+2 (irreducibility verified above)
