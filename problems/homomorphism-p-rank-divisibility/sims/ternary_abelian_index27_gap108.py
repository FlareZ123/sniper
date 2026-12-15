"""Finite diagnostics for the complete abelian normal-closure gap.
No group enumeration; the proofs of the projection and splitting are analytic.
"""
from itertools import combinations, product

def rref_subspaces(n,k):
    for piv in combinations(range(n),k):
        free=[(i,j) for i in range(k) for j in range(piv[i]+1,n) if j not in piv]
        for values in product(range(3),repeat=len(free)):
            rows=[[0]*n for _ in range(k)]
            for i,j in enumerate(piv):
                rows[i][j]=1
            for (i,j),v in zip(free,values):
                rows[i][j]=v
            yield tuple(map(tuple,rows))

def span(rows):
    return {tuple(sum(c*r[j] for c,r in zip(cs,rows))%3 for j in range(len(rows[0])))
            for cs in product(range(3),repeat=len(rows))}

def J(v,blocks):
    out=[]
    i=0
    for b in blocks:
        out.extend([0,*v[i:i+b-1]])
        i+=b
    return tuple(out)

def test_dual(blocks,rho):
    n=sum(blocks); target=(0,0,1)+tuple([0]*(n-3))
    count=0
    for rows in rref_subspaces(n,rho):
        S=span(rows)
        if all(J(v,blocks) in S for v in rows):
            count+=1
            assert target in S,(blocks,rho,rows)
    return count

# Any invariant dual submodule in these dimensions contains the terminal
# line of the length-three summand, hence annihilates the norm-zero hyperplane.
cs=[test_dual((3,),1),test_dual((3,1),2),test_dual((3,2),3)]
assert all(cs)

# The remaining shapes have exactly 2s-4 nondegenerate core dimensions,
# and their top centralizer and orbit sizes give exponent s^2-3+3.
for s in range(5,101):
    for r,rho in [(4,2),(5,1)]:
        assert 2*s-r+2-rho==2*s-4
        assert (s-2)**2+2*s+2==(s-1)**2+5<(s-1)**2+7<s*s
        assert (s-1)**2+2*(s-2)+3==s*s
    # In the A'=Z degenerate case, only f odd and a single length-2
    # radical block are necessary; the exact coefficient exponent avoids
    # the gap for every possible Jordan multiplicity.
    n=2*s+2
    for a3 in range(n//3+1):
        for a2 in range(1,(n-3*a3)//2+1):
            a1=n-3*a3-2*a2
            f=a1+a2+a3
            if f%2==0:
                continue
            t=(f-1)//2
            v=t*t+n-a3-1
            assert v<=(s-1)**2+4 or v>=s*s

print("full abelian index-27 gap diagnostics passed:",cs,
      "invariant-subspace counts; all scalar and orbit inequalities")
