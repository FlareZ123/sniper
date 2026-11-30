#!/usr/bin/env python3
"""Exact small-poset audit of the Aires--Kahn window--variance proof."""
from fractions import Fraction
from itertools import permutations
from math import factorial

def natural_posets(n):
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    for mask in range(1<<len(pairs)):
        rel={pairs[k] for k in range(len(pairs)) if (mask>>k)&1}
        if all((i,k) in rel for i,j in rel for j2,k in rel if j==j2):
            yield rel

def linear_extensions(vertices, relation):
    vertices=tuple(sorted(vertices))
    edges=[(i,j) for i,j in relation if i in vertices and j in vertices]
    return [p for p in permutations(vertices)
            if all(p.index(i)<p.index(j) for i,j in edges)]

def is_ideal(candidate, ground, relation):
    return all(i in candidate for j in candidate for i in ground
               if (i,j) in relation)

def check_poset(n, relation, check_cut):
    V=set(range(n)); exts=linear_extensions(V,relation); E=len(exts)
    pos=[{v:i+1 for i,v in enumerate(p)} for p in exts]
    for x in range(n):
        D={y for y in V if (y,x) in relation}
        U={y for y in V if (x,y) in relation}
        I=V-{x}-D-U
        ranks=[p[x] for p in pos]
        H=Fraction(sum(ranks),E*(n+1))
        m2=Fraction(sum(r*(r+1) for r in ranks),E*(n+1)*(n+2))
        var=m2-H*H
        gaps=[min((p[y] for y in U),default=n+1)
              -max((p[y] for y in D),default=0) for p in pos]
        W=Fraction(sum(gaps),E*(n+1))
        rhs=W*H*(1-H)/(2+W)
        mixed=any((i,j) in relation or (j,i) in relation
                  for i in I for j in D|U)
        assert var<=rhs,(n,relation,x,var,rhs)
        assert (var==rhs)==(not mixed),("equality",n,relation,x)
        if not check_cut: continue
        ideals=[]; ordered=sorted(I)
        for mask in range(1<<len(ordered)):
            J={ordered[k] for k in range(len(ordered)) if (mask>>k)&1}
            if is_ideal(J,I,relation): ideals.append(J)
        coeff={}; dg={}
        for J in ideals:
            A=D|J; B=U|(I-J)
            ea=linear_extensions(A,relation); eb=linear_extensions(B,relation)
            coeff[frozenset(J)]=Fraction(len(ea),factorial(len(A)))*Fraction(len(eb),factorial(len(B)))
            dm=1-Fraction(sum(max(e.index(d)+1 for d in D) for e in ea),
                          len(ea)*(len(A)+1)) if D else Fraction(1)
            dp=Fraction(sum(min(e.index(u)+1 for u in U) for e in eb),
                        len(eb)*(len(B)+1)) if U else Fraction(1)
            dg[frozenset(J)]=(dm,dp)
        for J in ideals:
            for K in ideals:
                a,b=frozenset(J|K),frozenset(J&K)
                assert coeff[a]*coeff[b]>=coeff[frozenset(J)]*coeff[frozenset(K)]
        for J in ideals:
            for z in I-J:
                jp=frozenset(J|{z})
                if jp in dg:
                    dm,dp=dg[frozenset(J)]; dm2,dp2=dg[jp]
                    assert dm2>=dm and dp2<=dp

def main():
    total=0
    for n in range(1,7):
        count=0
        for rel in natural_posets(n):
            count+=1; check_poset(n,rel,n<=5)
        total+=n*count
        print(f"n={n}: natural_posets={count}, vertex_cases={n*count}, cut_lattice={'checked' if n<=5 else 'not enumerated'}")
    print(f"PASS: {total} exact vertex cases.")

if __name__=="__main__": main()
