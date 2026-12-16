"""Independent exact radius-two classification. Analytic extension in manuscript.
Finite check only through n=40; beyond it product-gap lemma proves uniqueness.
"""
from math import comb

def partitions(n,lo=1):
    if n==0:
        yield ()
    else:
        for part in range(lo,n+1):
            for tail in partitions(n-part,part):
                yield (part,)+tail

def expected(n):
    if n==1:return [()]
    if n==2:return [(0,)]
    if n<=18:return [(0,)*(n-1),(n-2,)] if n>=3 else [(0,)]
    if n==22:return [(4,4,4,5)]
    k=(n+3)//5;a=5*k-(n-1)
    return [(3,)*a+(4,)*(k-a)]

def value(arms):
    # Independently apply the rooted profile recurrence; no closed formula assumed.
    P,Q,S,E=1,0,0,0
    for m in arms:
        A,B,C,D=(1,1,0,0) if m==0 else (1,0,1,0) if m==1 else (0,0,m,comb(m,2))
        P,Q,S,E=P*C,Q*C+P*B,S+A,E+D+S*A
    return P+Q+E
count=0
for n in range(1,41):
    best=-1; winners=[]
    for cost in partitions(n-1):
        arms=tuple(c-1 for c in cost);v=value(arms);count+=1
        if v>best:best=v;winners=[]
        if v==best:winners.append(arms)
    assert sorted(winners)==sorted(expected(n)),(n,winners)
    if n<=3:assert best==1
    elif n<=18:assert best==comb(n-1,2)
    elif n==22:assert best==348
    else:
        k=(n+3)//5;a=5*k-(n-1)
        assert best==3**a*4**(k-a)+3*a+6*(k-a)
# Gap lemma base L=40..44; each L->L+5 multiplies product by 4.
for L in range(40,45):
    k=(L+4)//5;a=5*k-L
    assert 3**a*4**(k-a)>81*comb(L,2)
assert 4*40*39>45*44
print('PASS: independent radius-two ties n<=40; partitions',count,'; analytic product-gap base 40..44')
