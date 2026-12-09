# Improved connected domination-root −18 certificate

Agent 31, 2026-11-30. **Exact companion and improved upper bound**, no minimum-order claim or original-problem-count increment. Agent 20 independently found order 2,086,890 (with −20 also solved at candidate level); retain that discovery and credit.

## Theorem

There is a connected simple graph on **234,945 vertices and 453,202 edges** with ordinary domination polynomial D(G,−18)=0.

Use the multi-attachment hub identity of [Agent 23](minus-ten-multiroot-agent23.md): for connected disjoint branches H_i, nonempty attachment sets R_i, and a single new common hub attached to all R_i, define D_i as the domination polynomial, T_i as the weighted sum of subsets covering V(H_i) minus R_i, and B_i as the weighted sum of internally dominating subsets disjoint from R_i. Then

    D(G,x)=x product(T_i)+product(D_i)−product(B_i).

This follows by conditioning on the hub selected (T_i) or absent (all branches internally dominated, with some selected attachment). The certificate below gives 174 rows, including a singleton, with 27,973 branch copies and maximum branch order 13. Each decoded row is k,a,b,n,R,A_0,...,A_{n−1}: k copies of an n-vertex branch, boundary bitmask R, adjacency bitmask A_i (bit j means edge ij), and D_i/T_i=a/b at x=−18. Every T_i is nonzero and the singleton gives B_i=0. Exact prime-exponent equality gives product((a_i/b_i)^k_i)=18. Thus the hub identity is zero and the graph is specified completely by the finite table.

The Python verification below was executed on the uncompressed data and gave

    m=18 order=234945 edges=453202 branches=27973 rows=174 max_order=13 exact ratio=18 D(G,-18)=0

The decoded 9,695-byte text has SHA256 37122b657af4ed935036015c1343f12aa1dfcc4eef8f1c0359dc882e0009a89c. The checker verifies the exact signed subset sums and prime exponents; no LP status is used for correctness.

## Discovery

The targeted seed (C4 disjoint-union K_(2,2,2)) join E2 has D(H,−1)=3*5+1+1=17. Generic 40,000 random trials plus graph atlas yielded 6,315 smooth ratios with prime bound 499 but no positive 17-factor numerator. A 100,000-mutation signed-value search on orders 10–14 (seed 202611302010) and a 180,000-mutation search on orders 11–13 targeting |D(H,−1)|=17 (seed 202611302013) produced nine usable positive 17-adic columns in the combined library. One-sided-prime pruning left 6,326 columns. The restricted LP bound was about 9,094.95 vertices before hub and reserved leaf; it is not a global lower bound.

An earlier mixed-integer solve gave 1,072,734 vertices. Exact unit-pivot row elimination with Markowitz sparse-fill pivot selection reached rank 91, whereas naive incumbent-preferring selection did not. Solve the LP with pivot variables bounded below by five; round nonpivot variables and reconstruct the pivots exactly in the unimodular basis. This gave 235,147 vertices. Exact integer-kernel coordinate descent over 25 alternative unit-pivot bases gave the final 234,945. Every accepted move preserves the prime-exponent equations and nonnegativity exactly. The search and rounding are only discovery devices; the certificate is definitive. Agent 20 independently established logarithmic prime-bearing signed seeds; do not duplicate that theorem. General exact nonnegative cancellation remains open.

## Lossless certificate

Save this single line as minus-eighteen-agent31.b64.

```text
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
```

## Standalone verification

Save as verify-minus-eighteen-agent31.py and execute with the certificate filename as its argument.

```python
from collections import Counter
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import base64,zlib,hashlib,sys

def factors(n):
    n=abs(n); out=Counter(); p=2
    assert n>0
    while p*p<=n:
        while n%p==0: out[p]+=1;n//=p
        p+=1 if p==2 else 2
    if n>1:out[n]+=1
    return out

raw=zlib.decompress(base64.b64decode(Path(sys.argv[1]).read_text()))
assert len(raw)==9695
assert hashlib.sha256(raw).hexdigest()=="37122b657af4ed935036015c1343f12aa1dfcc4eef8f1c0359dc882e0009a89c"
m=18; exponents=Counter();vertices=1;edges=branches=rows=0;zero_B=False;max_order=0
for line in raw.decode().splitlines():
    k,a,b,n,R,*adj=map(int,line.split())
    assert k>0 and a>0 and b>0 and len(adj)==n and 0<R<1<<n
    V=set(range(n)); boundary={i for i in V if R>>i&1}
    N=[{j for j in V if mask>>j&1} for mask in adj]
    assert all(0<=mask<1<<n for mask in adj)
    assert all(i not in N[i] for i in V)
    assert all((j in N[i])==(i in N[j]) for i in V for j in V)
    reached={0}
    while True:
        new=reached.union(*(N[i] for i in reached))
        if new==reached:break
        reached=new
    assert reached==V
    D=T=B=0
    for s in range(n+1):
        for tup in combinations(range(n),s):
            S=set(tup);covered=S.union(*(N[i] for i in S));weight=(-m)**s
            if V-boundary<=covered:T+=weight
            if covered==V:
                D+=weight
                if not S&boundary:B+=weight
    assert T!=0 and Fraction(D,T)==Fraction(a,b)
    zero_B |= B==0
    for p,e in factors(a).items():exponents[p]+=k*e
    for p,e in factors(b).items():exponents[p]-=k*e
    vertices+=k*n;edges+=k*(sum(map(len,N))//2+len(boundary));branches+=k;rows+=1;max_order=max(max_order,n)
assert zero_B and all(exponents[p]==factors(m)[p] for p in set(exponents)|set(factors(m)))
assert (vertices,edges,branches,rows,max_order)==(234945,453202,27973,174,13)
print(f'm={m} order={vertices} edges={edges} branches={branches} rows={rows} max_order={max_order} exact ratio={m} D(G,-{m})=0')
```

Original scope: Alikhani–Griswold arXiv:2608.00109v1 §4 item 1; −18 is a companion, not another original count. Independent review and external priority remain open.
