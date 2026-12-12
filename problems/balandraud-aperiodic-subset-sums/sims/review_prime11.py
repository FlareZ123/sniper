#!/usr/bin/env python3
"""Independent exact arithmetic replay of A113 prime-field proof and its base.
No imported author code. DP maximizes fiber growth at each layer histogram.
"""
from fractions import Fraction
from math import isqrt, factorial
from functools import lru_cache


def need(m):
    return (m*m+2*m+7)//4


def tri(t):
    return t*(t+1)//2


def layer(p,t):
    if t<p:
        return tri(t)+1
    if t<=p+1:
        return (p*p+1)//2
    return min(tri(t),(p**3+1)//2)


def quotient(p,c):
    L=p-2
    return 1+sum(layer(p,(c+i)//L)-1 for i in range(L))


def exp_lower(num,den,n):
    term=Fraction(1); total=term
    for j in range(1,n+1):
        term*=Fraction(num,den*j)
        total+=term
    return total


def ceil_log2(num,den=1):
    k=0
    while den<num:
        den*=2;k+=1
    return k


def cases(p,lo,hi):
    for m in range(lo,hi+1):
        for a in range(1,min(p,m)+1):
            b=max((p+1)//2,need(a))
            if b<p and (1<<a)>p//2:
                yield m,a,b,m-a


def all_prime():
    assert exp_lower(81,25,15)>25
    assert exp_lower(7,10,3)>2
    z=Fraction(269,50)
    assert z*z<29
    assert Fraction(784,625)*z*z/(1+Fraction(104,75)*z)-Fraction(7,5)/z>4
    assert Fraction(784,625)*16/(1+Fraction(8,5)*2)-Fraction(7,80)>4
    sparse=dense=0
    for p,s,m0 in ((13,360,540),(17,412,980),(19,435,1250),(23,479,1900)):
        assert s*s<=10000*p and m0*m0<p**5
        assert exp_lower(49*(s-100)*m0,10*s*p*p,40)>Fraction((m0+2)**2,4)
        sp=0
        for m,a,b,c in cases(p,2*p-1,m0-1):
            assert b*quotient(p,c)>=need(m),(p,m,a)
            sp+=1
        sparse+=sp
        ds=[]
        for d in (3,4):
            M=p**d; n=0
            directions=(p**(d-1)-1)//(p-1)
            for m in range(1,isqrt(4*M)+1):
                if need(m)<=(M+1)//2: continue
                D=min(M-1,need(m)-1)
                E=Fraction(p*p*min(2*ceil_log2(M-1),ceil_log2((M-1)*D,M-D)),14)
                # E = A/98, since log(2)/pi^2 < 1/14.
                u=-(-(5*E/m).numerator//(5*E/m).denominator)
                weights=[max(0,u-j*j) for j in range(-(p//2),p//2+1)]
                weighted=m*u-E
                assert weighted>0
                assert weighted*weighted>sum(w*w for w in weights)*(m+4*(p-2)*directions),(p,d,m)
                assert p*quotient(p,m-2*p+1)>=need(m),(p,d,m)
                n+=1
            ds.append(n);dense+=n
        print('prime',p,'sparse',sp,'dense',ds,flush=True)
    assert (sparse,dense)==(18513,980),(sparse,dense)


def rmax(p):
    return max(r for r in range(p) if r*(r+1)<p)


def strip(p,plane):
    return cases(p,2*(p-rmax(p))+1,2*p-3 if plane else 2*p-2)


def balance(y,n):
    return 1+sum(need((y+i)//n)-1 for i in range(n))


def partition(total,bins,small=1,cap=100):
    if total==0:
        yield ()
    elif bins>0:
        for n in range(small,min(total,cap)+1):
            for tail in partition(total-n,bins-1,n,cap):
                yield (n,)+tail


@lru_cache(None)
def frontier(ns):
    # A histogram counts, for each height j, how many bins retain >= j terms.
    # For each possible histogram retain maximal available restricted growth.
    if not ns:
        return {():0}
    tail=frontier(ns[1:]); n=ns[0]; out={}
    for ht,g in tail.items():
        for y in range(n+1):
            h=tuple((ht[j] if j<len(ht) else 0)+(j<y) for j in range(max(y,len(ht))))
            value=g+(n-y)**2//4
            if value>out.get(h,-1): out[h]=value
    return out


def allocation(p,b,ns,target):
    return any(min(p,b+g)*min(p,1+sum(need(j)-1 for j in h))>=target for h,g in frontier(ns).items())


def plane():
    nr=ns=nb=0
    for p in range(5,64,2):
        for m,a,b,k in strip(p,False):
            pairs=min(k//2,max(0,k-p+2))
            assert b*min(2*p,k+1+pairs)>=need(m),(p,m,a)
            nr+=1
    for p in range(17,144,2):
        for m,a,b,k in strip(p,True):
            target=need(m)
            if b*min(p,k+1)>=target:continue
            D=p-b; C=(target+p-1)//p
            h=2
            while h*h//4<D:h+=1
            assert k-p+1>=D and k-h+1>=C
            ns+=1
            for n in range(2,h):
                if n*(p-1)<k:continue
                y=k-n-2*(D-n*n//4)
                assert y>=0 and balance(y,n)>=C,(p,m,a,n)
                nb+=1
    print('base scalar',nr,ns,nb,flush=True)
    assert (nr,ns,nb)==(1578,9146,101584)
    for p,expected in ((7,43),(11,357),(13,3052)):
        count=0
        for m,a,b,k in strip(p,True):
            if b*min(p,k+1)>=need(m):continue
            for occ in partition(k,p-1,1,p):
                assert allocation(p,b,occ,need(m)),(p,m,a,occ)
                count+=1
        print('base occupancy DP',p,count,'cache',frontier.cache_info(),flush=True)
        assert count==expected
        frontier.cache_clear()


if __name__=='__main__':
    all_prime();plane();print('PASS independent exact arithmetic and occupancy DP')
