from fractions import Fraction
from math import comb
from collections import Counter

def count_starts(s,N,w):
    return sum((i==0 or (s>>(i-1))&1) and not (s>>i)&((1<<w)-1)
               for i in range(N-w+1)) if 1<=w<=N else 0
def max_run(s,N,value):
    best=cur=0
    for i in range(N):
        cur=cur+1 if ((s>>i)&1)==value else 0
        best=max(best,cur)
    return best
def intersection_sum(N):
    return sum(comb(k+j,j)*comb(N-1-k,j)
               for k in range(N) for j in range(N-k))
for n in range(2,11):
    N=n-1;M=1<<N
    starts=0;ev=Counter();inter=0
    info=[(s.bit_count(),max_run(s,N,0),max_run(s,N,1)) for s in range(M)]
    for s,(k,z,o) in enumerate(info):
        for l,z2,o2 in info:
            x=count_starts(s,N,n-l)
            starts+=x
            E1=z>=n-l;E2=o2>=k+1;E3=z2>=n-k;E4=o>=l+1
            assert bool(x)==E1
            assert not((E1 or E2) and (E3 or E4))
            ev["E1"]+=E1;ev["E2"]+=E2;ev["E3"]+=E3;ev["E4"]+=E4
            ev["union"]+=E1 or E2 or E3 or E4
            inter+=E1 and E2
    E=Fraction(1,4)*Fraction(3,4)**N*(1+Fraction(2*N,3))-Fraction(1,4)**n
    assert E==Fraction(starts,M*M)
    assert len({ev[f'E{i}'] for i in range(1,5)})==1
    assert ev['union']==4*ev['E1']-2*inter
    assert inter<=N*N*intersection_sum(N)
    print(n,ev['union'],ev['E1'],inter,'exact checks passed')
for N in range(1,65):
    s=intersection_sum(N)
    if N>=3: assert s==3*intersection_sum(N-1)-intersection_sum(N-2)
    assert Fraction(s)*Fraction(3,8)**(N-1)<=64
print('intersection generating-function recurrence checked through N=64')
