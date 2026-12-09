#!/usr/bin/env python3
"""Independent exact finite-field and boundary checks for FK Q6.5.
Carryless raw product followed by polynomial long division.
"""
from math import lcm
from collections import defaultdict

def rem(a,b):
    if not b: raise ZeroDivisionError
    while a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return a

class GF:
    def __init__(self,p): self.p=p;self.d=p.bit_length()-1;self.Q=1<<self.d
    def mul(self,a,b):
        c=0
        while b:
            j=(b&-b).bit_length()-1;c^=a<<j;b^=1<<j
        return rem(c,self.p)
    def pow(self,a,b):
        c=1
        while b:
            if b&1:c=self.mul(c,a)
            b>>=1;a=self.mul(a,a)
        return c
    def fr(self,a,r):
        for _ in range(r):a=self.mul(a,a)
        return a
    def tr(self,a,r,e):
        z=0
        for _ in range(e): z^=a;a=self.fr(a,r)
        return z
    def irred(self):
        # Stronger elementary test: every proper factor of degree <=d/2
        # divides one X^(2^j)-X. No prime-divisor table required.
        return self.fr(2,self.d)==2 and all(gcd(self.p,self.fr(2,j)^2)==1 for j in range(1,self.d//2+1))
    def source(self,x,k,e):
        t=self.tr(x,k,e); y=self.fr(x,k*(e-1)); A=x^self.fr(x,k)
        return y^self.mul(self.mul(t^x,t^y),self.pow(A,(1<<k)-2))
    def transformed(self,x,k,e):
        t=self.tr(x,k,e);v=x^t;u=self.fr(v,k);w=u^self.fr(u,k)
        return t^v^(self.mul(self.mul(v,u),self.pow(w,((1<<k)-2)%(self.Q-1))) if w else 0)

MODS={3:11,4:19,5:37,7:131,8:283,9:515,11:2053,13:8219,15:32771,16:65579,20:1048585,25:33554441,27:134217767,32:4294967437}
# Frozen certificate data. Each row is e,d,r,a,b,value. Independently
# recalculate from the displayed source, and check its q-Frobenius.
DATA='''4 4 1 6 8 7
4 4 3 2 9 8
4 8 2 4 33 243
4 8 6 15 20 211
4 16 4 104 232 34466
4 16 12 91 305 10034
4 32 8 336412070 2021045118 1926479381
4 32 24 2151641217 3608333028 3430397227
5 5 1 6 8 17
5 5 3 11 12 24
5 5 4 2 10 8
5 15 12 201 302 3171
5 20 12 785749 938506 822617
5 25 5 18422557 22518995 28660301
5 25 10 14757912 15280883 20403569
5 25 15 4723905 8408358 13971897
5 25 20 6673768 32171303 6577355
6 3 1 1 2 1
6 3 2 0 3 0
6 9 3 3 7 439
6 9 6 12 29 10
6 27 9 706647 57705403 103468327
6 27 18 35274595 115017236 62562917
7 7 1 5 12 69
7 7 2 17 28 119
7 7 3 10 20 54
7 7 4 9 20 103
7 7 5 0 12 0
7 7 6 5 12 116
8 8 1 47 48 37
8 8 2 9 32 94
8 8 3 15 52 26
8 8 5 33 38 41
8 8 6 8 24 250
8 8 7 3 15 172
8 16 4 132 169 3772
8 16 12 222 239 36001
8 32 8 1705509212 1775129468 1406288036
8 32 24 2618133811 4205767558 2172700809
9 9 1 3 8 11
9 9 2 13 50 394
9 9 4 24 38 307
9 9 5 28 38 406
9 9 7 12 22 47
9 9 8 16 74 494
9 27 3 86113770 130407075 82015117
9 27 6 94556925 99687034 47425630
9 27 12 59452022 71859611 72963627
9 27 15 8692640 85228292 102459936
9 27 21 84149075 98119594 131211126
9 27 24 10596357 118053896 15755441
10 5 1 7 17 3
10 5 2 2 10 20
10 5 3 2 3 20
10 5 4 6 18 31
10 25 5 23990171 27148522 30812010
10 25 10 254357 12974575 2728860
10 25 15 7147156 23976176 8843557
10 25 20 3906244 4093246 23147033
11 11 1 19 164 593
11 11 2 21 62 1415
11 11 3 128 176 642
11 11 4 30 56 140
11 11 5 31 122 360
11 11 6 60 66 1177
11 11 7 14 42 353
11 11 8 13 70 862
11 11 9 33 76 482
11 11 10 30 86 1555
13 13 1 106 134 4426
13 13 2 3 84 3955
13 13 3 158 174 2005
13 13 4 80 184 1922
13 13 5 277 308 6343
13 13 6 99 148 1175
13 13 7 231 244 841
13 13 8 89 128 6226
13 13 9 81 110 6287
13 13 10 18 172 5800
13 13 11 9 74 5648
13 13 12 35 94 5377'''

def check_residues():
    for d,p in MODS.items():assert GF(p).d==d and GF(p).irred(),d
    rows=defaultdict(list)
    for line in DATA.splitlines():
        e,d,r,a,b,z=map(int,line.split());f=GF(MODS[d]);k=r if r>=2 else r+d
        assert 0<=a<b<f.Q and e*r%d==0
        # Source exponent, rather than the transformed formula used in the author Lean file.
        ga=f.source(a,k,e);gb=f.source(b,k,e)
        assert ga==gb and f.fr(ga,k)==z,(e,d,r,ga,gb,z)
        assert f.transformed(a,k,e)==f.transformed(b,k,e)==z
        rows[e].append((d,r))
    cond={4:lambda k:k%16==0,5:lambda k:k%25==0 or k%5==2 and k%3!=0 and k%4!=0,6:lambda k:k%27==0,7:lambda k:k%7==0,8:lambda k:k%16==0,9:lambda k:k%9==0,10:lambda k:k%25==0,11:lambda k:k%11==0,13:lambda k:k%13==0}
    for e,rs in rows.items():
        L=lcm(*(d for d,r in rs),*( [3,4,25] if e==5 else []))
        assert all(cond[e](k)==(not any(k%d==r for d,r in rs)) for k in range(L)),e
    print('PASS 14 irreducible moduli,',sum(map(len,rows.values())),'literal-source collision residues and complete residue cover')

def check_quartic_boundary():
    F=GF(0x1100b) # overwritten by actual specified polynomial below
    F=GF((1<<16)|(1<<12)|(1<<3)|(1<<1)|1)
    assert F.irred()
    A,d,u=0x8c39,0xc43f,0xbe86
    m,p=F.mul,F.pow
    C=p(A,2)^p(d,2)^d
    U=m(p(A,2)^1,p(d,2))^m(p(A,2),d)^m(p(A,3),p(A,2)^A^1)
    E1=p(u,2)^m(p(A,2),u)^m(A^1,p(d,2))^m(A,d)^p(A,4)
    E0=p(A,4)^m(p(A,3),u)^p(A,3)^m(p(A,2),u)^m(A,p(d,2))^m(A,p(u,2))^m(p(d,2),u)^p(d,2)^m(d,u)
    conj=[F.fr(A,i) for i in range(16)]
    st=0
    for i,x in enumerate(conj):
        for y in conj[:i]: st^=m(x,y)
    assert (C,U)==(0x2d7c,0x40c8) and m(C,u)==U and E1==E0==0
    assert F.tr(A,1,16)==1 and st==0 and F.tr(u,1,16)==0
    print('PASS quartic k=16 boundary')

class Quad:
    def __init__(self,F,d): self.F=F;self.d=d;self.n=F.d;self.mask=F.Q-1
    def mul(self,x,y):
        a,b=x&self.mask,x>>self.n;c,f=y&self.mask,y>>self.n;m=self.F.mul
        bf=m(b,f)
        return (m(a,c)^m(bf,self.d))|((m(a,f)^m(b,c)^bf)<<self.n)
    def pow(self,x,e):
        r=1
        while e:
            if e&1:r=self.mul(r,x)
            e>>=1;x=self.mul(x,x)
        return r

def check_positive():
    F=GF(0x481) # x^10+x^7+1, reciprocal of author's modulus
    assert F.irred()
    d=next(x for x in range(F.Q) if F.tr(x,1,10)==1)
    Q=Quad(F,d);k=2;e=5;q=4;n=(q-1)+(q-2)*q*q+q**(e-1)+q**(e+1)
    scalars=[a for a in range(F.Q) if F.fr(a,k)==a];assert len(scalars)==4
    # Linear elimination: basis of X^4+X image, with preimages.
    piv={}
    for i in range(20):
        x=1<<i;y=Q.pow(x,4)^x
        while y:
            j=y.bit_length()-1
            if j in piv:
                v,w=piv[j];y^=v;x^=w
            else:piv[j]=(y,x);break
    assert len(piv)==18
    images=[]
    for a in range(F.Q):
        y=a;X=0
        while y:
            j=y.bit_length()-1;v,w=piv[j];y^=v;X^=w
        assert Q.pow(X,4)^X==a
        value=0
        for b in scalars:value^=Q.pow(X^b,n)
        assert value<F.Q and value==F.source(a,k,e)
        images.append(value)
    assert sorted(images)==list(range(F.Q))
    print('PASS all 1024 literal defining-sum outputs; modulus',hex(F.p),'quadratic coefficient',hex(d),'scalars',scalars,'n',n)

if __name__=='__main__':
    check_residues();check_quartic_boundary();check_positive()
