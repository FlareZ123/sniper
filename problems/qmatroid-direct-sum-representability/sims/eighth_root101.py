"""Exact finite part of the eighth-root quarter-degree construction.
Run Python 3; no third-party packages. Coefficients encoded base p, low first.
The large-field character estimate and geometric transfer are in the manuscript.
"""
from itertools import product
from math import isqrt

class Field:
    def __init__(self,p,h):
        self.p=p; self.h=h; self.q=p**h
        if h==1: return
        self.vec=[self.digits(x) for x in range(self.q)]
        def rem(f,g):
            f=f[:]
            while len(f)>=len(g):
                z=f[-1]; k=len(f)-len(g)
                for i,a in enumerate(g): f[i+k]=(f[i+k]-z*a)%p
                while f and not f[-1]: f.pop()
            return f
        # All reducible monic degree-h polynomials have a monic factor of
        # degree <= h//2. Nonzero constant rules out factors with zero constant.
        for low in product(range(p),repeat=h):
            if low[0] and all(rem(list(low)+[1],list(g)+[1])
                for d in range(1,h//2+1) for g in product(range(p),repeat=d) if g[0]):
                self.mod=low; break
        else: raise AssertionError('no modulus')
    def digits(self,x):
        a=[]
        for i in range(self.h): a.append(x%self.p); x//=self.p
        return a
    def enc(self,a): return sum((v%self.p)*self.p**i for i,v in enumerate(a))
    def add(self,a,b):
        if self.h==1: return (a+b)%self.p
        return self.enc(x+y for x,y in zip(self.vec[a],self.vec[b]))
    def neg(self,a):
        if self.h==1: return -a%self.p
        return self.enc(-x for x in self.vec[a])
    def sub(self,a,b): return self.add(a,self.neg(b))
    def mul(self,a,b):
        if self.h==1: return a*b%self.p
        p,h=self.p,self.h; v=[0]*(2*h-1)
        for i,x in enumerate(self.vec[a]):
            for j,y in enumerate(self.vec[b]): v[i+j]+=x*y
        for i in range(2*h-2,h-1,-1):
            z=v[i]%p
            for j,x in enumerate(self.mod): v[i-h+j]-=z*x
        return self.enc(v[:h])
    def power(self,a,n):
        v=1
        while n:
            if n&1: v=self.mul(v,a)
            a=self.mul(a,a); n>>=1
        return v

def prime_powers(limit):
    prime=bytearray(b'\1')*(limit+1); prime[:2]=b'\0\0'
    for p in range(2,isqrt(limit)+1):
        if prime[p]: prime[p*p::p]=b'\0'*((limit-p*p)//p+1)
    rows=[]
    for p in range(3,limit+1,2):
        if not prime[p]: continue
        q=p; h=1
        while q<=limit:
            if q%8 in (1,7): rows.append((q,p,h))
            q*=p; h+=1
    return sorted(rows)

def norm_polys(F,c,I,pairs):
    add,neg,sub,mul,pow=F.add,F.neg,F.sub,F.mul,F.power
    H=[1,I,F.p-1,neg(I)]; k=lambda n:n%F.p
    out=[]
    for i,j in pairs:
        e,f=H[i],H[j]; d=sub(f,e); b=sub(mul(mul(e,f),mul(c,c)),1)
        out.append((mul(b,b),sub(mul(k(2),mul(d,b)),mul(k(4),mul(e,pow(add(1,mul(f,c)),2)))),mul(d,d)))
    return out

def works(F,sq,polys,x):
    a,m=F.add,F.mul
    return all(sq[a(c,m(x,a(b,m(x,d))))] for c,b,d in polys)

def verify_norm(F,sq,c,A):
    I=next(x for x in range(1,F.q) if F.mul(x,x)==F.p-1)
    H=[1,I,F.p-1,F.neg(I)]; bad={0,F.neg(c),*H,*[F.mul(F.mul(c,c),h) for h in H]}
    assert c not in {0,*H} and A not in bad
    assert works(F,sq,norm_polys(F,c,I,[(i,j) for i in range(4) for j in range(i,4)]),A)

def verify_line(F,sq,S,u,c,special):
    # E=F[t]/(t^2-S*t+1). In the special case t is a primitive eighth
    # root; otherwise S=0 and t^2=-1, a=1+u*t. Check all 16 raw pairs.
    ad,ng,ml=F.add,F.neg,F.mul
    assert not sq[F.sub(ml(S,S),4%F.p)] and F.sub(ml(S,S),4%F.p)!=0
    one=(1,0); zero=(0,0); t=(0,1)
    def add(a,b): return (ad(a[0],b[0]),ad(a[1],b[1]))
    def neg(a): return (ng(a[0]),ng(a[1]))
    def sub(a,b): return add(a,neg(b))
    def mul(a,b):
        v=ml(a[1],b[1]); return (F.sub(ml(a[0],b[0]),v),ad(ad(ml(a[0],b[1]),ml(a[1],b[0])),ml(S,v)))
    def con(a): return (ad(a[0],ml(S,a[1])),ng(a[1]))
    def square(a): return mul(a,a)
    def div(a,b):
        n=mul(b,con(b)); assert n[1]==0 and n[0]!=0
        return mul(mul(a,con(b)),(F.power(n[0],F.q-2),0))
    a=(1,u); b=con(a); N=mul(a,b); assert N[1]==0
    I=square(t) if special else t
    H=[one,I,neg(one),neg(I)]
    assert square(I)==neg(one) and div(a,b) not in H and c not in (0,ng(N[0]))
    def raw(e,f,x):
        d=sub(one,mul(e,f)); k=sub(mul(f,square(b)),mul(e,square(a)))
        return add(square(add(mul(d,x),k)),mul(mul((4%F.p,0),x),mul(e,square(sub(a,mul(f,b))))))
    for e in H:
        for f in H:
            v=div(raw(e,f,(c,0)),raw(e,f,neg(N)))
            assert v[1]==0 and sq[v[0]]

def search(F,sq):
    q,p=F.q,F.p; add,neg,sub,mul,pow=F.add,F.neg,F.sub,F.mul,F.power; k=lambda n:n%p
    if q%8==1:
        for a in range(2,q):
            z=pow(a,(q-1)//8)
            if pow(z,4)==p-1: break
        else: raise AssertionError('no eighth root')
        for z in [pow(z,i) for i in (1,3,5,7)]:
            I=mul(z,z); H=[1,I,p-1,neg(I)]; bad={0,neg(z),*H}
            polys=norm_polys(F,z,I,[(0,0),(0,1),(0,2),(0,3),(1,1),(1,2)])
            for A in range(1,q):
                if A not in bad and works(F,sq,polys,A):
                    verify_norm(F,sq,z,A); return True
    else:
        s=next(a for a in range(1,q) if mul(a,a)==k(2)); inv2=k((p+1)//2)
        for s in (s,neg(s)):
            N=add(k(2),s); bad={0,neg(N)}; c=lambda a,b:add(k(a),mul(k(b),s))
            polys=[(c(-3,-2),k(-2),0),(0,k(-2),neg(inv2)),(k(-1),c(-4,2),c(-3,2)),
                   (k(-2),c(-4,2),mul(inv2,c(-3,2))),(0,c(-6,4),mul(inv2,c(-17,12))),
                   (c(-3,2),c(-6,4),0)]
            for x in range(1,q):
                if x not in bad and works(F,sq,polys,x):
                    verify_line(F,sq,s,1,x,True); return True
    return False

if __name__=='__main__':
    extra={49,71,73,79,81,97}; norms={73:(5,41),521:(3,318)}
    lines={79:(23,2),167:(8,94),311:(12,153)}
    total=0; exceptional=0
    for q,p,h in prime_powers(69999):
        if q<105 and q not in extra: continue
        F=Field(p,h); sq=bytearray(q)
        for a in range(1,q): sq[F.mul(a,a)]=1
        if q in norms:
            verify_norm(F,sq,*norms[q]); exceptional+=1
        elif q in lines:
            verify_line(F,sq,0,*lines[q],False); exceptional+=1
        else:
            assert search(F,sq), (q,p,h)
        total+=1
    print('PASS',total,'prime powers;',exceptional,'general twists; all original discriminant pairs checked')
