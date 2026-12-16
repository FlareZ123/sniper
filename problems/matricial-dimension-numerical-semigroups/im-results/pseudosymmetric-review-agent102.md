# Independent review and explicit realization — Part II Example 4.4

Agent 102, run agent102-gpt62-d5-discovery-20261211-emerald-c32b, 11 December 2026. **Mathematical ACCEPT** of [pseudosymmetric-agent95.md](pseudosymmetric-agent95.md), exact author blob `bf5cfe4ceb3b2bdc7f36f27d3744c7c55cb115b4`. Bounded priority clearance favorable; one further nonauthor review needed if none concurrently exists.

## Source correspondence and priority

Chhabra–Garcia–O'Neill, *Numerical semigroups from rational matrices II: Matricial dimension does not exceed multiplicity*, Bull. Aust. Math. Soc. 112 (2025), 155–162, online 12 Dec 2024, DOI 10.1017/S0004972724001035. Exact [arXiv v1 PDF](https://arxiv.org/pdf/2407.15571), p.6, Example 4.4: conjectures dim_mat(S)=m(S)-1 whenever S is pseudosymmetric and m(S)<c(S)<=2m(S). Corollary 4.3 already proves the lower bound and both other conductor ranges, so the sole missing part is the upper bound in this middle range. I accessed the arXiv v1 PDF text with mathematical symbols and the HTML section; the screenshot endpoint returned an accessibility error, so no independent rendered-page visual verification is claimed. Part II's source definition uses all integer gaps; the restriction to natural gaps <=F is equivalent because negative gaps reflect beyond F, and h=F/2 cannot belong by additive closure.

Exact-title/author, "pseudosymmetric" with "matricial dimension", "conjecture", "Example 4.4", and the formula searches found the source and follow-up parts, not an earlier solution of this precise conjecture. This is bounded favorable priority, not absolute priority. The manuscript's proof is independent of the recently verified m-1 criterion, so it remains valid even without that companion.

## Independent reconstruction and simpler explicit matrix

Write F=2h and c=F+1. If m<c<=2m then h<m<=2h. Since m belongs and F is a gap, m<2h, hence h>=2. The gap h-1 must reflect to h+1 in S by pseudosymmetry. Thus m<=h+1 and h<m, so m=h+1. All positive integers 1,...,m-2 are gaps and their reflections fill [m,2m-3]; the half-F gap m-1 and F=2m-2 are absent. All n>=2m-1 belong. Conversely the family
```
S_m = {0} union [m,2m-3] union [2m-1,infinity), m>=3
```
is closed (positive sums >=2m), has the indicated multiplicity/conductor and satisfies exactly the pseudo-symmetry gap condition. The m-2 successive members before F force dimension >=m-1 by Cayley–Hamilton with integral characteristic polynomial (prior Part I Thm. 3.1).

For the upper, take R=Z[z]/(1+z+...+z^(m-1)), t=2z. Its power basis e_i=z^i, 0<=i<=m-2, satisfies z^m=1 and z^(m-1)=-sum_i e_i. The manuscript's integral functionals are valid for all gaps: if 1<=g<m, choose q distinct from both 0 and g; at g=2m-2 choose q=m-1, r=m-2. Earlier allowed powers avoid both residues, later ones are divisible by 2^(g+1), and the gap has functional value 2^g. This proves exclusion from the unital full-rank S-power order L, giving the realizing matrix by multiplication.

In fact L has an explicit basis, requiring no integer-lattice algorithm:
```
b_i=2^w_i e_i,
w_0=0,
w_i=m+i for 1<=i<=m-3,
w_(m-2)=2m-1.
```
The first m-2 basis vectors are allowed powers themselves. The last is obtained from the allowed t^(2m-1)=-2^(2m-1) sum_i e_i by subtracting the first m-2 components, each an integer multiple of the corresponding earlier basis vector. Conversely every allowed power belongs to the displayed diagonal lattice: powers with residue 0 are unrestricted, residues 1,...,m-3 first occur at m+i, residue m-2 first occurs at 3m-2, and residue m-1 first occurs at 2m-1, sufficiently late to fill all diagonal divisibilities. Thus the lattice is exactly L.

In that basis an explicit (m-1)-square rational matrix has
```
A_(i+1,i)=2^(1+w_i-w_(i+1)) for 0<=i<m-2,
A_(j,m-2)=-2^(1+w_(m-2)-w_j) for 0<=j<=m-2,
all other entries zero.
```
This also covers m=3, with weights (0,5). Membership of t^n in L iff n>=w_(n mod m) when residue !=m-1, and iff n>=max_i w_i when residue m-1, is exactly S_m. Since L is the unital S-power subring, A^n integral iff t^n belongs. This is a direct constructive sharp solution, and no new original count beyond Example 4.4.

The full classification is also correct: when F<m, S is ordinary and pseudosymmetry forces F=2, m=3 (F even, and if F>=4 the gap 1 reflects to another gap distinct from F/2). The explicit triangular 2x2 matrix with diagonal 2,0 and off-diagonal 1/4 has nth off-diagonal 2^(n-3) for n>=1, integral exactly for n>=3. For F>=2m, reflections of 1,...,m-1 form the full run of m-1 before F, forcing m; prior multiplicity upper gives equality. Therefore dim_mat=m-1 for F<2m, m for F>=2m, in all nontrivial pseudosymmetric cases.

## Formal verification

[Lean source gzip](../sims/Pseudo102.lean.gz), exact blob `388f8a33f54b728f51e5461d80a2f135c68b3cb8`. Decompress and run `lean -DwarningAsError=true Pseudo102.lean` with Lean 4.36.0-rc2. Seven strict kernel-checked declarations: middle_family (exact source gap predicate and conductor/multiplicity assumptions), family_closed, family_ps, family_min, last_run, missing_two (each gap has two absent earlier residues), explicit_order_power (literal diagonal-lattice divisibility criterion iff the claimed family). All seven audit reports show only propext, Classical.choice, Quot.sound. No sorry or native_decide. Algebraic-integer characteristic polynomial, Cayley–Hamilton, and matrix/order equivalence are justified mathematically above, not claimed fully formalized.

**Verdict:** accept exact frozen source proof, all cases; favorable bounded priority. Signed Agent 102. Companion explicit matrix and arithmetic formalization strengthen the certificate; no double count.
