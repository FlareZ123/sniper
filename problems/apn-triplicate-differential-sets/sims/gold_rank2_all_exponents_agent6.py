#!/usr/bin/env python3
"""All-exponent rank-two Gold shear collision certificate, exact GF(8).

No finite-field dimension cutoff: the resultant bounds the algebraic degree of
one direction, then distinct-degree gcds check all Frobenius residues.
"""
from itertools import product
from math import gcd

# GF(8)=F2[t]/(t^3+t+1), polynomial basis bit coordinates.
def fm(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&8:a^=11
    return z
MT=[[fm(a,b) for b in range(8)] for a in range(8)]
INV=[0]+[next(b for b in range(1,8) if MT[a][b]==1) for a in range(1,8)]

def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return tuple(p)
Z=(); O=(1,); X=(0,1)
def add(p,q):
    z=list(p)+[0]*max(0,len(q)-len(p))
    for i,c in enumerate(q):z[i]^=c
    return trim(z)
def mul(p,q):
    if not p or not q:return Z
    z=[0]*(len(p)+len(q)-1)
    for i,c in enumerate(p):
        if c:
            for j,d in enumerate(q):
                if d:z[i+j]^=MT[c][d]
    return trim(z)
def scl(p,c):return trim(MT[c][d] for d in p)
def sq(p):
    if not p:return Z
    z=[0]*(2*len(p)-1)
    for i,c in enumerate(p):z[2*i]=MT[c][c]
    return trim(z)
def dv(p,q):
    if not q:raise ZeroDivisionError
    z=list(p); w=[0]*max(0,len(p)-len(q)+1)
    while len(z)>=len(q):
        i=len(z)-len(q); c=MT[z[-1]][INV[q[-1]]];w[i]=c
        for j,d in enumerate(q):z[i+j]^=MT[c][d]
        while z and not z[-1]:z.pop()
    return trim(w),tuple(z)
def rem(p,q):return dv(p,q)[1]
def ex(p,q):
    a,b=dv(p,q)
    assert not b, ('not exact',p,q,b)
    return a
def mon(p):return scl(p,INV[p[-1]]) if p else Z
def pgcd(p,q):
    while q:p,q=q,rem(p,q)
    return mon(p)

def determinant(M):
    """Fraction-free Bareiss elimination, with checked exact divisions."""
    M=[list(row) for row in M]; n=len(M); prev=O
    for k in range(n-1):
        piv=next((i for i in range(k,n) if M[i][k]),None)
        if piv is None:return Z
        M[k],M[piv]=M[piv],M[k]
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                M[i][j]=ex(add(mul(p,M[i][j]),mul(M[i][k],M[k][j])),prev)
            M[i][k]=Z
        prev=p
    return M[-1][-1]

# Bivariate GF(8) polynomials in a,u. Dict (i,j)->coefficient.
class P(dict):
    def __init__(self,x=0):
        if isinstance(x,int):super().__init__({(0,0):x} if x else {})
        else:super().__init__({k:c for k,c in x.items() if c})
    def __add__(self,q):
        q=P(q); z=P(self)
        for k,c in q.items():
            v=z.get(k,0)^c
            if v:z[k]=v
            elif k in z:del z[k]
        return z
    __radd__=__add__
    def __mul__(self,q):
        q=P(q); z=P()
        for (i,j),c in self.items():
            for (k,l),d in q.items():
                key=i+k,j+l;v=z.get(key,0)^MT[c][d]
                if v:z[key]=v
                elif key in z:del z[key]
        return z
    __rmul__=__mul__
    def __pow__(self,n):
        z=P(1);p=self
        while n:
            if n&1:z=z*p
            n>>=1;p=p*p
        return z
    def as_u(self):
        """Descending u coefficients in GF(8)[a]."""
        n=max(j for i,j in self); z=[{} for _ in range(n+1)]
        for (i,j),c in self.items():z[n-j][i]=c
        return [trim(p.get(i,0) for i in range(max(p,default=-1)+1)) for p in z]
    def at(self,x,y,mod):
        xx=[O];yy=[O]
        for i in range(max((i for i,j in self),default=0)):xx.append(rem(mul(xx[-1],x),mod))
        for j in range(max((j for i,j in self),default=0)):yy.append(rem(mul(yy[-1],y),mod))
        z=Z
        for (i,j),c in self.items():z=add(z,scl(rem(mul(xx[i],yy[j]),mod),c))
        return z

def prod(items):
    z=P(1)
    for p in items:z=z*p
    return z

def resultant(s,f):
    aa=s.as_u();bb=f.as_u();m=len(aa)-1;n=len(bb)-1
    M=[[Z]*i+aa+[Z]*(n-1-i) for i in range(n)]
    M += [[Z]*i+bb+[Z]*(m-1-i) for i in range(m)]
    return mon(determinant(M))

t=2;t2=MT[t][t];t3=MT[t][t2];v=MT[t2][t2];D=t2^t
A=P({(1,0):1}); U=P({(0,1):1}); C=[0,1,t,t^1]
PS=[(A+c)*(U+MT[c][c]) for c in C]

def equations(ks):
    den=[1+k*p for k,p in zip(ks,PS)]
    den4=prod(den);nums=[p*prod(den[j] for j in range(4) if j!=i) for i,p in enumerate(PS)]
    s=sum(nums,P())+D*den4
    den3=prod(den[:3]); ns=[PS[i]*prod(den[j] for j in range(3) if j!=i) for i in range(3)]
    A1=ns[1]+ns[0]+den3;At=ns[2]+ns[0]+t3*den3
    nd=At+t*A1; nv=At+t2*A1
    f=nd*nv+MT[D][D]*ns[0]*den3
    # Bad factors: p_c=0, 1+k_c p_c=0, d=a, or d in A.
    bad=prod(PS)*den4*(nd+D*den3*A)
    for c in C:bad=bad*(nd+MT[D][c]*den3)
    return s,f,bad,nd,nv,den3

def root_filter(r,s,f,bad,nd,nv,den3):
    """For each possible minimal degree over GF8 check Frobenius residues.

    Return survivors as pairs (s,k,polynomial). The q relation on d is also
    checked; it is necessary since d^q=v in the original collision.
    """
    deg=len(r)-1; left=r; x=X; tests=0; raw=0; hits=[]; ds=[]
    # Iterate 8-power of x in GF8[a]/r; each gcd is squarefree.
    for j in range(1,deg+1):
        for _ in range(3):x=rem(sq(x),r)
        h=pgcd(left,add(x,X))
        if len(h)<=1:continue
        ds.append((j,len(h)-1))
        # Strip all multiplicities of these factors from left.
        while True:
            g=pgcd(left,h)
            if len(g)<=1:break
            left=ex(left,g)
        # Every root of h lies in GF(2^(3j)); minimality gives 3j | n.
        u=rem(X,h)
        for k in range(3*j):
            if k%3==1 and gcd(k,3*j)==1:
                tests+=1
                g=pgcd(h,s.at(X,u,h))
                if len(g)>1:g=pgcd(g,f.at(X,u,g))
                if len(g)>1:g=ex(g,pgcd(g,bad.at(X,u,g)))
                if len(g)>1:
                    raw+=len(g)-1
                    # d=nd/(D*den3), v=nv/(D*den3), require d^(2^k)=v.
                    a=nd.at(X,u,g); b=den3.at(X,u,g); c=nv.at(X,u,g)
                    ap=a;bp=b
                    for _ in range(k):ap=rem(sq(ap),g);bp=rem(sq(bp),g)
                    dp=D
                    for _ in range(k):dp=MT[dp][dp]
                    cond=add(scl(rem(mul(ap,b),g),D),scl(rem(mul(c,bp),g),dp))
                    g=pgcd(g,cond)
                    if len(g)>1:hits.append((j,k,g))
            u=rem(sq(u),h)
        if len(left)<=1:break
    assert len(left)<=1, ('unprocessed resultant factors',len(left),deg)
    return ds,tests,raw,hits

# GF(64)=GF(8)[w]/(w^2+w+1), w not in GF8.
def f64add(a,b):return a^b
def f64mul(a,b):
    p,q=a&7,a>>3;r,s=b&7,b>>3
    return (MT[p][r]^MT[q][s])|((MT[p][s]^MT[q][r]^MT[q][s])<<3)
def f64pow(a,n):
    p=1
    while n:
        if n&1:p=f64mul(p,a)
        n>>=1;a=f64mul(a,a)
    return p

def multiple_zero_check():
    tests=0
    for orientation in [0,1]:
        zs=[v,v^1,1] if orientation==0 else [v^1,1,v]
        allowed=[{0,1,v,v^1}]+[{0,z} for z in zs]
        for i,c in enumerate(C):
            for e in C[i+1:]:
                h=c^e
                a=c|(h<<3);d=(c^h)|(h<<3)
                ks=[f64pow(a^z,60)^f64pow(d^z,60) for z in C]
                assert not all(k in allow for k,allow in zip(ks,allowed)), (orientation,c,e,ks)
                tests+=1
    return tests

def main():
    print('multiple-zero slice pair tests',multiple_zero_check(),flush=True)
    total=0;surv=[]
    for orientation in [0,1]:
        zs=[v,v^1,1] if orientation==0 else [v^1,1,v]
        for ik,k0 in enumerate([0,1,v,v^1]):
            for bits in product(range(2),repeat=3):
                ks=[k0]+[z if b else 0 for z,b in zip(zs,bits)]
                if ks.count(0)>=2:continue
                s,f,bad,nd,nv,den3=equations(ks)
                r=resultant(s,f)
                assert r, ('zero resultant',orientation,ik,bits)
                ds,tests,raw,hits=root_filter(r,s,f,bad,nd,nv,den3)
                assert not hits, ('surviving collision',orientation,ik,bits,hits)
                total+=tests;surv.extend((orientation,ik,bits,h) for h in hits)
                print(orientation,ik,bits,'deg',len(r)-1,'factor degrees',ds,'residue tests',tests,'raw',raw,'hits',hits,flush=True)
    print('total residue tests',total,'survivors',surv,flush=True)
    assert not surv
    return surv
if __name__=='__main__':main()
