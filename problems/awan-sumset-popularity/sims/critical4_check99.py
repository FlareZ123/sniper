"""Exact certificate and finite geometry diagnostics for the four-point law."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, gcd, isqrt, prod
from random import Random

CATALOG = [
 (38769500, [(19,613),(187,607),(347,573)]),
 (168201860, [(55,1001),(287,993),(763,823)]),
 (200262964, [(73,1061),(191,1059),(801,879)]),
 (465780459, [(148,1406),(246,1404),(889,1276)]),
 (4392934350, [(74,2974),(298,2973),(2258,2454)]),
 (4739608160, [(587,3043),(1105,3001),(2277,2549)]),
 (9752292505, [(384,3879),(718,3872),(2438,3528)]),
 (53577080696, [(773,6845),(1165,6837),(4307,6225)]),
 (61303403216, [(2880,7004),(2915,6998),(4308,6600)]),
 (72616477340, [(189,7579),(1273,7567),(3759,7257)]),
 (73494149180, [(429,7609),(1523,7589),(5615,6411)]),
 (116257715431, [(1842,8840),(2010,8832),(3812,8625)]),
 (131057380255, [(238,9228),(1598,9212),(5821,8380)]),
 (134332133320, [(2453,9247),(4009,9049),(7179,7579)]),
]

def B(a): return comb(a+3,3)
def primes(n):
    return [p for p in range(2,n+1) if all(p%d for d in range(2,isqrt(p)+1))]

def check_catalog():
    for D,reps in CATALOG:
        assert len(set(reps))==3
        assert all(0<=a<b and B(a)+B(b)==D for a,b in reps)
        lo,hi=0,2*max(b for a,b in reps)+1
        while lo<hi:
            mid=(lo+hi)//2
            if B(mid)<D:lo=mid+1
            else:hi=mid
        assert B(lo-1)<D<B(lo)
    ps=[2,3,5,7,11,13]; M=prod(ps)
    numer={p:[p**3-p+1,p**3-2*p+1,p**3-3*p+2] for p in ps}
    tables=[]
    for _,reps in CATALOG:
        tables.append([[tuple(numer[p][int(r==a%p)+int(r==b%p)] for r in range(p)) for p in ps] for a,b in reps])
    mn=None; arg=None
    for h in range(M):
        residues=[h%p for p in ps]
        v=max(sum(prod(row[r] for row,r in zip(pair,residues)) for pair in tab) for tab in tables)
        if mn is None or v<mn:mn,arg=v,h
    assert mn==50248027103860 and M**3==27081081027000
    tail=prod(F(p**3-3*p+2,p**3) for p in primes(1000) if p>13)*(1-F(3,1000))
    assert tail>F(19,20)
    E=48*F(7,36)+96*F(157,720)+24*F(7,12)
    L=F(3,2); I=2*(50*L-E)
    lower=I*F(mn,M**3)*F(19,20)/96
    listed=L**3/3
    assert E==F(664,15) and I==F(922,15)
    assert lower>listed==F(9,8)
    print('residue certificate',M,'worst',arg,mn,'denominator',M**3)
    print('strict frequency gap lower',lower-listed,float(lower-listed))
    # Rational lower bound returned by the exact dyadic integral certificate.
    I=F(17786914962133056,211106232532992)
    gap=I*F(mn,M**3)*F(19,20)/96-F(125,81)
    assert gap==F(10983212573801016871357481,2858492494265329901371392000)>0
    print('strict gap at 5/3',gap)

def w(x):return sum(max(0,t) for t in x)
def add(x,y,sign=1):return tuple(a+sign*b for a,b in zip(x,y))
def cross(x,y):return (x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0])
def span(v):return max(0,*v)-min(0,*v)
def ell(x,y):return span(cross(x,y))
def all_minors(x,y):return max(abs(x[i]*y[j]-x[j]*y[i]) for i,j in combinations(range(4),2))

def check_geometry():
    rng=Random(99);N=1000;checks=0
    for _ in range(10000):
        a,b=sorted([rng.randrange(N+1),rng.randrange(N+1)])
        a,b=F(a,N),F(b-a,N)
        c,d=F(rng.randrange(N+1),N),F(rng.randrange(N+1),N)
        x=(1,-a,-b,-(1-a-b)); y=(c,1-c,-d,-(1-d))
        assert ell(x,y)==all_minors(x,y)
        assert (w(add(x,y,-1))>1)==(max(0,d-b)+max(0,a+b-d)>c)
        t=1-a-b
        assert ell(x,y)==1-c+a*c+max(0,b*c-d)+max(0,d-1+c*t)
        a,b,c,d=[F(rng.randrange(N+1),N) for _ in range(4)]
        x=(a,1-a,-b,-(1-b)); y=(c,-d,1-c,-(1-d))
        P=a*d+(1-a)*c;Q=a*(1-c)+b*c
        S=(1-a)*(1-d)+(1-b)*d;T=b*(1-d)+(1-b)*(1-c)
        assert ell(x,y)==all_minors(x,y)==max(P,Q,S,T)
        assert (w(add(x,y,-1))>1)==(max(b,d)>min(a,c))
        assert (w(add(x,y))<=1)==(a+c<=1 and a<=b and c<=d and b+d>=1)
        M2,M=sorted(max(t,1-t) for t in [a,b,c,d])[-2:]
        assert ell(x,y)<=M-(1-M2)*(M-M2)
        checks+=2
    for a,b,N in [(1,2,3),(1,3,7),(2,5,9),(3,7,12),(4,9,15)]:
        assert gcd(a,b,N)==1
        for q in range(1,51):
            v=sum(max(0,q-m*N) for m in range(1,q+1))
            literal=sum(1 for m in range(1,q+1) for t in range(q) if t+m*N<q)
            assert v==literal
    print('geometry cases',checks,'dilation cases',250)

def check_modular():
    count=0
    for p in (2,3,5,7):
        H=p*p
        V=list(product(range(p),repeat=3))
        for par in (True,False):
            j=0 if par else 1
            for r,s in product(range(p),repeat=2):
                bad=0
                for d in V:
                    if d[0]!=r:continue
                    if not any(d):bad+=H;continue
                    bad+=len({tuple(a*x%p for x in d) for a in range(p) if a*d[j]%p==s})
                A=F(1,p*p);B=p*A
                if par: pred=A+(1-A)*B if r==s==0 else A
                elif r==s==0:pred=(3-F(1,p))*A-A*B
                elif r==0 or s==0:pred=(2-F(1,p))*A
                else:pred=(1-F(1,p))*A
                assert F(bad,H*H)==pred
                count+=1
    print('rank probabilities',count)

if __name__=='__main__':
    check_catalog();check_geometry();check_modular()
