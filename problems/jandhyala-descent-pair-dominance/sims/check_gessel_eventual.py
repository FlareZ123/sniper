from fractions import Fraction
from itertools import permutations
from collections import Counter
from math import factorial

def parts(n,m=None):
    if n==0:yield ()
    else:
        for k in range(min(n,m or n),0,-1):
            for tail in parts(n-k,k):yield (k,)+tail
def desc(p):
    return sum((p[i]>p[i+1])<<i for i in range(len(p)-1))
def inv(p):
    v=[0]*len(p)
    for i,x in enumerate(p):v[x]=i
    return v
def character_values(n,nu):
    # Singleton labels first, long-cycle labels largest.
    nu=tuple(sorted(nu)); l=len(nu); full=(1<<(n-1))-1
    out=[0]*(full+1)
    for p in permutations(range(l)):
        s=bound=0; pos=0
        for i in range(l-1):
            pos+=nu[p[i]]
            bit=1<<(pos-1);bound|=bit
            if p[i]>p[i+1]:s|=bit
        missing=full^bound
        x=missing
        while True:
            out[s|x]+=(-1)**x.bit_count()
            if x==0:break
            x=(x-1)&missing
    return out
def znu(nu):
    z=1
    for k,m in Counter(nu).items():z*=k**m*factorial(m)
    return z
for n in range(1,9):
    N=1<<(n-1)
    actual=Counter((desc(p),desc(inv(p))) for p in permutations(range(n)))
    vals=[(character_values(n,nu),znu(nu)) for nu in parts(n)]
    for s in range(N):
        for t in range(N):
            value=sum(Fraction(v[s]*v[t],z) for v,z in vals)
            assert value==actual[s,t],(n,s,t,value,actual[s,t])
    print(n,N*N,'exact character Gram entries verified')
def count_word(bits):
    # Number of permutations of each possible final rank, by insertion.
    v=[1]
    for bit in bits:
        p=[0]
        for x in v:p.append(p[-1]+x)
        v=[p[-1]-p[j] if bit else p[j] for j in range(len(p))]
    return sum(v)
for n in (10,20,40,80,160):
    alt=[i%2 for i in range(n-1)]; E=count_word(alt)
    rs=[]
    for j in range(1,n-1):
        b=alt[:j]+[1-x for x in alt[j:]]
        rs.append((Fraction(count_word(b),E),j))
    best=max(v for v,j in rs); where=[j for v,j in rs if v==best]
    assert where==[2,n-3],(n,where)
    print(n,'one-defect maximum',where,'ratio',float(best))
