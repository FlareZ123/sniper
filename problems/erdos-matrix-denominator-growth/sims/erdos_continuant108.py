#!/usr/bin/env python3
"""Exact replay of the shared-anchor/series-gadget Erdős denominator construction.
Requires Python 3 and SymPy. All arithmetic is exact; not an asymptotic proof.
"""
from fractions import Fraction as F
from math import gcd, lcm
from itertools import product
import random
import sys
import sympy as sp
from sympy.polys.matrices import DomainMatrix


def continuants(w):
    p, q = 1, 0
    for a in w:
        q, p = p, a*p-q
    return p, q


def recover(p, q):
    rev = []
    while q:
        a = (p+q-1)//q
        rev.append(a)
        p, q = q, a*q-p
    assert p == 1
    return tuple(rev[::-1])


def construct(m, word, verify_full=True):
    assert m >= 3 and len(word) == m
    a = 26*m
    assert all(a-m+2 <= d <= a+1 for d in word)
    t = a+4*m-2
    H = [set() for _ in range(t)]
    def join(i,j):
        H[i].add(j); H[j].add(i)
    for i in range(a):
        for j in range(i,a): join(i,j)
    path_blocks = []
    at = a
    for w in [word, word, word[:-1], word[:-1]]:
        path = list(range(at,at+len(w)))
        path_blocks.append(path)
        at += len(w)
        for j,i in enumerate(path):
            if j: join(i,path[j-1])
            c = w[j] - int(j>0) - int(j+1<len(path))
            assert a-m <= c <= a
            for v in range(c): join(i,v)
    assert at == t
    A,B,C,D = path_blocks
    marks = [(A[0],0),(0,A[0]),(C[0],1),(1,C[0])]
    defects = {i for i,j in marks}
    degrees = list(map(len,H))
    assert min(degrees)>=25*m and max(degrees)<=30*m
    assert all(set(range(a-m)) <= h for h in H)
    for w,block in zip([word,word,word[:-1],word[:-1]],path_blocks):
        assert tuple(degrees[i] for i in block)==tuple(w)
    # (D+A)u=b, b_i=2/3 on the four defective main types, 1 otherwise.
    # Solve (D+A)(3u)=3b over integers, then divide by 3.
    rows = {}
    for i,h in enumerate(H):
        r = {j:1 for j in h}; r[i]=r.get(i,0)+degrees[i]; rows[i]=r
    Q = DomainMatrix(rows,(t,t),sp.ZZ)
    R = DomainMatrix({i:{0:2 if i in defects else 3} for i in range(t)},(t,1),sp.ZZ)
    nums, den = Q.solve_den(R)
    u = [F(int(x),3*int(den)) for x in nums.to_Matrix()]
    assert all(degrees[i]*u[i]+sum(u[j] for j in H[i])==F(2 if i in defects else 3,3) for i in range(t))
    assert min(u)>=F(1,2250*m) and max(u)<=F(1,25*m)
    p,q = continuants(word)
    assert gcd(p,q)==1 and recover(p,q)==tuple(word)
    assert u[B[-1]]-u[A[-1]]==F((-1)**(m-1),3*p)
    assert u[D[-1]]-u[C[-1]]==F((-1)**(m-2),3*q)
    n = 3*t+3*len(marks)
    assert n==90*m+6
    # Explicit row and column potentials; the unsigned extension is positive.
    rpot = [x for x in u for _ in range(3)]
    cpot = rpot.copy()
    mat = {}
    marked = set(marks)
    for i,h in enumerate(H):
        for j in h:
            if (i,j) not in marked:
                for ell in range(3): mat[3*i+ell,3*j+ell]=u[i]+u[j]
    for i,j in marks:
        z = u[i]+u[j]
        e = z/3+F(1,9); f=F(2,9)-z/3
        assert e>0 and f>0 and e-u[i]>0 and e-u[j]>0
        start = len(rpot)
        rpot += [e-u[j]]*3
        cpot += [e-u[i]]*3
        for ell,k in product(range(3),repeat=2):
            mat[3*i+ell,start+k] = e
            mat[start+ell,start+k] = f
            mat[start+ell,3*j+k] = e
    assert len(rpot)==len(cpot)==n
    rs = [F(0)]*n; cs=rs.copy(); lcd=1; sq=F(0)
    for (i,j),v in mat.items():
        assert v==rpot[i]+cpot[j] and v>0
        rs[i]+=v; cs[j]+=v; lcd=lcm(lcd,v.denominator); sq+=v*v
    assert all(x==1 for x in rs+cs)
    assert min(rpot+cpot)>0
    assert sq==sum(rpot)+sum(cpot)
    assert lcd%(3*p*q)==0
    # Two explicitly witnessed differences between actual supported entries.
    j=3*2  # unmarked anchor type 2, same layer
    assert mat[3*B[-1],j]-mat[3*A[-1],j]==F((-1)**(m-1),3*p)
    assert mat[3*D[-1],j]-mat[3*C[-1],j]==F((-1)**(m-2),3*q)
    if verify_full:
        # Explicit supported perfect matching: pair consecutive path types,
        # and match leftover odd-length path types to unused unmarked anchors.
        perm={}
        def pair(i,j):
            for k in range(3):
                perm[3*i+k]=3*j+k
                perm[3*j+k]=3*i+k
        spare=2
        for block in path_blocks:
            for h in range(0,len(block)-1,2):pair(block[h],block[h+1])
            if len(block)%2:
                pair(block[-1],spare); spare+=1
        for j in range(a):
            if 3*j not in perm: pair(j,j)
        for j in range(3*t,n):perm[j]=j
        assert len(perm)==n and len(set(perm.values()))==n
        assert all((i,j) in mat for i,j in perm.items())
        assert sum(mat[i,j] for i,j in perm.items())==sq
        # Connected bipartite support: each layer is connected before each
        # replacement, which inserts length-3 alternatives and joins layers.
        adj = [[] for _ in range(2*n)]
        for i,j in mat: adj[i].append(n+j);adj[n+j].append(i)
        seen={0}; stack=[0]
        while stack:
            for v in adj[stack.pop()]:
                if v not in seen:seen.add(v);stack.append(v)
        assert len(seen)==2*n
    return lcd,p,q,n,min(u),max(u)


def main():
    rng=random.Random(108)
    cases=[]
    for m in (3,4,5):
        alphabet=list(range(25*m+2,26*m+2))
        words=[(alphabet[0],)*m,(alphabet[-1],)*m,tuple(rng.choice(alphabet) for _ in range(m))]
        if m==3:words=list(product(alphabet,repeat=m))
        for w in words:cases.append((m,w))
    if len(sys.argv)>1 and sys.argv[1]=='quick':cases=cases[:2]+cases[-2:]
    distinct={}
    for m,w in cases:
        L,p,q,n,lo,hi=construct(m,w)
        distinct.setdefault(m,set()).add(L)
        print(f'PASS m={m} n={n} word={w} K={p},{q} lcd={L} min={lo} max={hi}',flush=True)
    print('PASS',len(cases),'exact full matrices; distinct LCD counts', {m:len(s) for m,s in distinct.items()})

if __name__=='__main__':main()
