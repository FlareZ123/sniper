"""Exact all-simplex certificate for the worst pure-a marker L=9.
Standard library only. Run alongside gaussian_two_stage32.py for N=8.
"""
from fractions import Fraction as F
from math import comb, factorial, prod, lcm
from functools import lru_cache
from itertools import product
import sys
S=10**9
C='1 1000 1001 00001 00101 10100 10101 10110 001001 010001 010101 0000101 0010101 0101001 00101001 01000101 10100001 10101000 10110000 11000001 11001000'.split()+['0'*9]

def choose(n,j):return comb(n,j) if 0<=j<=n else 0
def integer_stock(m,j):return comb(m,j)-sum(choose(m-len(w),j-w.count('1')) for w in C if len(w)<=m)
def stock(m,j):return F(integer_stock(m,j),comb(m,j))

def counts(k):
 for x in range(k+1):
  for y in range(k-x+1):
   for u in range(k-x-y+1):yield x,y,u,k-x-y-u

def full(n):
 for e in (0,1):
  for m in range((n-e+1)//2,n-e+1):
   for a in counts(m):
    if m+a[2]+a[3]+e==n:yield a,e,stock(m,a[1]+a[3])

def coeff_up(c):
    return (c.numerator*S+c.denominator-1)//c.denominator

@lru_cache(None)
def rootup(f,n):
    if not f:return 0
    num=f.numerator*S**n;den=f.denominator
    lo,hi=0,S
    while hi**n*den<num:hi*=2
    while lo<hi:
        m=(lo+hi)//2
        if m**n*den>=num:hi=m
        else:lo=m+1
    assert lo**n*den>=num
    return lo

@lru_cache(None)
def maxroot(a,b,n,depth,i):
    assert a>=0 and b>=0
    l,h=F(i,1<<depth),F(i+1,1<<depth)
    t=min(h,max(l,F(a,a+b))) if a+b else F(0)
    return rootup(t**a*(1-t)**b,n)

def term(n,a,e,co):
    x,y,u,v=a
    A,B,C,D=x*(n-1),y*(n-1),u*(n-2),v*(n-2)
    if e:
        yield co,A,B,C+n-1,D
        yield co,A,B,C,D+n-1
    else:yield co,A,B,C,D

def prepare(n):
    aa=[];bb=[]
    gam=F(n-2,n-4);den=lcm(n,gam.denominator)
    kappa=F(rootup(F(16),n-4),S) # 2^(2gam-2)
    for a,e,g in full(n):
        m=sum(a);j=a[1]+a[3];w=F(m-j,m)
        z=F(mult(a))
        if g<0:
            assert (m,j)==(8,3) and g==F(-1,56)
            for co,A,B,C,D in term(n,a,e,F(11,28)*kappa*z):
                ex=(F(A+C,n)-gam)*den;ey=(F(B+D,n)-gam)*den
                assert ex.denominator==ey.denominator==1 and ex>=0 and ey>=0
                bb.append((coeff_up(co),(int(ex),int(ey),den),(A,C,n),(B,D,n)))
        else:
            assert g>=F(1,7)*F((m-j)*j,m*(m-1))
        delta=w-10*g
        if delta>0:
            for co,A,B,C,D in term(n,a,e,delta*z):
                assert A+C>=n
                aa.append((coeff_up(co),(A+C-n,B+D,n),(A,C,n),(B,D,n)))
    return aa,bb

def mult(a):return factorial(sum(a))//prod(factorial(i) for i in a)

def bound(terms,depth,ix,is_,ir):
    return sum(co*maxroot(*x,depth,ix)*maxroot(*s,depth,is_)*maxroot(*r,depth,ir) for co,x,s,r in terms)

def verify(n,maxdepth=10):
    aa,bb=prepare(n)
    stack=[(0,0,0,0)];leaves=[0,0];mx=[0,0];deep=0;bad=[];hist={}
    while stack:
        d,i,j,k=stack.pop()
        v=bound(aa,d,i,j,k)
        if 100*v<99*S**4:
            leaves[0]+=1;mx[0]=max(mx[0],v)
        else:
            v=bound(bb,d,i,j,k)
            if 100*v<99*S**4:
                leaves[1]+=1;mx[1]=max(mx[1],v)
            else:
                if d==maxdepth:
                    bad.append((d,i,j,k));break
                stack.extend((d+1,2*i+x,2*j+y,2*k+z) for x,y,z in product((0,1),repeat=3))
                continue
        deep=max(deep,d);hist[d]=hist.get(d,0)+1
    assert not bad,(n,bad)
    assert sum(F(v,8**d) for d,v in hist.items())==1
    return len(aa),len(bb),leaves,mx,deep

def multi(d):
    for a in range(d+1):
        for b in range(d-a+1):
            c=d-a-b
            yield (a,b,c),factorial(d)//factorial(a)//factorial(b)//factorial(c)

def homogenized(m,j,D=11):
    out={t:comb(m,j)*v for t,v in multi(D)}
    for w in C:
        A=w.count('0');B=w.count('1');d=A+B
        for a in range(A+1):
            for b in range(B+1):
                c=choose(m-a-b,j-b)*comb(A,a)*comb(B,b)
                if c:
                    for (i,k,l),v in multi(D-d):
                        out[(i+A-a,k+B-b,l+a+b)]-=v*c
    assert out[(0,0,D)]==integer_stock(m,j)
    out[(0,0,D)]-=integer_stock(m,j)
    return out

def contraction_check():
    negative=[];cells=zeros=0
    for m in range(10):
        for j in range(m+1):
            z=integer_stock(m,j)
            if z<0:negative.append((m,j,z))
            h=homogenized(m,j)
            assert min(h.values())>=0,(m,j,h)
            cells+=len(h);zeros+=sum(v==0 for v in h.values())
    assert negative==[(8,3,-1)],negative
    assert cells==4290
    print('PASS degree-11 immediate-tag contraction:',cells,'coefficients;',zeros,'zeros')

if __name__=='__main__':
    contraction_check()
    for n in list(map(int,sys.argv[1:])) or range(9,18):
        print('PASS marker row',n,verify(n),flush=True)
