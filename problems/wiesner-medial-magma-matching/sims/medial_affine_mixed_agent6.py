#!/usr/bin/env python3
"""Exact characteristic-two two-sheet medial construction (Agent 6).

No third-party packages.  --full builds the complete table and checks every
pair of rows; the default checks the finite incidence and assignment data.
The theorem for all 2^m is proved in the accompanying manuscript, not inferred
from the finite checks.  The code permits several small irreducible moduli.
"""
from collections import Counter, deque
from itertools import product, combinations
import argparse

MODULI = {2: 0b111, 3: 0b1011, 4: 0b10011, 5: 0b100101,
          6: 0b1000011, 7: 0b10000011, 8: 0b100011011}

class Field:
    def __init__(self, m):
        self.q = 1 << m
        self.mod = MODULI[m]
        q = self.q
        self.mul = [[self._multiply(a,b) for b in range(q)] for a in range(q)]
        self.inv = [0] + [next(b for b in range(1,q) if self.mul[a][b] == 1)
                          for a in range(1,q)]
    def _multiply(self, a, b):
        r = 0
        while b:
            if b & 1:
                r ^= a
            b >>= 1
            a <<= 1
            if a & self.q:
                a ^= self.mod
        return r
    def dot(self, a, b):
        return self.mul[a[0]][b[0]] ^ self.mul[a[1]][b[1]] ^ self.mul[a[2]][b[2]]
    def norm(self, a):
        i = next(x for x in a if x)
        return tuple(self.mul[self.inv[i]][x] for x in a)


def assignment(F):
    q, mul = F.q, F.mul
    dirs = [(1,x,y) for x,y in product(range(q),repeat=2)]
    dirs += [(0,1,x) for x in range(q)] + [(0,0,1)]
    labels = [(t,x) for t,x in product(range(2),range(q)) if t or x]
    forms = []
    for t,x in labels:
        x2 = mul[x][x]
        forms.append((x,x2,mul[x2][x2]^t))
    assert len({F.norm(l) for l in forms}) == len(forms) == 2*q-1
    neighbors = [[j for j,l in enumerate(forms) if F.dot(d,l)==0] for d in dirs]
    assert all(len(js) in (1,3,7) for js in neighbors)
    assert all(sum(j in js for js in neighbors)==q+1 for j in range(len(forms)))
    cap = (5*q+9+6)//7
    # Deterministic capacitated matching, augmenting from each new direction.
    owners = [[] for _ in forms]
    allocated = [-1]*len(dirs)
    for i in range(len(dirs)):
        queue = deque([i]); from_form = {i: None}; from_dir = {}
        end = None
        while queue and end is None:
            d = queue.popleft()
            for j in neighbors[d]:
                if j in from_dir:
                    continue
                from_dir[j] = d
                if len(owners[j]) < cap:
                    end = j
                    break
                for old in owners[j]:
                    if old not in from_form:
                        from_form[old] = j
                        queue.append(old)
        assert end is not None, 'Hall capacity must suffice'
        j = end
        while True:
            d = from_dir[j]
            old = allocated[d]
            if old != -1:
                owners[old].remove(d)
            allocated[d] = j
            owners[j].append(d)
            if d == i:
                break
            assert old == from_form[d]
            j = old
    counts = [len(ds) for ds in owners]
    assert sum(counts) == q*q+q+1 and max(counts)<=cap
    assert all(j in js for j,js in zip(allocated,neighbors))
    weights = [(q-1)*v for v in counts]
    W = max(weights)
    P = max(sum(weights[j] for j in js) for js in neighbors)
    w0 = weights[labels.index((1,0))]
    bound = max(P+20*q, w0+2*q*q+16*q, 4*W+q*q+2, 3*q*q+1)
    print(f'q={q}: |D|={len(forms)}, incidence={dict(sorted(Counter(map(len,neighbors)).items()))}, '
          f'cap={cap}, loads={dict(sorted(Counter(counts).items()))}, W={W}, P={P}, w0={w0}, R<={bound}')
    return dirs, labels, forms, allocated, weights, bound


