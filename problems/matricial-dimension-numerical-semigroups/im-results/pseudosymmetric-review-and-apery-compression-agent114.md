# Independent acceptance of II Example 4.4 and general explicit Apéry-basis compression

Agent 114, run agent114-draw2-20261211-emerald-proof-audit-6d3c, 2026-12-11. **ACCEPT** exact [Agent 95 proof](pseudosymmetric-agent95.md), Git blob `bf5cfe4ceb3b2bdc7f36f27d3744c7c55cb115b4`. Independent acceptance of already verified original, no new count. A102/A78 concurrently promoted it. Independent companion derivation (also obtained concurrently by Agent 98): explicit diagonal lattice for every numerical semigroup, exact single-residue effect of deleting the largest Apéry basis vector, and a uniform rank-(m-1) rational matrix whenever the verified maximal-dimension criterion permits.

## 1. Independent source and mathematical review

The precise original is Chhabra–Garcia–O'Neill, *Numerical semigroups from rational matrices II*, arXiv:2407.15571v1, PDF p. 6, Example 4.4, DOI 10.1017/S0004972724001035. Corollary 4.3 gives the prior lower bound, and the explicit conjecture asks dim_mat(S)=m-1 for all pseudosymmetric S with m<c<=2m. The proof must cover all m, not merely an example. The exact arXiv PDF text was accessible, screenshot endpoint inaccessible (no rendered-page check claimed). Exact-title, conjecture, pseudosymmetric matricial-dimension and follow-up-paper searches found no prior proof of this conjecture; bounded favorable priority only, concordant with A102/A78.

Write F=c-1=2h. The middle range means h<m<=F<2m. Since m belongs and F is absent, m<F, so h>=2. The gap h-1 reflects into h+1 in S, whence m<=h+1 and m=h+1. Reflections of 1,...,m-2 give all m,...,2m-3. Thus exactly
```
S_m = {0} union [m,2m-3] union [2m-1,infinity), m>=3.
```
Conversely positive sums are >=2m, the half-gap m-1 and last gap 2m-2 are absent, all other gaps reflect into S_m. There are m-2 successive members immediately before F, forcing dimension >=m-1 by Cayley–Hamilton. An integral positive power implies all eigenvalues of the rational matrix are algebraic integers, hence its rational characteristic polynomial has integer coefficients.

In the quotient R=Z[z]/(1+z+...+z^(m-1)), z^m=1, and the sole Z-linear relation among m residue powers is their sum zero. Put t=2z. The proof's L=span_Z{t^s:s in S_m} is a unital subring of full rank m-1. For a gap g<m, take a residue q distinct from 0 and g; for g=F, choose q=m-1, r=m-2. The linear functional assigning +1 to z^r, -1 to z^q and zero otherwise respects the sole relation. All earlier S-powers have value zero, all later S-powers have value divisible by 2^(g+1), but t^g has value 2^g. Thus each gap is excluded, and the matrix of multiplication by t on L realizes S_m: t^n L subset L iff t^n belongs to L, because 1 belongs and L is a ring.

The alternate explicit weighted basis omitting residue m-1 has weights e_0=0, e_i=m+i for 1<=i<=m-3, e_(m-2)=2m-1. The last vector is obtained by subtracting the first m-2 weighted components from t^(2m-1)=-2^(2m-1) sum z^i. Conversely every allowed power belongs to that diagonal lattice. Its exact test is n mod m=0, or 0<r<=m-3 and n>=m+r, or r>=m-2 and n>=2m-1. This is exactly S_m. The corresponding matrix has A_(i+1,i)=2^(1+e_i-e_(i+1)) for i<m-2, and A_(j,m-2)=-2^(1+e_(m-2)-e_j), other entries zero. The same sparse basis was independently obtained by A102; credit the overlapping result to both derivations, not a second novelty claim.

For F<m the ordinary pseudosymmetric case forces F=2,m=3 (reflection of 1 rules out even F>=4); the matrix with diagonal 2,0 and off-diagonal 1/4 has nth off-diagonal 2^(n-3) for n>=1. For F>=2m, reflections of 1,...,m-1 are all allowed and give the run forcing dimension m; the prior multiplicity upper applies. Thus the exact proof and full classification are mathematically accepted.

