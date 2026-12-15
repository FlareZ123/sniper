"""Independent exact regression for path-pair MSTD refinement (Agent 144)."""
from fractions import Fraction as F
from itertools import product, combinations
from math import factorial

K = 640

def holes(mask, residues):
    a = {x for x in range(87) if ((mask >> x) & 1 if x < 40 else x % 8 in residues)}
    return a, set(range(87)) - a

left = holes(0x6E004325EC, {0, 1, 2, 5})
right = holes(0xB2801211DA, {0, 1, 2, 5})
expected = [({0,1,2,3,31},{0,1,3,17,22,30,31,33},{0,1,2,31,32}),
            ({3,6,7,17},{1,3,6,8},{7,8})]
for j in range(2):
    L,R = left[j],right[j]
    actual = [set(range(87))-{a+b for a in X for b in Y} for X,Y in [(L,L),(R,R),(L,R)]]
    assert tuple(actual) == expected[j]
    for i, H in enumerate(actual[:2]):
        n=sum((s not in H)!=(s>0 and s-1 not in H) for s in range(80))
        assert n == ((3,11),(7,9))[j][i]
    residues = {0,1,2,5} if j==0 else {3,4,6,7}
    assert {(a+b)%8 for a in residues for b in residues} == set(range(8))

for q in range(2,81):
    for a in range(1,q):
        p=F(a,q)
        poly=lambda x:x*x-(1-p)*x-p*(1-p)
        assert poly(1-p*p)==-p**3*(1-p)
        assert poly(F(4,3)-p)==(3*p-2)**2/9
        assert poly(F(6,5)-p+p*p/2)==(25*p*p*(1-p)**2+145*p*p-120*p+24)/100
        assert poly(F(6,5)-p+p*p/2)>0
        assert 72*p-60*p*p-37<0
        assert p-p*(1-p)==p*p

# Compare literal Bernoulli path avoidance to exact recurrence, no floating point.
for p in (F(1,7),F(1,3),F(1,2),F(2,3),F(5,6)):
    prev,cur=F(1),1-p*p
    for e in range(1,10):
        brute=sum(p**sum(bits)*(1-p)**(e+1-sum(bits)) for bits in product((0,1),repeat=e+1)
                  if all(not(bits[i] and bits[i+1]) for i in range(e)))
        assert brute==cur
        prev,cur=cur,(1-p)*cur+p*(1-p)*prev

checks=0
for n in range(2,31):
    E={s:[(a,s-a) for a in range(n) if a<s-a<n] for s in range(2*n-1)}
    for s,t in combinations(E,2):
        edges=E[s]+E[t];parent=list(range(n));deg=[0]*n
        def find(a):
            while parent[a]!=a:a=parent[a]
            return a
        for a,b in edges:
            x,y=find(a),find(b);assert x!=y;parent[x]=y
            deg[a]+=1;deg[b]+=1
        assert max(deg)<=2
        checks+=1

assert 80*K < 2**79
assert F(100,81)>F(24,29)
assert F(145,9)-40+24==F(1,9)
assert F(145,4)-60+24==F(1,4)
assert (F(4)*F(149,5)/(K-4))**2 < F(3,80)
assert 48*(F(512,3)/(K-1))**3 < 1
assert F(200,K-1)<F(1,3)
assert 3**4>=16*4
assert 40*(1+F(1,K))<49
assert F(1360)*F(7,8)<1200
assert sum(F(7,10)**i/F(factorial(i)) for i in range(4))>2
assert 120*(K+1)==76920
assert 1601*(K+1)==1026241
assert checks==17545
print('PASS: seed transition counts, exact quadratic/path recurrence,',checks,'two-sum forests, K and entropy gates')
