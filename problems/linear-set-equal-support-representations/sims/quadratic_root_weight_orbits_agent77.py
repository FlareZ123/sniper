# independent finite-field diagnostic, characteristic two only
from math import gcd
from collections import Counter
import itertools, time

class GF2:
    def __init__(self,n):
        self.n=n; self.size=1<<n; self.order=self.size-1
        for pol in range(self.size+1, 2*self.size,2):
            ex=[1]; x=1
            for i in range(1,self.order):
                x <<= 1
                if x & self.size: x ^= pol
                if x==1: break
                ex.append(x)
            if len(ex)==self.order:
                x <<=1
                if x & self.size: x ^= pol
                assert x==1 and len(set(ex))==self.order
                self.pol=pol; self.ex=ex
                self.log=[-1]*self.size
                for i,x in enumerate(ex): self.log[x]=i
                break
        else: raise ValueError(n)
    def mul(self,a,b):
        return self.ex[(self.log[a]+self.log[b])%self.order] if a and b else 0
    def div(self,a,b):
        assert b
        return self.ex[(self.log[a]-self.log[b])%self.order] if a else 0
    def pow(self,a,k):
        return self.ex[(self.log[a]*k)%self.order] if a else int(k==0)
    def tr(self,a,d):
        t=0
        for _ in range(self.n//d): t^=a; a=self.pow(a,1<<d)
        return t
def rank2(cols):
    piv={}
    for v in cols:
        while v:
            j=v.bit_length()-1
            if j in piv: v^=piv[j]
            else: piv[j]=v;break
    return len(piv)
def orbits(S, transforms):
    remain=set(S); lens=[]
    while remain:
        v=next(iter(remain)); seen={v}; todo=[v]
        while todo:
            x=todo.pop()
            for T in transforms:
                y=T(x)
                assert y in S
                if y not in seen: seen.add(y);todo.append(y)
        lens.append(len(seen)); remain-=seen
    return Counter(lens)
def check(f,b):
    n=2*f*b;q=1<<f;Q=q*q;K=GF2(n)
    F=lambda x: K.pow(K.tr(x,2*f),q)^K.pow(x,Q)
    cols=[]
    xs=[1<<i for i in range(n)]
    for j in range(4):
        for k in range(n):
            t=1<<k; val=0
            for i,x in enumerate(xs):
                y=F(x)
                z=[lambda:F(K.mul(t,x)),lambda:F(K.mul(t,y)),lambda:K.mul(t,x),lambda:K.mul(t,y)][j]()
                val|=z<<(i*n)
            cols.append(val)
    nullity=4*n-rank2(cols)
    assert nullity==(2*f if b==3 else f)
    J=[0]+[K.ex[i] for i in range(0,K.order,K.order//(Q-1))]
    matrices=[]
    for A in J:
        k=A^K.pow(A,q)
        if b!=3 and k: continue
        a,d=K.pow(A,q),A
        det=K.mul(a,d)^K.mul(k,k)
        for x in xs:
            assert F(K.mul(a,x)^K.mul(k,F(x)))==K.mul(k,x)^K.mul(d,F(x))
        if det: matrices.append((a,k,k,d))
    U=set()
    for v in range(1,K.size):
        if not K.tr(v,2*f) and K.tr(K.div(1,v),2*f):
            U.add(K.div(K.pow(v,Q),v))
    maps=[]
    for a,bb,c,d in matrices:
        def transform(u,a=a,bb=bb,c=c,d=d):
            return K.div(c^K.mul(d,u),a^K.mul(bb,u))
        maps.append(transform)
    H=len(matrices)//(q-1)
    H_orbits=orbits(U,maps)
    assert H_orbits==Counter({H:len(U)//H})
    G_orbits=orbits(U,maps+[lambda u:K.pow(u,2)])
    if b==3:
        assert len(U)==Q-1
        h=q+(1 if f%2==0 else -1); assert H==h
        m=(Q-1)//h
        zeta=K.ex[K.order//3]
        W={K.pow(K.div(u^zeta,u^K.pow(zeta,2)),h) for u in U}
        assert len(W)==m and all(K.pow(w,m)==zeta for w in W)
        assert orbits(W,[lambda w:K.pow(w,-2)]) == Counter({l//h:c for l,c in G_orbits.items()})
        fixed=[]
        for i in range(6*f):
            g=gcd(3*m,(-2)**i-1)
            fixed.append(g//3 if (3*m//g)%3 else 0)
        assert sum(fixed)//(6*f)==sum(G_orbits.values())
    print(f"q={q}, b={b}, modulus={K.pol}, lower matrix nullity(F2)={nullity}, GL order={len(matrices)}, U={len(U)}, H={H}, PGL orbit lengths={dict(H_orbits)}, PGammaL orbit lengths={dict(G_orbits)} PASS")
for f,b in [(1,3),(2,3),(3,3),(1,5)]:
    check(f,b)