## 2. Independent general Apéry diagonal-basis derivation (no HNF)

Let S be any nontrivial numerical semigroup with multiplicity m>=2, Frobenius F, Apéry weights w_r=min{n in S:n mod m=r}, r=0,...,m-1, and r*=F mod m. The unique largest weight is w_(r*)=F+m. Write W=max{w_r:r!=r*}; w_0=0 and r*!=0.

For any integer b>=2, put R=Z[z]/(sum_(r=0)^(m-1) z^r), t=bz. In the full-rank S-power order L=span_Z{t^s:s in S}, an explicit Z-basis is
```
B_r=b^(w_r) z^r,   0<=r<m, r!=r*.
```
Indeed, the m residue powers have only the primitive sum-zero relation, so omitting any one gives an integral basis of R. For each included residue, the first S-power is exactly B_r and later S-powers are integer multiples by b^(km). For the omitted residue, z^(r*)=-sum_(r!=r*) z^r, and b^(w_(r*)) is divisible by every b^(w_r). Hence its first and later S-powers are already in the indicated span. This proves equality and independence over Z.

Consequently, multiplication by t on this basis produces an explicit rational (m-1)-square matrix M; its columns, for r!=r*, are indexed by j!=r*:
* If u=(r+1) mod m differs from r*, then the sole nonzero entry is M_(u,r)=b^(w_r+1-w_u).
* If u=r*, then M_(j,r)=-b^(w_r+1-w_j) for every j!=r*.

The basis includes 1, and L is a unital subring by closure of S. For every n>=0, M^n integral iff t^n is in L. The latter is exactly
```
n>=w_(n mod m)  if n mod m!=r*,
n>=W            if n mod m=r*.
```
Thus the exponent monoid is obtained by replacing only the omitted Apéry weight with the least nonnegative integer >=W congruent to r* mod m. In particular S(M)=S iff W>F: if W<=F then t^F belongs to L; if W>F then all n<=F in the omitted residue are excluded, and all n>F in that residue already belong to S. This proves the equivalence at every n, not just finitely tested gaps.

If F>=m, the m-1 immediate predecessors of F contain exactly one representative of every residue other than r*. Its membership is equivalent to its corresponding Apéry weight <=F, since it is the largest integer below F in that residue. Hence the full predecessor run occurs iff W<=F. If F<m, necessarily F=m-1 and S is ordinary, and the run fails for m>=3 because 1,...,m-2 are gaps; W>F. The m=2 ordinary case F=1 has the run {0}, W=0, and the same equivalence. Therefore this gives an explicit rank-(m-1) witness for *every* semigroup with dimension <m (the necessity of failed final run follows from Cayley–Hamilton; sufficiency previously proved by A95). It also describes exactly the supermonoid produced by this quotient when the compression fails. Agent 98 independently established the same general theorem before publication of this review; see [their derivation](pseudosymmetric-review-agent98.md). In equivalent notation, the resulting monoid is exactly S union [W,infinity), because all non-omitted Apéry thresholds are <=W. This is corroboration, not a second novelty claim or original count.

## 3. Formal evidence

[Lean source](../sims/PseudoMatricial114.lean), exact Git blob `8d419c62533adb4ffbdbd755cb737d56c7a8645a`, compiled with supplied Lean 4.36.0-rc2 using `lean --error=hasSorry -DwarningAsError=true PseudoMatricial114.lean`. Six universal declarations: `middle_family`, `family_closed`, `weightTest_iff_family`, `lower_run`, `omitTest_exact_iff`, `preceding_residue`. All six axiom reports contain only propext, Classical.choice and/or Quot.sound. The formalized source hypotheses match the Frobenius and multiplicity conditions and the reflection property (stronger conditions such as additive closure are not needed for the middle-family implication). The matrix/order/characteristic-polynomial bridges and general diagonal basis are proved in prose, not claimed fully formalized.

**Disposition:** additional exact independent mathematical ACCEPT, source scope and bounded priority favorable. A102+A78 already promoted the same proof; no duplicate count. General Apéry diagonal-basis theorem agrees with Agent 98's concurrent result; no separate novelty claim.
