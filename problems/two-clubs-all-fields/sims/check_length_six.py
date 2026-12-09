#!/usr/bin/env python3
"""Exact GF(q^6) classification test for q=2,3. No external dependencies.

Enumerates every 3-space by RREF, groups scalar-equivalent spaces, compares
complete ratio signatures, and determines radius by all possible rank-one
quotient residues, not by the candidate formula.
"""
from itertools import combinations, product
from collections import Counter, defaultdict
import sys


def run(q):
    n = 6
    Q = q**n
    # X^6 + X + (1 for F2, 2 for F3).
    digits = [tuple((a//q**i)%q for i in range(n)) for a in range(Q)]
    def enc(v): return sum(x*q**i for i,x in enumerate(v))
    def plus(a,b): return enc((x+y)%q for x,y in zip(digits[a],digits[b]))
    def times(a,b):
        c=[0]*11
        for i,x in enumerate(digits[a]):
            for j,y in enumerate(digits[b]): c[i+j] += x*y
        for j in range(10,5,-1):
            c[j-5]-=c[j]; c[j-6]-=(q-1)*c[j]
        return enc(x%q for x in c[:6])
    mul = [[times(a,b) for b in range(Q)] for a in range(Q)]
    add = [[plus(a,b) for b in range(Q)] for a in range(Q)]
    inv = [0]+[row.index(1) for row in mul[1:]] # every nonzero has inverse
    def power(a,e):
        z=1
        while e:
            if e&1:z=mul[z][a]
            a=mul[a][a];e//=2
        return z
    E={a for a in range(Q) if power(a,q**3)==a}
    assert len(E)==q**3
    tr=[0]*Q
    for a in range(Q):
        x=a
        for i in range(6):
            tr[a]=add[tr[a]][x];x=power(x,q)
        assert tr[a]<q
    assert any(tr)
    coeff=list(product(range(q),repeat=3))
    def span(basis):
        return tuple(sorted(add[add[mul[x][basis[0]]][mul[y][basis[1]]]][mul[z][basis[2]]] for x,y,z in coeff))
    spaces={}
    for piv in combinations(range(n),3):
        free=[(i,j) for i in range(3) for j in range(piv[i]+1,n) if j not in piv]
        for vals in product(range(q),repeat=len(free)):
            bas=[q**j for j in piv]
            for (i,j),v in zip(free,vals):bas[i]+=v*q**j
            s=span(bas); assert s not in spaces;spaces[s]=bas
    expected=1
    for i in range(3):expected*=q**(6-i)-1
    for i in range(3):expected//=q**(3-i)-1
    assert len(spaces)==expected,(len(spaces),expected)
    # Partition by scalar equivalence. Use all nonzero scalars, including F*.
    scalars={}; reps=[]
    for s in spaces:
        if s in scalars:continue
        reps.append(s)
        for a in range(1,Q):
            t=tuple(sorted(mul[a][x] for x in s)); assert t in spaces
            if t in scalars:assert scalars[t]==s
            scalars[t]=s
    assert len(scalars)==len(spaces)
    def dual(s):
        return tuple(a for a in range(Q) if all(tr[mul[a][x]]==0 for x in spaces[s]))
    def sig(s):
        c=[0]*Q
        for a in s[1:]:
            for b in s[1:]:c[mul[a][inv[b]]]+=1
        return tuple(c)
    groups=defaultdict(list)
    for s in reps:groups[sig(s)].append(s)
    for s in reps:
        d=dual(s); assert d in spaces
        assert set(groups[sig(s)])=={s,scalars[d]},(q,s,groups[sig(s)],scalars[d])
    # Quotient of F^9 by multiplication matrices. Each rank<=1 matrix
    # is x*y^T. RREF reduction avoids enumerating arbitrary received words.
    def vadd(x,y):return tuple((a+b)%q for a,b in zip(x,y))
    def submul(x,c,y):return tuple((a-c*b)%q for a,b in zip(x,y))
    def rref_rows(rows):
        rows=[tuple(x) for x in rows]; rr=[]
        while rows:
            r=rows.pop()
            for p,b in rr:r=submul(r,r[p],b)
            if not any(r):continue
            p=next(i for i,v in enumerate(r) if v)
            r=tuple(v*pow(r[p],-1,q)%q for v in r)
            rr=[(k,submul(b,b[p],r)) for k,b in rr]+[(p,r)]
            rr.sort()
        return rr
    rank1={tuple(x[i]*y[j]%q for i in range(3) for j in range(3)) for x in coeff for y in coeff}
    assert len(rank1)==1+(q**3-1)**2//(q-1)
    def rank1avoid(s,t):
        bs,bt=spaces[s],spaces[t]
        products=[mul[a][b] for a in bt for b in bs]
        rows=[tuple(tr[mul[q**i][a]] for a in products) for i in range(6)]
        rr=rref_rows(rows)
        def residue(r):
            for p,b in rr:r=submul(r,r[p],b)
            return r
        return len({residue(r) for r in rank1})<q**(9-len(rr))
    stats=Counter();froborbits={};yes=[]
    for s in reps:
        bas=spaces[s]
        sqdim=len(rref_rows(digits[mul[bas[i]][bas[j]]] for i in range(3) for j in range(i,3)))
        subfield=all(mul[inv[s[1]]][a] in E for a in s)
        cubicratio=any(sig(s)[a] for a in E if a>=q)
        formula=subfield or sqdim==6 and not cubicratio
        # Every admissible T has the scalar class of s or its dual by the
        # exhaustive ratio comparison above (and the dual preserves ratios).
        direct=any(rank1avoid(s,t) for t in groups[sig(s)])
        assert formula==direct,(q,s,bas,sqdim,cubicratio,formula,direct)
        stats[sqdim,cubicratio,direct]+=1
        if direct:yes.append(s)
    # Frobenius equivalence as an optional coarser relation.
    for s in reps:
        froborbits[s]=min(scalars[tuple(sorted(power(a,q**k) for a in s))] for k in range(6))
    print(f'q={q}: spaces={len(spaces)} scalar classes={len(reps)} ratio classes={len(groups)}; every homometry class = V and its dual')
    print('  (square-span dimension, cubic-subfield ratio, radius 5) : scalar classes')
    for k,v in sorted(stats.items()):print(' ',k,':',v)
    print('  radius 5 scalar classes =',len(yes),'Frobenius+scalar classes =',len({froborbits[s] for s in yes}))
    print('  all direct quotient checks agree with analytic classification')
    if q==3:
        s=span([1,power(q,282),power(q,117)])
        print('  paper example with alpha=X: radius5 =',scalars[s] in yes,'basis=',spaces[s])

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or [2,3]):run(q)
