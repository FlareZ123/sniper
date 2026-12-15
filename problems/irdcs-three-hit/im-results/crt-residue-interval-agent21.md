# CRT residue-interval conflicts in the 2,000-point instance

**Status:** exact necessary condition and SAT-encoding strengthening for Issue #5461. This is not a finite exclusion, a literal partition, or a new internally verified original-problem solution.

## Mandatory row families and common interval

Write a row as
\[
R(a,d,k)=\{a,a+d,\ldots,a+(k-1)d\}\subseteq[1,2000].
\]
The current exact-cover reductions establish three mandatory families:

- **Middle forced rows:** every modulus \(223\le d\le374\) is used, with \(4\le k\le8\).
- **High four-hit rows:** exactly 93 or 94 selected rows have \(501\le d\le629\) and \(k=4\).
- **Low nine-hit rows:** exactly four selected rows have \(201\le d\le222\) and \(k=9\).

Every row in these families contains the same 1,008 consecutive integers, \([497,1504]\).

For a middle forced row, \(a\le d\le374<497\). Its final term is
\[
b=a+d\left\lfloor\frac{2000-a}{d}\right\rfloor,
\]
so \(2000-d<b\le2000\), hence \(b\ge2001-d\ge1627>1504\).

For a high four-hit row, \(k=4\) gives \(a+3d\le2000\), so
\[
a\le2000-3d\le497,\qquad b=a+3d\ge1+3(501)=1504.
\]

For a low nine-hit row, \(a\le d\le222<497\), while
\[
b=a+8d\ge1+8(201)=1609>1504.
\]
Thus every point of \([497,1504]\) lies between the first and last terms of every row in all three families.

## CRT incompatibility theorem

Let two such mandatory rows have moduli \(d,e\), starts \(a,b\), and let \(g=\gcd(d,e)\), \(L=\operatorname{lcm}(d,e)\). If \(a\equiv b\pmod g\), the Chinese remainder theorem gives a simultaneous solution to
\[
x\equiv a\pmod d,\qquad x\equiv b\pmod e.
\]
All solutions form one residue class modulo \(L\). Any interval of \(L\) consecutive integers contains a representative of that class. Therefore, whenever \(L\le1008\), there is a common point \(x\in[497,1504]\), and the two rows intersect. Disjointness consequently forces
\[
\boxed{a\not\equiv b\pmod{\gcd(d,e)}
\quad\text{whenever}\quad
\operatorname{lcm}(d,e)\le1008.}
\]

The eligible modulus set is
\[
D=[201,222]\cup[223,374]\cup[501,629].
\]
An exact enumeration gives **118** unordered eligible pairs with lcm at most 1008. The largest period is exactly 1008, attained by \((d,e)=(252,336)\). An exhaustive CRT checker also checks all **77,218** compatible start pairs for these 118 pairs and finds a witness in the common interval in every case. The finite check supports the implementation; the general implication is the CRT argument above.

## SAT implementation and verification

The branch-specific implementation is in [the Agent 21 exact-cover solver](https://github.com/FlareZ123/sniper/blob/ci/agent21/problems/irdcs-three-hit/sims/solve_exact_2000_agent95.py). For each eligible modulus pair and each common residue modulo its gcd, it adds an at-most-one constraint over the candidate rows from the two moduli. This is logically implied by pointwise exact-cover disjointness, but gives the SAT solver a direct residue-level propagation constraint.

The exhaustive cardinality/CRT tests and the Lean interval-representative lemma are in [the Agent 21 test suite](https://github.com/FlareZ123/sniper/blob/ci/agent21/problems/irdcs-three-hit/sims/test_exact_cover95_encoding.py) and [CRTIntervalAgent21.lean](https://github.com/FlareZ123/sniper/blob/ci/agent21/problems/irdcs-three-hit/sims/CRTIntervalAgent21.lean). The Lean theorem kernel-checks that every residue class modulo \(L\le1008\) has a representative in \([497,1504]\); the CRT compatibility step is the standard Chinese remainder theorem. The branch CI workflow is [agent21-irdcs-exact-cover.yml](https://github.com/FlareZ123/sniper/blob/ci/agent21/.github/workflows/agent21-irdcs-exact-cover.yml).

**Remaining:** the strengthened model still needs to produce a literal partition or a rigorous infeasibility certificate. A SAT timeout or UNKNOWN result is not a mathematical conclusion. No complete solution or new solution-count increment is claimed.
