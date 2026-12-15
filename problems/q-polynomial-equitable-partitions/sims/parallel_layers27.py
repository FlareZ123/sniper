"""Finite diagnostics of the balanced-layer full-Q theorem.

Tests exact rational filtration action for enumerated small balanced layers.
This is not a census of all real embeddings or proof of the analytic theorem.
"""
from fractions import Fraction as F
from itertools import combinations, permutations, product


def dot(x,y): return sum(a*b for a,b in zip(x,y))


def orthogonalize(v,basis):
    v=list(map(F,v))
    for u in basis:
        c=dot(v,u)/dot(u,u)
        v=[a-c*b for a,b in zip(v,u)]
    return v


def connected(rows):
    seen={0}; todo=[0]
    while todo:
        for w in rows[todo.pop()]-seen: seen.add(w); todo.append(w)
    return len(seen)==len(rows)


def full_q(rows,coords,m,l):
    n=m*l; basis=[]; eigen=[]
    for r in range(l+1):
        if r==0: candidates=[[1]*n]
        else:
            candidates=[[coords[v]**j if v//l==i else 0 for v in range(n)]
                        for i in range(m) for j in range(r)]
            candidates.append([x**r for x in coords])
        grade=[]
        for v in candidates:
            u=orthogonalize(v,basis+grade)
            if any(u): grade.append(u)
        if not grade: return False
        lam=None
        for u in grade:
            au=[sum(u[w] for w in rows[v]) for v in range(n)]
            j=next(j for j in range(n) if u[j])
            a=au[j]/u[j]
            if any(au[v]!=a*u[v] for v in range(n)): return False
            if lam is not None and a!=lam: return False
            lam=a
        if lam in eigen: return False
        eigen.append(lam); basis+=grade
    return len(basis)==n


def candidates(m,l):
    pairs=list(combinations(range(m),2)); perms=list(permutations(range(l)))
    for a in [0,l-1]:
        for b in sorted({1,l-1}):
            for choices in product(perms,repeat=len(pairs)):
                rows=[set() for _ in range(m*l)]
                def edge(v,w): rows[v].add(w); rows[w].add(v)
                if a:
                    for i in range(m):
                        for v,w in combinations(range(i*l,(i+1)*l),2): edge(v,w)
                for (i,j),p in zip(pairs,choices):
                    for u in range(l):
                        for v in range(l):
                            if (v==p[u])==(b==1): edge(i*l+u,j*l+v)
                if connected(rows): yield rows


def main():
    checked=accepted=0
    for m,l in [(2,2),(3,2),(4,2),(5,2),(2,3),(3,3)]:
        coords=[list(range(l))*m,
                [3*i+j*j for i in range(m) for j in range(l)],
                [i*i+(i+1)*(j*j+j) for i in range(m) for j in range(l)]]
        for rows in candidates(m,l):
            for x in coords:
                checked+=1
                if full_q(rows,x,m,l):
                    accepted+=1
                    assert (m,l)==(2,2) and all(len(row)==2 for row in rows)
    assert accepted>0
    print(f"PASS: {checked} exact balanced-layer graph/embedding checks; {accepted} full-Q cases, all C4")


if __name__=='__main__': main()