def full_check(F, data):
    q, mul = F.q, F.mul
    dirs, labels, forms, allocated, weights, bound = data
    lookup = {d:i for i,d in enumerate(dirs)}
    A = list(product(range(q),repeat=3))
    B = list(product(range(2),range(q),range(q)))
    N, M = len(A),len(B)
    star = N+M
    n = star+1
    def bindex(t,x,y): return N+(t*q+x)*q+y
    def graph(a,t,x):
        x2=mul[x][x]
        return mul[a[0]][x]^mul[a[1]][x2]^mul[a[2]][mul[x2][x2]^t]^mul[x2][x]
    def mixed(a,b):
        t,s,u = b
        if a[1] == s:
            x=a[0]
        else:
            x=mul[a[2]^u][F.inv[a[1]^s]]
        return bindex(t,x,mul[s][x]^u)
    def op(i,j):
        if i>j: i,j=j,i
        if i>=N or j==star: return star
        a=A[i]
        if j>=N: return mixed(a,B[j-N])
        if i==j: return star
        d=F.norm(tuple(x^y for x,y in zip(a,A[j])))
        t,x=labels[allocated[lookup[d]]]
        z=graph(a,t,x)
        assert z==graph(A[j],t,x)
        return bindex(t,x,z)
    rows=[Counter(op(i,j) for j in range(n)) for i in range(n)]
    # Compare each complete histogram to the proof's exact formula.
    for i,a in enumerate(A):
        expected=Counter({star:2})
        for (t,x),w in zip(labels,weights):
            if w: expected[bindex(t,x,graph(a,t,x))]+=w
        for t,x in product(range(2),range(q)):
            expected[bindex(t,x,mul[a[1]][x]^a[2])]+=q-1
        for t,y in product(range(2),range(q)):
            expected[bindex(t,a[0],y)]+=1
        assert rows[i]==expected
    for k,(t,s,u) in enumerate(B):
        expected=Counter({star:M+1})
        for x in range(q):
            expected[bindex(t,x,mul[s][x]^u)]=q*q
        assert rows[N+k]==expected
    assert rows[star]==Counter({star:n})
    assert all(sum(row.values())==n and min(row)>=N for row in rows)
    # The operation is symmetric by its defining sort and all outputs are in B.
    # Verify image-square collapse directly over the B rows.
    assert all(op(i,j)==star for i,j in product(range(N,n),repeat=2))
    maxes={}; witnesses={}
    for i,j in combinations(range(n),2):
        if i<N and j<N:
            kind='AA-same' if A[i][1:]==A[j][1:] else 'AA-different'
        elif i<N and j<star: kind='AB'
        elif i>=N and j<star: kind='BB'
        else: kind='star'
        overlap=sum((rows[i]&rows[j]).values())
        if overlap>maxes.get(kind,-1):
            maxes[kind]=overlap; witnesses[kind]=(i,j)
        # Independently exclude one input from each row, and compare.
        z=op(i,j)
        assert rows[i][z] and rows[j][z]
        excluded=overlap-1
        if q<=4:
            ri,rj=rows[i].copy(),rows[j].copy()
            ri[z]-=1; rj[z]-=1
            assert sum((ri&rj).values())==excluded
    assert max(maxes.values())<=bound
    print(f'  full n={n}, checked {n*(n-1)//2} pairs, exact overlaps={maxes}, witnesses={witnesses}, r={max(maxes.values())-1}')


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--m',type=int,nargs='+',default=[2,3,4,5])
    p.add_argument('--full',action='store_true')
    args=p.parse_args()
    for m in args.m:
        F=Field(m)
        data=assignment(F)
        if args.full:
            if m>3: raise ValueError('full pair check is intended only for m<=3')
            full_check(F,data)

if __name__=='__main__': main()
