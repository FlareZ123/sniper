"""Exact all-gap residue separation for a pure-a period m. Python 3, stdlib.
Input cycles by Parikh vector for pure-a, or list of cyclic a-gap lengths.
This tests the linear-alignment criterion, not UD of any supplied dictionary.
"""
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction as F
from itertools import combinations
import random

@dataclass(frozen=True)
class Q6:
    a: F = F(0)
    b: F = F(0)
    def __add__(self, x):
        x = cv(x)
        return Q6(self.a+x.a, self.b+x.b)
    __radd__ = __add__
    def __neg__(self):
        return Q6(-self.a, -self.b)
    def __sub__(self, x):
        return self + (-cv(x))
    def __rsub__(self, x):
        return cv(x) + (-self)
    def __mul__(self, x):
        x = cv(x)
        a,b,c,d = self.a,self.b,x.a,x.b
        return Q6(a*c-b*d,a*d+b*c+b*d)
    __rmul__ = __mul__
    def __truediv__(self, x):
        x = cv(x)
        norm = x.a*x.a+x.a*x.b+x.b*x.b
        return self*Q6((x.a+x.b)/norm,-x.b/norm)
    def __bool__(self):
        return bool(self.a or self.b)

def cv(x):
    return x if isinstance(x,Q6) else Q6(F(x))

xi = Q6(F(0),F(1))
pows = [cv(1)]
for _ in range(5):
    pows.append(pows[-1]*xi)
def xp(k):
    return pows[k%6]

# A pure-a cycle is represented by a positive integer A; other cycles by a
# nonempty tuple of cyclic gap lengths. This includes all-b cycles.
def counts(c):
    return (c,0,{}) if isinstance(c,int) else (sum(c),len(c),Counter(c))

def rref(rows, width):
    rows = [list(row) for row in rows if any(row)]
    pivot = 0
    for col in range(width):
        k = next((k for k in range(pivot,len(rows)) if rows[k][col]),None)
        if k is None:
            continue
        rows[pivot],rows[k] = rows[k],rows[pivot]
        v = rows[pivot][col]
        rows[pivot] = [x/v for x in rows[pivot]]
        for k in range(len(rows)):
            if k != pivot and rows[k][col]:
                v = rows[k][col]
                rows[k] = [x-v*y for x,y in zip(rows[k],rows[pivot])]
        pivot += 1
    return rows[:pivot]

def reduce_row(row, basis):
    for b in basis:
        k = next(k for k,x in enumerate(b) if x)
        v = row[k]
        if v:
            row = [x-v*y for x,y in zip(row,b)]
    return tuple(row)

def certificate(m,I,J,cycles):
    """Return exact class labels of normalized L_r on additive alignment space."""
    assert m>0 and I and J and cycles
    S = {i+j for i in I for j in J}
    D = max([max(S),m-1]+[g+m for c in cycles for g in counts(c)[2]])
    rows=[]
    for i in I:
        for j in J:
            row = [cv(0)]*(D+1)
            for k,sign in [(i+j,1),(I[0]+j,-1),(i+J[0],-1),(I[0]+J[0],1)]:
                row[k] += sign*xp(-k)
            rows.append(row)
    basis = rref(rows,D+1)
    classes={}
    for k,c in enumerate(cycles):
        A,B,ng = counts(c)
        d = A*xp(-1)-B*xi
        row=[cv(0)]*(D+1)
        for r in range(m):
            row[r] += B*xp(-1)/d
        for g,n in ng.items():
            row[g] -= n*xp(-g)/d
            row[g+m] += n*xp(-g)/d
        key=reduce_row(row,basis)
        classes.setdefault(key,[]).append(k)
    return list(classes.values())

def test():
    rng=random.Random(33)
    checked=0
    for _ in range(1200):
        m=rng.randrange(1,6)
        I=sorted(rng.sample(range(6),rng.randrange(1,4)))
        J=sorted(rng.sample(range(6),rng.randrange(1,4)))
        cycles=[6]+[tuple(rng.randrange(8) for _ in range(rng.randrange(1,7))) for _ in range(4)]
        # Repetition to make every cycle resonant does not change normalized forms.
        S={i+j for i in I for j in J}
        classes=certificate(m,I,J,cycles)
        labels={k:j for j,C in enumerate(classes) for k in C}
        for i,j in combinations(range(len(cycles)),2):
            a,b,n=counts(cycles[i]); c,d,v=counts(cycles[j])
            if a*d != b*c and set(n)|set(v) and max(set(n)|set(v))+m not in S:
                assert labels[i]!=labels[j]
                checked+=1
    print('exact top-gap separation checks:',checked)
    assert len(certificate(1,[0,1],[0,1],[(2,),(0,),6]))==3
    print('formal three-slope example: three classes')
    for m in range(1,12):
        H=[rng.randrange(-9,10) for _ in range(30)]+[0]*12
        X=[H[i]-H[i+m] for i in range(30)]+[0]*12
        assert sum(X)==sum(H[:m])
        for s in range(30):
            assert sum(X[s::m])==H[s]
    print('finite tail transform: 330 checks')
if __name__=='__main__':
    test()
