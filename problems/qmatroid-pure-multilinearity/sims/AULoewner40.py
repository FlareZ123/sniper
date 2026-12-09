"""Exact GF(2^d) cross-check of cyclic-primary Loewner bounds; no dependencies."""
from collections import Counter
from functools import reduce
from operator import xor

MODS = {2:0x7, 3:0xb, 4:0x13, 5:0x25, 6:0x43, 7:0x83, 8:0x11b, 9:0x211, 10:0x409}

def gf(d, p):
    n = 1 << d
    def mul(a,b):
        s=0
        while b:
            if b&1: s^=a
            b>>=1; a<<=1
            if a&n: a^=p
        return s
    def power(a,k):
        s=1
        while k:
            if k&1: s=mul(s,a)
            a=mul(a,a); k>>=1
        return s
    inv=[0]+[power(a,n-2) for a in range(1,n)]
    assert all(mul(a,inv[a])==1 for a in range(1,n)), (d,p)
    sq=[[power(a,1<<i) for i in range(d)] for a in range(n)]
    return mul,power,inv,sq

def basis(xs):
    B={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in B: x^=B[j]
            else: B[j]=x; break
    return list(B.values())

def kernel(cols):
    B={}; K=[]
    for i,x in enumerate(cols):
        y=1<<i
        while x:
            j=x.bit_length()-1
            if j in B: x^=B[j][0]; y^=B[j][1]
            else: B[j]=(x,y); break
        if not x: K.append(y)
    return K

def expected(d):
    out={0:2}
    for r in range(1,(d-1)//2+1): out[2*r]=6*4**(r-1)
    if d%2==0: out[d]=1<<(d-1)
    assert sum(out.values())==1<<d
    return out

def run(d,p):
    mul,power,inv,sq=gf(d,p); n=1<<d
    # One alpha from every Frobenius orbit through d=6; four fixed orbits thereafter.
    alphas=[a for a in range(n) if len(set(sq[a]))==d and a==min(sq[a])]
    if d>6: alphas=alphas[:4]
    total=0
    for a in alphas:
        for h in (2,4,8):
            di=[power(inv[a^sq[a][i]],h) for i in range(1,d)]
            xp=[[sq[1<<k][i] for i in range(1,d)] for k in range(d)]
            hist=Counter(); survivors=set()
            for b in range(n):
                cof=[mul(b^sq[b][i],di[i-1]) for i in range(1,d)]
                cols=[reduce(xor,(mul(c,x) for c,x in zip(cof,row)),0) for row in xp]
                K=kernel(cols); R=d-len(K); hist[R]+=1
                hs=[mul(power(a,j),k) for j in range(h) for k in K]
                dim=len(basis(hs))
                assert dim==min(d,h*(d-R)), (d,a,h,b,R,dim)
                if b not in (0,1) and dim>=d-2: survivors.add(b)
            assert hist==expected(d),(d,a,h,hist,expected(d))
            # Independently construct predicted survivors by evaluating every low-height fraction.
            rmax=((h-1)*d+2)//(2*h)
            def ev(v): return reduce(xor,(power(a,i) for i in range(rmax+1) if v>>i&1),0)
            v=[ev(i) for i in range(1<<(rmax+1))]
            direct={power(mul(x,inv[y]),2*h) for x in v for y in v if y}-{0,1}
            assert survivors==direct,(d,a,h,rmax,survivors^direct)
            total+=n
    print(f'd={d} alpha_orbits={len(alphas)} checks={total} histogram={expected(d)}',flush=True)

if __name__=='__main__':
    for d,p in MODS.items(): run(d,p)
