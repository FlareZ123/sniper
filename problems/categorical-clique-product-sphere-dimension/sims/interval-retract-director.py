"""Finite witnesses and interval-arithmetic checks for the Director theorem.
No external dependency; exact integer arithmetic. The unbounded conclusion
uses the analytic componentwise matching-retraction argument in the proof.
"""
from collections import Counter
from itertools import combinations, product

S14 = '10010 21112 22100 20221 01020 11201 00102 12022 02210 11111 21000 22001 12120 02011'.split()
T14 = '22121 02021 01021 02100 22111 02120 22021 21111 20121 22000 02111 01120 01001 21120'.split()
S13 = '02110 22202 10220 01022 20011 11101 12000 00102 21120 02221 11212 12112 01210'.split()
T13 = '11001 01110 01002 10200 01100 00022 01212 12010 00002 10112 00100 00200 10122'.split()
S15 = '12101 01120 11210 02000 10022 00202 10220 00211 02212 01021 11012 00112 10010 12222 11202'.split()
T15 = '00212 10011 00002 10111 02210 11011 01112 12022 10120 10110 00221 11200 01121 00000 02010'.split()

def edge(x, y):
    return all(a != b for a,b in zip(x,y))

def verify(S,T,alphabets):
    V=[''.join(x) for x in product(*alphabets)]
    assert len(S)==len(T) and len(set(S+T))==2*len(S)
    assert set(S+T)<=set(V)
    assert all(not edge(x,y) for side in (S,T) for x,y in combinations(side,2))
    assert all(edge(s,t)==(i==j) for i,s in enumerate(S) for j,t in enumerate(T))
    hist=Counter(sum(edge(x,s) for s in S) for x in V)
    assert hist[0]==len(S)
    f={x:(x if x in S else T[next(i for i,s in enumerate(S) if edge(x,s))]) for x in V}
    assert all(f[x]==x for x in S+T)
    assert all(edge(x,y) or not edge(f[x],f[y]) for x,y in combinations(V,2))
    print(len(S),len(V),len(V)*(len(V)-1)//2,dict(sorted(hist.items())), 'PASS')

verify(S13,T13,['012']*5)
verify(S14,T14,['012']*5)
verify(S15,T15,['01']+['012']*4)

D={0,2,4,5,6}
reachable={0}
for a in range(1,101):
    reachable={x+y for x in reachable for y in D}
    assert reachable=={0,2}|set(range(4,6*a+1))
for L in range(5,31):
    for U in range(L,L+20):
        whole=set().union(*(set(range(26*a+4,32*a+1)) for a in range(L,U+1)))
        assert whole==set(range(26*L+4,32*U+1))
for L in range(14,31):
    for U in range(L,L+20):
        whole=set().union(*(set(range(15*a,16*a+1)) for a in range(L,U+1)))
        assert whole==set(range(15*L,16*U+1))
for s in range(5):
    lo=13 if s==0 else 13*2**s+4
    hi=16*2**s
    for t in range(1,12):
        assert 25*lo+4==(25*(13 if s==0 else 13*2**s+4)+4)*26**(t-1)
        assert hi==2**(5*t+s-1)
        assert lo<=hi
        lo,hi=26*lo+4,32*hi
print('100 sumsets, 520 five-axis intervals, 340 four-axis intervals, 55 endpoint recurrences PASS')
