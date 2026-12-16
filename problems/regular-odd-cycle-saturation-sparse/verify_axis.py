"""Exact diagnostics for axis-weight reflection and narrow fringe."""
from itertools import product
from math import prod, isqrt
from random import Random

def Tset(rad):
    p=1; T={0}
    for b in rad:
        T.update(p*i for i in range(1,b-1))
        p*=b
    return T

def weight(x,rad):
    w=0
    for b in rad:
        x,a=divmod(x,b)
        w+=0 if a==0 else 2 if a==b-1 else 1
    assert x==0
    return w

def bit_sums(S,n,ell):
    mask=1; clip=(1<<n)-1
    for _ in range(ell):
        out=0
        for s in S:
            out|=((mask<<s)&clip)|(mask>>(n-s))
        mask=out
    return mask

def instance(rad,c,odd):
    ell=2*(len(rad)-1); H=prod(rad); P=H-1; M=P+c
    T=Tset(rad); X=set(range(c))|{M-x for x in T}
    n=2*ell*M+2*c+(ell+1 if odd else 0)
    if odd:
        S={2*x+1 for x in X};S|={(-x)%n for x in S}
    else:
        S={(n//2+x)%n for x in X}|{(n//2-x)%n for x in X}
    assert 0 not in S and S=={(-x)%n for x in S}
    assert len(S)==2*c+2*len(T)-(not odd)
    smask=sum(1<<s for s in S)
    sums=bit_sums(S,n,ell)
    assert not smask&sums and smask^sums==(1<<n)-1, (rad,c,odd,n)
    return n,len(S)

def pair_below(Xnum,Xden,m,r,s):
    # X=Xnum/Xden; find b,c in given classes whose product <=X.
    # Pick a sum A with A>=2 sqrt(X), A congruent r+s mod m.
    root=isqrt(4*Xnum//Xden)
    A=root+1
    A+=(r+s-A)%m
    b=A//2-(A//2-r)%m
    # For sufficiently large X, b is positive and close to A/2.
    # Move b down until b(A-b)<=X, using a monotone binary search.
    top=b
    if b*(A-b)*Xden<=Xnum:
        return b,A-b
    lo=0; hi=(b-3)//m+1
    assert (b-hi*m)*(A-b+hi*m)*Xden<=Xnum
    while hi-lo>1:
        mid=(lo+hi)//2
        t=b-mid*m
        if t*(A-t)*Xden<=Xnum: hi=mid
        else:lo=mid
    b-=hi*m
    c=A-b
    assert b>=3 and c>=3 and b%m==r%m and c%m==s%m
    assert b*c*Xden<=Xnum
    # b immediately below X on the fixed-sum arithmetic parabola
    assert (b+m)*(c-m)*Xden>Xnum
    return b,c

def nth_root(n,k):
    lo=0;hi=1<<((n.bit_length()+k-1)//k)
    while hi-lo>1:
        x=(hi+lo)//2
        if x**k<=n:lo=x
        else:hi=x
    return lo

def parameters(n,ell):
    m=ell+1; d=ell//2+1
    J=nth_root(n,5)
    J-= (J-1)%m
    J=max(J,m+1)
    rad=[J]+[m+1]*(d-3)
    F=prod(rad)
    R=(n//2+ell) if n%2==0 else (n+ell-1)//2
    cmin=J+1
    # product H=F*b*c0; H = -R mod m
    b,c0=pair_below(R-m*cmin,ell*F,m,1,(-R)%m)
    rad+=[b,c0]
    H=prod(rad)
    c=(R-ell*H)//m
    assert c>=cmin and R==ell*H+m*c and min(rad)>=3
    assert n==2*ell*(H-1+c)+2*c+(m if n%2 else 0)
    return rad,c

def main():
    positions=0; cases=0; residues=0
    for d in (3,4,5):
        for rad in product(range(3,6 if d<5 else 5),repeat=d):
            T=Tset(rad);H=prod(rad);P=H-1;ell=2*(d-1)
            mask=1;clip=(1<<H)-1
            for _ in range(ell):
                out=0
                for s in T:out|=mask<<s
                mask=out&clip
            for x in range(H):
                assert ((mask>>(P-x))&1)==(x not in T)
            positions+=H
            for c in (rad[0]+1,rad[0]+2):
                for odd in (False,True):
                    n,k=instance(rad,c,odd)
                    cases+=1;residues+=n
    print('PASS axis reflection',positions,'positions; cyclic',cases,'groups',residues,'residues',flush=True)
    rng=Random(20261203); count=0
    for ell in (4,6,8,10,20,50):
        for bits in (200,400,1000):
            for i in range(100):
                n=(1<<(bits-1))|rng.getrandbits(bits-1)
                rad,c=parameters(n,ell)
                # exact crude check on size scale; ell-dependent constants
                assert (c+sum(rad))**5 < (1000*(ell+1))**(5*(ell//2+1))*n*n
                count+=1
    print('PASS all-order square-pair arithmetic',count,'large samples',flush=True)
    for ell in (4,6,8,10):
        for n in (10**12+1,10**18+3,10**30+7):
            rad,c=parameters(n,ell)
            print('ell,n,degree',ell,n,2*c+2*len(Tset(rad)) if max(rad)<100000 else 2*c+2*(1+sum(b-2 for b in rad)))
if __name__=='__main__':main()
