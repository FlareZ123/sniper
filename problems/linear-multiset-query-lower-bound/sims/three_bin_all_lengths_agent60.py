"""Exact certificate and diagnostics for the all-length three-bin hard family.
The nine modular quartics are certified by checking all 49 monic quadratics.
"""
from collections import Counter
from itertools import accumulate, product
from random import Random

TRIPLES = ('100','010','001')
TARGET = {
    (0,0):(1,2), (0,1):(1,1), (0,2):(1,1),
    (1,0):(1,1), (1,1):(1,1), (1,2):(1,0),
    (2,0):(1,1), (2,1):(1,0), (2,2):(1,0),
}
TABLE = {
    (0,0):(2,6,1,6,4), (0,1):(2,4,1,0,5), (0,2):(2,4,1,0,6),
    (1,0):(2,4,3,0,6), (1,1):(2,4,3,2,6), (1,2):(2,2,3,2,2),
    (2,0):(2,4,0,2,1), (2,1):(2,2,0,6,2), (2,2):(2,2,0,6,6),
}

def remainder(f,g,p=7):
    a=list(f)
    while a and not a[-1]: a.pop()
    while len(a)>=len(g):
        c=a[-1]*pow(g[-1],-1,p)%p;k=len(a)-len(g)
        for i,v in enumerate(g):a[i+k]=(a[i+k]-c*v)%p
        while a and not a[-1]:a.pop()
    return a

def mod_quartic(types,l):
    r=len(types);A,B,C=(sum(pow(2,i,7) for i,t in enumerate(types) if t==j)%7 for j in range(3))
    S=sum(pow(2,i,7) for i in range(r+1));z=pow(2,r,7)
    return tuple(x%7 for x in (2*A,2*(A+B),S,B+C+(z if l else 0),C+(z if l==2 else 0)))

def make(n,L,rng):
    assert L>0 and L%9==0
    r,l=divmod(n,3)
    assert r>=38
    K=(r-38)//L
    a=[0,2]
    for _ in range(K):
        seq=[None]*L
        for j in range(3):
            v=[0,1,2]*(L//9);rng.shuffle(v)
            seq[j::3]=v
        a.extend(seq)
    a.extend([1]*(r-36-len(a)))
    assert len(a)==r-36
    a.extend([2]*36)
    desiredA,desiredB=TARGET[r%3,l]
    haveA,haveB=(sum(pow(2,i,7) for i,t in enumerate(a) if t==j)%7 for j in (0,1))
    u=(desiredA-haveA)%7;v=(desiredB-haveB)%7
    slots=[i for i in range(r-36,r) if i%3==0]
    assert len(slots)==12 and u+v<=12
    for i in slots[:u]:a[i]=0
    for i in slots[u:u+v]:a[i]=1
    return a,l

def prefix_formula(types,l):
    # F=x^2 P(x,M/x^2). Integer exponent pairs (x,M).
    f=Counter()
    for j in range(len(types)+1):f[2,j]+=1
    for j,t in enumerate(types):
        if t==0:f[0,j+1]+=1;f[1,j+1]+=1
        elif t==1:f[3,j]+=1;f[1,j+1]+=1
        else:f[3,j]+=1;f[4,j]+=1
    if l:f[3,len(types)]+=1
    if l==2:f[4,len(types)]+=1
    return f

def main():
    divisions=0
    for (r,l),f in TABLE.items():
        A,B=TARGET[r,l];S=sum(2**i for i in range(r));z=2**r;C=(S-A-B)%7
        assert f==tuple(x%7 for x in (2*A,2*(A+B),S+z,B+C+(z if l else 0),C+(z if l==2 else 0)))
        assert f[0] and f[-1]
        for b,c in product(range(7),repeat=2):
            assert remainder(f,(b,c,1));divisions+=1
    rng=Random(6013);families=0;hist=0
    for n in range(114,350):
        for L in (9,18,27):
            for _ in range(2):
                types,l=make(n,L,rng);w=''.join(TRIPLES[t] for t in types)+'0'*l
                assert len(w)==n
                assert mod_quartic(types,l)==TABLE[(n//3)%3,n%3]
                F=prefix_formula(types,l)
                T=list(accumulate(map(int,w),initial=0));literal=Counter((i-3*t+2,t) for i,t in enumerate(T))
                assert F==literal
                valuations=tuple(min(j for (i,j) in F if i==k) for k in range(5))
                assert valuations==(1,1,0,1,1)
                H=[3*t-i for i,t in enumerate(T)]
                assert min(H)>=-2 and max(H)<=2
                assert max(abs(x) for x in accumulate(H))<=3*L+120
                for s in (1,2,3,n//4,n//2,n-2,n-1,n):
                    d=Counter(T[i+s]-T[i] for i in range(n-s+1))
                    assert len(d)<=3
                    assert 3*sum(k*v for k,v in d.items())==s*(n-s+1)+sum(H[n-s+1:])-sum(H[:s]);hist+=1
                families+=1
    print('PASS',divisions,'modular quadratic divisions,',families,'word/prefix/valuation instances,',hist,'histogram checks')

if __name__=='__main__':main()
