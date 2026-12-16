"""Exact arithmetic and finite local regressions for Agent105 manuscript.
No dependencies outside Python standard library. Not an end-to-end proof.
"""
from fractions import Fraction
from itertools import product

assert 32**(32*160)*80**(80*32) < 2**(32*80)*(3**3*29**29)**160*(79**79)**32
assert Fraction(1,64)+6*Fraction(1,80)<Fraction(3,32)
for r in (3,4,5):
    assert (Fraction(1,2)-Fraction(r,2**r))/(r*(r-1))>Fraction(1,80)

def valid(word):
    return all(not b or (i>0 and word[i-1]) or (i+1<len(word) and word[i+1])
               for i,b in enumerate(word))

def cluster_cost(word):
    iso=[i for i,b in enumerate(word) if b and not (i>0 and word[i-1]) and not (i+1<len(word) and word[i+1])]
    total=k=0
    prev=-3
    for i in iso:
        if i-prev!=2:
            total+=(k+1)//2
            k=0
        k+=1
        prev=i
    return total+(k+1)//2

nwords=0
for n in range(1,11):
    words=list(product((0,1), repeat=n))
    good=[w for w in words if valid(w)]
    for w in words:
        assert cluster_cost(w)==min(sum(x!=y for x,y in zip(w,v)) for v in good)
        nwords+=1

ngrids=0
for p in (2,3,5,7,11,13):
    for L in range(1,40):
        assert {p*L*b+p*c for b in range(L) for c in range(L)}=={p*t for t in range(L*L)}
        ngrids+=1
print("Exact entropy and scalar inequalities PASS;", nwords, "binary words;", ngrids, "radix grids")
