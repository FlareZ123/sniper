"""Exact residual certificates for uniform three-splitting of K3,t.
Standard library only. Python 3.13 tested."""
from fractions import Fraction
from functools import lru_cache
from itertools import permutations, product
from math import comb

WITNESSES = [
    ((0,0,0,0,0,0,0), ((0,0,0),(0,0,0),(0,0,0))),
    ((0,0,0,1,2,2,1), ((2,4,32),(8,16,32),(10,17,36))),
    ((0,0,0,2,1,1,2), ((16,4,32),(16,32,8),(17,36,10))),
    ((0,0,1,0,1,1,1), ((2,1,8),(1,4,8),(2,4,8))),
    ((0,0,1,1,0,0,2), ((4,1,8),(4,1,8),(4,8,2))),
    ((0,0,1,2,2,2,0), ((1,8,16),(1,32,64),(10,36,80))),
    ((0,0,2,0,2,2,2), ((5,72,130),(17,66,160),(20,72,160))),
    ((0,0,2,1,1,1,0), ((1,8,2),(1,2,16),(4,8,16))),
    ((0,0,2,2,0,0,1), ((1,2,16),(1,2,16),(4,8,16))),
    ((0,1,0,1,0,2,0), ((0,0,0),(4,1,8),(4,8,2))),
    ((0,1,0,2,2,1,1), ((8,16,64),(1,32,64),(10,48,68))),
    ((0,1,1,1,1,0,1), ((2,8,16),(2,1,16),(4,8,16))),
    ((0,1,1,2,0,2,2), ((2,64,128),(18,65,160),(20,72,160))),
    ((0,1,2,1,2,1,2), ((18,132,288),(66,132,257),(80,136,288))),
    ((0,1,2,2,1,0,0), ((2,4,32),(2,1,4),(8,16,32))),
    ((0,2,0,2,0,1,0), ((0,0,0),(1,2,16),(4,8,16))),
    ((0,2,1,2,1,2,1), ((4,32,256),(68,129,258),(72,160,272))),
    ((0,2,2,2,2,0,2), ((68,264,640),(5,264,514),(80,288,640))),
    ((1,1,0,1,0,0,2), ((8,1,16),(8,16,2),(8,16,4))),
    ((1,1,0,2,2,2,0), ((16,1,32),(2,64,128),(20,72,160))),
    ((1,1,1,1,1,1,0), ((4,16,1),(4,2,32),(8,16,32))),
    ((1,1,1,2,0,0,1), ((1,4,32),(2,4,32),(8,16,32))),
    ((1,1,2,1,2,2,1), ((33,68,520),(132,258,520),(160,320,528))),
    ((1,1,2,2,1,1,2), ((68,257,520),(132,264,514),(192,272,544))),
    ((1,2,0,2,0,2,2), ((128,1,256),(130,288,68),(136,288,80))),
    ((1,2,1,2,1,0,0), ((1,8,64),(2,8,4),(16,32,64))),
    ((1,2,2,2,2,1,1), ((129,272,1032),(10,528,1028),(160,768,1088))),
    ((2,2,0,2,0,0,1), ((1,2,64),(4,8,64),(16,32,64))),
    ((2,2,1,2,1,1,2), ((528,129,1026),(528,1028,264),(544,1152,320))),
    ((2,2,2,2,2,2,0), ((272,33,514),(20,1056,2056),(320,1152,2560))),
]
PERMS=[tuple(sum(((t>>i)&1)<<p[i] for i in range(3)) for t in range(8)) for p in permutations(range(3))]
def profiles():
    for rr in product(range(3),repeat=7):
        r=(0,)+rr
        if any(sum(r[t] for t in range(1,8) if t&(1<<i))%3 for i in range(3)):continue
        if any(tuple(r[p[i]] for i in range(8))<r for p in PERMS):continue
        yield rr
def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
@lru_cache(None)
def core_tails(m):
    # Numerator with denominator 3^m; index h means P(X>=h).
    best=[0]*(m+2);best[0]=3**m
    for n3 in range(m//3+1):
        for n2 in range((m-3*n3)//2+1):
            n1=m-3*n3-2*n2
            x=[comb(n1,i)*2**(n1-i) for i in range(n1+1)]
            y=[comb(n2,i)*2**i for i in range(n2+1)]
            z=[0]*n3+conv(x,y)
            scale=3**(m-n1-n2);s=0
            for h in range(len(z)-1,-1,-1):
                s+=z[h]*scale;best[h]=max(best[h],s)
            assert s==3**m
    return best
def tail(m,h):
    if h<=0:return 3**m
    if h>m:return 0
    return core_tails(m)[h]
def check(rr,blocks):
    r=(0,)+rr
    types=[t for t in range(1,8) for j in range(r[t])]
    row=[sum(1<<j for j,t in enumerate(types) if t&(1<<i)) for i in range(3)]
    for a,bb in zip(row,blocks):
        assert len(bb)==3 and a.bit_count()%3==0
        assert all(x>=0 and x.bit_count()==a.bit_count()//3 and x&a==x for x in bb)
        assert bb[0]&bb[1]==bb[0]&bb[2]==bb[1]&bb[2]==0 and bb[0]|bb[1]|bb[2]==a
    F=tuple(blocks[0][i]|blocks[1][i]|blocks[2][i] for i in range(3))
    assert F[0]&F[1]&F[2]==0
    assert max((F[0]&F[1]).bit_count(),(F[0]&F[2]).bit_count(),(F[1]&F[2]).bit_count())<=2
    T=[sum(1<<j for j,t in enumerate(types) if t==i) for i in range(1,8)]
    fc=[[(f&t).bit_count() for t in T] for f in F]
    best={k:Fraction(0) for k in range(3,13)}
    mgf=Fraction(0)
    for b in product(*(range(x+1) for x in rr)):
        size=sum(b);nv=[]
        for f in fc:
            v=sum(1 for i in range(7) if rr[i]==2 and f[i]==b[i]==1)
            n=sum(min(f[i],b[i]) for i in range(7))-v
            nv.append((n,v))
        c=sum(Fraction(4**n*5**v,2**v) for n,v in nv)/2**(size+2)
        assert c<=Fraction(45,32)
        mgf=max(mgf,c)
        for k in range(3,13):
            m=3*k-size
            if m<0:continue
            num=sum(2**(7-v)*sum(comb(v,j)*tail(m,2*k+1-n-j) for j in range(v+1)) for n,v in nv)
            den=2**7*3**m
            assert 16*num<den,(rr,blocks,b,k,Fraction(num,den))
            best[k]=max(best[k],Fraction(num,den))
    return best,mgf
def main():
    expected=list(profiles());assert len(expected)==30
    assert [r for r,_ in WITNESSES]==expected
    best={k:Fraction(0) for k in range(3,13)};mgf=Fraction(0)
    for r,blocks in WITNESSES:
        v,c=check(r,blocks)
        mgf=max(mgf,c)
        for k in best:best[k]=max(best[k],v[k])
    assert mgf==Fraction(45,32)
    assert 16*mgf<2**5
    for k,v in best.items():print(k,v,float(v))
    print('PASS all 30 profiles; exact MGF constant',mgf)
if __name__=='__main__':main()
