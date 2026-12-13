"""Exact illustration of the necessary affine marginal condition, not an exhaustive Property O search."""
from itertools import combinations

def mask(s): return sum(1 << int(i) for i in s)
def submasks(i): return [s for s in range(i+1) if s&i==s]
def chi(s,x): return 1-2*((s&x).bit_count()%2)
def parity(H,s): return sum(e&s==s for e in H)%2

def filter_support(H,n):
    N=(1<<n)-1
    for e in H:
        I=N^e
        C={0}|{s for s in submasks(I) if s and parity(H,s)}
        if any(a^b not in C for a in C for b in C): return e,C
    return None

rows='''0124 0101
0125 1011
0126 1001
0135 1010
0146 0100
0234 1001
0235 0101
0236 1010
0346 1000
1234 1101
1235 0100
1236 1011
1346 1001'''.splitlines()
anchor=mask('0123')
patterns=[(anchor,mask('0123'[i:])) for i in range(5)]
for row in rows:
    s,b=row.split(); patterns.append((mask(s),mask(''.join(i for i,j in zip(s,b) if j=='1'))))
H=sorted(set(e for e,b in patterns)); n=7
assert len(H)==14
G=[sum(x&e==b for e,b in patterns)-1 for x in range(1<<n)]
assert min(G)==0 and sum(G)==16
hist={}; checked=0
for I in range(1<<n):
    t=sum(e&I==0 for e in H)
    if not t: continue
    A=submasks(I); m={a:16*sum(G[x] for x in range(1<<n) if x&I==a)//(1<<(n-I.bit_count())) for a in A}
    assert all(v>=1 and v%2==t%2 for v in m.values())
    C={0}|{s for s in A if s and parity(H,s)}
    assert all(a^b in C for a in C for b in C)
    if t%2==0:
        assert C=={0} and set(m.values())=={2}
    else:
        assert len(C)>1 and set(m.values())=={1,1+len(C)}
        a0=next(a for a in A if m[a]>1)
        assert all((m[a]>1)==all(chi(s,a)==chi(s,a0) for s in C) for a in A)
        assert all(s.bit_count()<=4 for s in C)
    if I.bit_count()==n-4: hist[len(C)]=hist.get(len(C),0)+1
    checked+=1
assert filter_support(H,n) is None
print('literal tight cover: checked',checked,'conditioned sets; individual-edge code sizes',hist)

# Explicit relaxed support families; only one satisfies the new linearity filter.
E=[sum(1<<i for i in s) for s in combinations(range(8),4)]
Hbad=[E[i] for i in [0,9,10,11,12,13,14,15,20,25,38,43,50,58]]
Hpass=[E[i] for i in [0,1,5,14,16,19,34,36,39,45,54,60,63,67]]
for F in (Hbad,Hpass):
    assert len(set(F))==14 and min(sum(e>>i&1 for e in F) for i in range(8))>=6
    assert not any(all((a&b).bit_count()<=1 for a,b in combinations(T,2)) for T in combinations(F,3))
assert filter_support(Hbad,8) is not None
assert filter_support(Hpass,8) is None
print('strict filter example:',Hbad,filter_support(Hbad,8))
print('relaxed survivor:',Hpass)
