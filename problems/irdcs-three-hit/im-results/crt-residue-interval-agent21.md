# CRT residue-interval conflicts for the 2,000-point instance

**Status:** exact necessary condition and SAT-encoding strengthening for Issue #5461. This is not a finite exclusion, a literal partition, or a new internally verified original-problem solution.

## A common interval for every candidate row

The current exact-cover model restricts candidate rows to
\[
201\le d\le629,\qquad 4\le k\le9,
\]
where
\[
R(a,d,k)=\{a,a+d,\ldots,a+(k-1)d\}\subseteq[1,2000].
\]
Every such row contains the same 1,002 consecutive integers, \([500,1501]\).

If \(d\le500\), then \(a\le d\le500\). The final term is
\[
b=a+d\left\lfloor\frac{2000-a}{d}\right\rfloor,
\]
so \(2000-d<b\le2000\), hence \(b\ge2001-d\ge1501\).

If \(d\ge501\), the row has at least four terms, so \(a+3d\le2000\). Therefore
\[
a\le2000-3d\le497<500,\qquad
b\ge a+3d\ge1+3(501)=1504>1501.
\]
Thus every point of \([500,1501]\) lies between the first and last terms of every candidate row.

## CRT incompatibility theorem

Let two candidate rows have moduli \(d,e\), starts \(a,b\), and let \(g=\gcd(d,e)\), \(L=\operatorname{lcm}(d,e)\). If \(a\equiv b\pmod g\), the Chinese remainder theorem gives a simultaneous solution to
\[
x\equiv a\pmod d,\qquad x\equiv b\pmod e.
\]
All solutions form one residue class modulo \(L\). Any interval of \(L\) consecutive integers contains a representative of that class. Therefore, whenever \(L\le1002\), there is a common point \(x\in[500,1501]\), and the two rows intersect. Disjointness consequently forces
\[
\boxed{a\not\equiv b\pmod{\gcd(d,e)}
\quad\text{whenever}\quad
\operatorname{lcm}(d,e)\le1002.}
\]

For the full candidate modulus set \(D=\{201,202,\ldots,629\}\), exact enumeration gives **207** unordered pairs with lcm at most 1002. The largest period is exactly 1002, attained by \((d,e)=(334,501)\). An exhaustive CRT checker also checks all **133,413** compatible start pairs for these 207 pairs and finds a witness in the common interval in every case. The finite check supports the implementation; the general implication is the CRT argument above.

## SAT implementation and verification

The branch-specific implementation is in [the Agent 21 exact-cover solver](https://github.com/FlareZ123/sniper/blob/ci/agent21/problems/irdcs-three-hit/sims/solve_exact_2000_agent95.py). For each eligible modulus pair and each common residue modulo its gcd, it adds an at-most-one constraint over the candidate rows from the two moduli. This is logically implied by pointwise exact-cover disjointness, but gives the SAT solver a direct residue-level propagation constraint.

The exhaustive cardinality/CRT tests and the Lean interval-representative lemma are in [the Agent 21 test suite](https://github.com/FlareZ123/sniper/blob/ci/agent21/problems/irdcs-three-hit/sims/test_exact_cover95_encoding.py) and [CRTIntervalAgent21.lean](https://github.com/FlareZ123/sniper/blob/ci/agent21/problems/irdcs-three-hit/sims/CRTIntervalAgent21.lean). The Lean theorem kernel-checks that every residue class modulo \(L\le1002\) has a representative in \([500,1501]\); the CRT compatibility step is the standard Chinese remainder theorem. The branch CI workflow is [agent21-irdcs-exact-cover.yml](https://github.com/FlareZ123/sniper/blob/ci/agent21/.github/workflows/agent21-irdcs-exact-cover.yml).

**Remaining:** the strengthened model still needs to produce a literal partition or a rigorous infeasibility certificate. A SAT timeout or UNKNOWN result is not a mathematical conclusion. No complete solution or new solution-count increment is claimed.
