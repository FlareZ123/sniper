#!/usr/bin/env python3
"""Expand compact exact q=4 certificates. Standard library only."""
from random import Random
from check_quaternary import field,points,planes,check
from pathlib import Path
from sys import argv
MASK64=(1<<64)-1
class MT64:
    def __init__(self,seed):
        self.s=[seed&MASK64]
        for i in range(1,312):
            v=self.s[-1];self.s.append((6364136223846793005*(v^(v>>62))+i)&MASK64)
        self.i=312
    def __call__(self):
        if self.i==312:
            for k in range(312):
                x=(self.s[k]&0xffffffff80000000)|(self.s[(k+1)%312]&0x7fffffff)
                self.s[k]=self.s[(k+156)%312]^(x>>1)^(0xb5026f5aa96619e9 if x&1 else 0)
            self.i=0
        x=self.s[self.i];self.i+=1
        x^=(x>>29)&0x5555555555555555
        x^=(x<<17)&0x71d67fffeda60000
        x^=(x<<37)&0xfff7eee000000000
        x^=x>>43
        return x&MASK64
    def uniform(self,r):
        assert 0<r<1<<64
        while True:
            p=self()*r
            if (p&MASK64)>=((1<<64)%r):return p>>64
    def shuffle(self,a):
        # Exact two-swap shuffle used to produce the original certificates.
        if len(a)<2:return
        i=1
        if len(a)%2==0:
            j=self.uniform(2);a[i],a[j]=a[j],a[i];i+=1
        while i<len(a):
            r=i+1;x=self.uniform(r*(r+1));j,k=divmod(x,r+1)
            a[i],a[j]=a[j],a[i];i+=1
            a[i],a[k]=a[k],a[i];i+=1

def basis_data(m,f,yseed,rseed):
    add,M,I,S,T,lin=field(m,f)
    R=Random(yseed)
    while True:
        Y=[(1,0)]+[(R.randrange(1<<m),R.randrange(1<<m)) for _ in range(3)]
        val={p:lin(Y,p) for p in points()}
        if all(z!=(0,0) for z in val.values()):break
    # Build signature columns exactly using trace pairing. Matrix trace is
    # computed independently in field(); avoid multiplying every monomial by
    # iterating t -> t*x in the binary field.
    tm=[T((1<<i,0))[0] for i in range(m)];tmask=sum(v<<i for i,v in enumerate(tm))
    def trrow(a):
        r=0
        for i in range(m):
            r|=((a&tmask).bit_count()%2)<<i
            a<<=1
            if a>>m:a^=f
        return r
    rows=[]
    for u,v in planes():
        z,zp=val[u],val[v];zs,zps=S(z),S(zp)
        den=I(add(M(zps,z),M(zp,zs)))
        for ws in (zs,zps):
            r0=r1=0;t=M(ws,den)
            for i,(a,b) in enumerate(zip(u,v)):
                A,B=M(t,add(M(zp,(a&1,a>>1)),M(z,(b&1,b>>1))))
                ta,tb=trrow(A),trrow(B)
                r0|=(ta|tb<<m)<<(2*m*i)
                r1|=(tb|(ta^tb)<<m)<<(2*m*i)
            rows.extend([r0,r1])
    assert len(rows)==4*357
    n=8*m;columns=[0]*n
    for k,row in enumerate(rows):
        while row:
            j=(row&-row).bit_length()-1;columns[j]|=1<<k;row&=row-1
    perm=list(range(n));R=MT64(rseed);R.shuffle(perm);B={};pivots=[]
    for j in perm:
        x=columns[j]
        while x:
            i=(x&-x).bit_length()-1
            if i in B:x^=B[i]
            else:B[i]=x;pivots.append(j);break
    R.shuffle(pivots)
    off=0
    for j in pivots:
        if R()&1:off^=1<<j
    return Y,pivots,off

def expand(m,f,yseed,rseed,a):
    Y,P,off=basis_data(m,f,yseed,rseed);mask=(1<<m)-1
    assert 0<=a<1<<min(50,len(P))
    x=off
    for i,j in enumerate(P):
        if a>>i&1:x^=1<<j
    L=[((x>>(2*m*i))&mask,(x>>(2*m*i+m))&mask) for i in range(4)]
    return Y,L

def main(path):
    degrees=set();count=0
    for line in Path(path).read_text().splitlines():
        if not line or line.startswith('#'):continue
        mm,ff,ys,rs,aa=line.split();m=int(mm);f=int(ff,16)
        Y,L=expand(m,f,int(ys),int(rs),int(aa,16))
        count+=check(m,f,Y,L);assert m not in degrees;degrees.add(m)
        print(m,'PASS',flush=True)
    assert all(any(m%d==0 for d in degrees) for m in range(7,260,2))
    print(len(degrees),'degrees,',count,'exact plane tests; all odd degrees below 260 covered by divisibility')
if __name__=='__main__':main(argv[1] if len(argv)>1 else Path(__file__).with_name('quaternary_recipe.txt'))
