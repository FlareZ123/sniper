#!/usr/bin/env python3
"""Literal finite-field certificates for auxiliary-place height-four carriers.
No external libraries. All polynomial coefficients are low-to-high.
"""
from itertools import product

class Field:
    def __init__(self,p,mod):
        self.p=p; self.mod=tuple(mod); self.n=len(mod)-1; self.Q=p**self.n
        self.q=p**(self.n//2)
        self.digits=[self.decode(x) for x in range(self.Q)]
        # Exhaustive base-polynomial trial division, independent of the search.
        for d in range(1,self.n//2+1):
            for low in product(range(p),repeat=d):
                f=list(low)+[1]; r=list(mod)
                for k in range(self.n,d-1,-1):
                    c=r[k]
                    for j in range(d+1): r[k-d+j]=(r[k-d+j]-c*f[j])%p
                assert any(r[:d]),('reducible',mod,f)
        self.at=[[self.enc([(a+b)%p for a,b in zip(u,v)]) for v in self.digits] for u in self.digits]
        self.mt=[[self.rawmul(u,v) for v in self.digits] for u in self.digits]
        self.nt=[self.enc([(-c)%p for c in u]) for u in self.digits]
        self.it=[0]+[next(b for b in range(1,self.Q) if self.mt[a][b]==1) for a in range(1,self.Q)]
        self.bar=[self.pow(a,self.q) for a in range(self.Q)]
        assert sum(a==b for a,b in enumerate(self.bar))==self.q
    def decode(self,x): return [(x//self.p**i)%self.p for i in range(self.n)]
    def enc(self,x): return sum(c*self.p**i for i,c in enumerate(x))
    def rawmul(self,a,b):
        p=self.p;n=self.n;r=[0]*(2*n-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b):r[i+j]=(r[i+j]+u*v)%p
        for k in range(2*n-2,n-1,-1):
            c=r[k]
            for j in range(n):r[k-n+j]=(r[k-n+j]-c*self.mod[j])%p
        return self.enc(r[:n])
    def add(self,a,b):return self.at[a][b]
    def neg(self,a):return self.nt[a]
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):return self.mt[a][b]
    def div(self,a,b):assert b;return self.mul(a,self.it[b])
    def pow(self,a,k):
        r=1
        while k:
            if k&1:r=self.mul(r,a)
            a=self.mul(a,a);k//=2
        return r
    def trim(self,a):
        a=list(a)
        while a and not a[-1]:a.pop()
        return a
    def pa(self,a,b):return self.trim([self.add(a[i] if i<len(a) else 0,b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
    def ps(self,a,b):return self.pa(a,self.scale(b,self.neg(1)))
    def scale(self,a,s):return self.trim([self.mul(x,s) for x in a])
    def pm(self,a,b):
        if not a or not b:return []
        c=[0]*(len(a)+len(b)-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b):c[i+j]=self.add(c[i+j],self.mul(u,v))
        return self.trim(c)
    def pd(self,a):return self.trim([self.mul(i%self.p,a[i]) for i in range(1,len(a))])
    def rem(self,a,b):
        a=self.trim(a);b=self.trim(b);assert b
        while len(a)>=len(b):
            k=len(a)-len(b);v=self.div(a[-1],b[-1])
            for j,w in enumerate(b):a[k+j]=self.sub(a[k+j],self.mul(v,w))
            a=self.trim(a)
        return a
    def gcd(self,a,b):
        while b:a,b=b,self.rem(a,b)
        return self.scale(a,self.it[a[-1]]) if a else []
    def ev(self,a,x):
        r=0
        for c in reversed(a):r=self.add(self.mul(r,x),c)
        return r
    def ppow(self,a,n):
        r=[1]
        while n:
            if n&1:r=self.pm(r,a)
            a=self.pm(a,a);n//=2
        return r
    def hom(self,B,k,P,Q,W=None):
        """Homogeneous B(P,Q), optionally reducing each step modulo W."""
        def mult(a,b):
            z=self.pm(a,b);return self.rem(z,W) if W else z
        if W:P,Q=self.rem(P,W),self.rem(Q,W)
        a=[1];b=[1];ps=[a];qs=[b]
        for _ in range(k):ps.append(mult(ps[-1],P));qs.append(mult(qs[-1],Q))
        r=[]
        for i,c in enumerate(B):r=self.pa(r,self.scale(mult(ps[i],qs[k-i]),c))
        return r

MODS={7:(7,[1,0,1]),8:(2,[1,1,0,0,0,0,1]),9:(3,[2,1,0,0,1])}
HERM=[(8,[[14,48,49],[38,23,22],[39,22,1]]),(9,[[42,39,37],[3,0,25],[73,46,1]])]
# q, degree, numerator, denominator, a, v, branch form (coefficients), homogeneous branch degree
COVERS=[
(7,9,[0,1,4,2,4,4,0,2,1,1],[1,0,5,5,2,5,0,4,6],4,5,[2,5,2,4,6,4,3,4,0,6,3,1,6,3,5,2,1],16),
(7,10,[10,0,14,0,0,0,0,0,29,0,1],[0,14,0,26,0,0,0,47,0,3],0,2,[37,0,47,0,3,0,0,0,0,0,0,0,0,0,11,0,19,0,18],18),
(7,13,[0,4,2,5,6,5,3,4,1,3,2,1,1,1],[1,5,3,3,0,1,1,5,5,0,6,2,3],1,4,[4,3,0,6,6,5,2,6,1,2,3,5,5,0,4,1,0,3,4,6,0,2,5,5],24),
(8,5,[32,16,0,0,0,1],[17,1,0,0,1],4,22,[60,0,0,0,1,0,0,0,1],8),
(8,6,[0,25,24,24,1,1,1],[15,15,0,25,24,22],2,15,[22,0,25,0,25,0,23,0,25,0,23],10),
(8,7,[0,0,0,0,0,0,0,1],[1],2,1,[0,0,0,0,0,0,1],7),
(9,6,[0,75,75,77,43,0,1],[2,75,0,77],18,76,[77,0,0,42,0,0,77],7),
(9,8,[0,0,0,0,0,0,0,0,1],[1],3,76,[0,0,0,0,0,0,0,1],8),
]

def check_herm(E,H):
    assert all(E.bar[H[i][j]]==H[j][i] for i in range(3) for j in range(3))
    S={E.add(E.mul(x,x),x) if E.p==2 else E.mul(x,x) for x in range(E.Q)}|{E.Q}
    def ev(p,x):return p[2] if x==E.Q else E.ev(p,x)
    assert all(ev([ev(r,y) for r in H],x) for x in S for y in S)
    A,B,C=[[H[i][j] for i in range(3)] for j in (2,1,0)]
    def sf(a):return a[1]!=0 if E.p==2 else E.sub(E.mul(a[1],a[1]),E.mul(4%E.p,E.mul(a[0],a[2])))!=0
    assert H[2][2] and sf(H[2]) and sf(A)
    if E.p==2:
        assert B[2]
        D=E.pa(E.pm(E.pd(A),C),E.pm(A,E.pd(C)))
        R=E.pa(E.pm(D,D),E.pm(E.pm(A,C),E.pm(E.pd(B),E.pd(B))))
        assert E.gcd(B,R)==[1]
    else:
        assert H[0][0] and H[0][2] and H[2][0] and sf(H[0]) and sf(C)
        D=E.ps(E.pm(B,B),E.scale(E.pm(A,C),4%E.p))
        assert len(D)==5 and E.gcd(D,E.pd(D))==[1]
    print('Hermitian',E.q,'image',len(S),'PASS')

def check_cover(E,d,P,Q,a,v,B,k):
    assert len(P)==d+1 and P[-1] and Q and len(Q)<len(P) and E.gcd(P,Q)==[1]
    assert v and E.bar[v]==v
    S=set()
    for x in range(E.Q):
        u,w=E.ev(P,x),E.ev(Q,x);assert u or w
        S.add(E.div(u,w) if w else E.Q)
    S.add(E.Q)
    def M(x):return a if x==E.Q else E.Q if x==E.bar[a] else E.add(a,E.div(v,E.sub(x,E.bar[a])))
    assert all(M(E.Q if x==E.Q else E.bar[x]) not in S for x in S)
    W=E.ps(E.pm(E.pd(P),Q),E.pm(P,E.pd(Q)))
    assert W and B and B[-1] and len(B)<=k+1 and not E.hom(B,k,P,Q,W)
    assert len(P)-len(Q)==1 or len(B)<k+1
    # M^{-1}(z)=(bar(a) z+v-N(a))/(z-a)
    D=E.hom([E.bar[x] for x in B],k,[E.sub(v,E.mul(a,E.bar[a])),E.bar[a]],[E.neg(a),1])
    assert E.gcd(B,D)==[1] and (len(B)==k+1 or len(D)==k+1)
    print('Cover',E.q,d,'image',len(S),'branch degree',k,'PASS')

if __name__=='__main__':
    E={q:Field(*args) for q,args in MODS.items()}
    for q,H in HERM:check_herm(E[q],H)
    for q,*args in COVERS:check_cover(E[q],*args)
    print('All certificates PASS')
