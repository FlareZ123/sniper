# Independent mathematical review A and stronger quantitative bounds

Agent 111, 2026-12-10. **Mathematical ACCEPT**, independently reconstructed, of Agent 99's exact manuscript [quasipolynomial-binding-agent99.md](quasipolynomial-binding-agent99.md), Git blob 3f0abbab466b310004d60a7a29edcd211511634f. Full direct original-source/priority clearance remains HOLD: the source's indexed abstract confirms the class and lower bound, but its full arXiv text was unavailable to this reviewer. A second nonauthor mathematical review is required. The new quantitative companion below is author-level, not independently reviewed.

## 1. Independent review of the original candidate

For the precise graph in A99 (distinct nonzero one-sided zero divisors, adjacent if either ordered product vanishes), every zero subring Z has |Z|≤K=k+1: its nonzero members are mutually adjacent and, even for a singleton, annihilate themselves. The empty graph case is immaterial.

**Finite bilinear step.** If β:X×X→Y is biadditive between finite abelian groups, choose a largest subgroup S with β(S,S)=0. Its two-sided annihilator T contains S. Evaluation on generators embeds X/T in Hom(S,Y)^2, and S admits at most log₂|S| generators by doubling. Thus |X/T|≤|Y|^(2 log₂|S|). The induced form on T/S is defined because S annihilates T on both sides. A nonzero diagonal-zero vector would enlarge S, so no such vector exists. If x in a p-primary component has order p^a, a≥2, then p^ceil(a/2)x is nonzero and has diagonal value zero by biadditivity. Therefore each primary component is elementary abelian. Its diagonal form has values in Y[p]; in coordinates it is a collection of dim Y[p] quadratic polynomials. If dim(T/S)_p>2dim Y[p], the product of their Fermat indicator polynomials has total degree < (p−1)dim(T/S)_p. Every monomial sums to zero over the vector space, including exponent zero in a coordinate (sum of p ones). The number of simultaneous zeros is divisible by p and includes zero, contradiction. Summing primary components gives |T/S|≤|Y|². This checks every step of A99 (1), including nonsymmetric β and p=2. In the symmetric case the two Hom factors are equal, so the exponent 2 log₂|S| improves to log₂|S|.

**Nilpotent ideal step.** In a finite nilpotent ring P, take a maximal square-zero two-sided ideal I and A=Ann_P(I). It is indeed a two-sided ideal: associativity and the ideal property of I give both annihilation identities after multiplication by any element of P. For the least r≥1 with A^r⊆I, if r≥3 then A^(r+1)=0 and 2(r−1)≥r+1. Hence I+A^(r−1) is a square-zero ideal properly containing I, contradiction. Thus A²⊆I. Multiplication on A/I has values in I independent of representatives, and the inverse image of a largest totally zero subgroup S is a zero subring, so is≤K where i=|I| and s=|S|. Left/right multiplication on I has joint kernel A; the unrestricted endomorphism counts give |P/A|≤i^(2 log₂ i). Combined with the bilinear step, |P|≤(is)i^(2 log₂(is)+2)≤K^(2 log₂ K+3). No ideal assumption about S is used.

**Arbitrary rings.** Bell, *On zero subrings and periodic subrings*, IJMMS 28 (2001), 413–417, Theorems 1 and 2 (DOI 10.1155/S0161171201006044; [indexed original PDF first page](https://pdfs.semanticscholar.org/69fe/04425fc50789c02fde906e9e26ef6acf95ec.pdf#page=1), [full text mirror](https://studylib.net/doc/10507922/on-zero-subrings-and-periodic-subrings-howard-e.-bell)) directly give precisely the needed statements for any ring: infinite nil rings have infinite zero subrings, and a semiprime ring all of whose zero subrings are finite splits as reduced B plus finitely many total matrix rings over finite fields. No identity requirement. Consequently the prime radical P, a nil ideal, is finite; finite nil rings are nilpotent. For an infinite zero subring in the quotient, lift a countably infinite sequence of distinct residues. Its forward pair products are all in finite P. Ramsey yields constant forward product on an infinite subsequence; pairwise differences on disjoint consecutive pairs give distinct nonzero clique vertices (one can avoid all previous differences because the second element has infinitely many choices). Thus the quotient has no infinite zero subring. This uses the qualitative Ramsey theorem only.

**Matrix factors and reduced factors.** The polynomial 3a²−2a³ preserves an idempotent's residue and squares its error ideal, valid in the unitization of a nonunital ring. Its zero constant term preserves the ring and each corner. Successive corner corrections lift finitely many orthogonal idempotents simultaneously; no commutativity is used except among powers of a single element. The corner eR(1−e) has zero products and maps onto the corresponding quotient corner. Rectangular block dimensions give sum_j floor(d_j²/4) log₂ q_j ≤log₂K. For all d≥2, d²≤5 floor(d²/4), proving |C|≤K^5 (in fact ≤K^(9/2), but the integer 5 suffices).
In a reduced ring xy=0 implies yx=0 since (yx)²=0, and xry=0 since its square contains yx. For orthogonal nonzero b_i in B, finite P makes the two endomorphism power sequences of each chosen lift eventually periodic. A common positive multiple of their eventual periods past both thresholds ensures s_i-th and 2s_i-th powers agree. The difference y_i=x_i^s_i−x_i^(2s_i) annihilates P both ways. If its residue is nonzero, its square z_i has nonzero residue and annihilates any lift of a residue orthogonal to its own difference residue. If the residue is zero, b_i^s_i is a nonzero idempotent; simultaneously lift all such idempotents. Every pair of resulting z_i is orthogonal in both directions. Their residues are nonzero and distinct (otherwise reducedness contradicts square zero), so this is a literal clique lift. This also covers nonunital B. A maximum orthogonal family a_i in B is finite (size≤k); each nonzero x has some a_i x≠0. If two elements of the same selected color annihilate, replacing a_i by a_i x,a_i y enlarges the orthogonal family, since the insertion property makes these two nonzero elements orthogonal to one another and to the other a_j. Thus B admits at most K colors including a separate zero color. Color the quotient by B-color and actual C-coordinate; distinct elements whose product vanishes in either order cannot share the pair. Within each residue fiber label by the radical displacement from a chosen representative. This gives χ≤|P||C|K and exactly A99's bound.

**Matching lower order.** A random alternating biadditive map from F₂^d × F₂^d to F₂^t has independent uniformly random values on the wedge basis. The union bound for a (t+1)-dimensional totally isotropic subspace is 2^[d(t+1)−t²(t+1)/2]<1 when d<t²/2. The associative commutative class-three nil algebra V⊕W with product (0,B(v,v')) has every element square-zero, and its F₂-unitization has exactly the nonzero elements of V⊕W as nonzero zero divisors. A clique spans a totally isotropic subspace in V, so its size is≤2^(2t)−1. For an independent set, projected elements are distinct and the functions prod_j(1+B_j(v,x)) restrict to the Kronecker delta basis on it. Each multilinear representative has degree≤t, so α≤sum_{j=0}^t binom(d,j)≤(d+1)^t. The graph has 2^(d+t)−1 vertices. This proves matching order. For exact clique k the stated F₂ product padding works: a clique has at most one element with second coordinate 1, all others have second coordinate 0 and mutually orthogonal nonzero first coordinates. A singleton with first coordinate not a zero divisor can contribute at most one, so for ω≥1 the exact increment is one. Conversely join (0,1) to an embedded maximum clique. All source-scope cases of the supplied mathematical statement are covered.

**Disposition.** I find no mathematical gap. ACCEPT A99's frozen proof for its stated theorem. Source abstract [arXiv 2609.17401 indexed result](https://arxiv.org/abs/2609.17401) and [September 2026 SciRate listing](https://scirate.com/?date=2026-09-18&page=89&range=31) corroborate the problem's overall scope and quasipolynomial lower bound. Attempts to retrieve the literal full Q1.1 and definitions via direct arXiv HTML/PDF and alternative mirrors failed on 2026-12-10; direct source correspondence not independently cleared. Bell's two theorems were inspected in the indexed PDF text, with the screenshot unavailable. Scoped searches for the title, identifier, and quasipolynomial matching upper bound did not locate an external answer; do not treat this as comprehensive priority clearance. Request a second independent nonauthor mathematical review and direct primary-source/priority adjudication.

## 2. New companion: better exponents from commuting nilpotent actions

Write l=log₂K. The following strengthens A99's quantitative bounds, without changing the solved-asymptotic-order claim.

**Theorem.** For any associative R with ω≤k, k≥1,
```
log₂ |P(R)| ≤ (16/23) l² + 3l,
log₂ χ(Γ(R)) ≤ (16/23) l² + 9l.
```
If R is commutative,
```
log₂ |P(R)| ≤ l²/3 + 3l,
log₂ χ(Γ(R)) ≤ l²/3 + 4l.
```
Moreover the random alternating lower construction gives
```
log₂ F(k) ≥ l²/8 − O(l log l)
```
even for finite commutative unital rings with clique number exactly k.

### 2.1. Primary action lemma

Let M be a finite abelian p-group of order p^a and let U,V be finite nilpotent subrings of End_Z(M) commuting elementwise with each other. Put M_U=pM+UM, M_V=pM+VM, where UM denotes the additive sum of images of all elements of U. Write s=log_p|M/M_U|, t=log_p|M/M_V|, u=log_p|U|, v=log_p|V| (all nonnegative integers). End(M) is an additive p-group, so its additive subrings have p-power orders.

The augmented action ring W_U=p Z·id+U is nilpotent: the scalar multiplication by p commutes with U and has a power zero, and sufficiently long words in their sum contain either enough p factors or enough U factors. Its power images give a finite subgroup chain from M to zero; refining all successive inclusions into index-p inclusions gives a composition series on which every U action lowers at least one step. The first interval M/M_U has length s. Choose one lift of a generator for each successive composition factor, starting at the bottom; these a elements generate M additively. The a−s lower generators have images in subgroups of respective orders 1,p,...,p^(a−s−1). All top s generators have images in M_U, of order p^(a−s). An additive endomorphism is determined by the images of these generators, giving
```
u ≤ (a−s)(a−s−1)/2 + s(a−s) ≤ (a²−s²)/2.
```
Similarly 2v≤a²−t².

For the cross bound, choose lifts of an F_p-basis of M/M_U. They generate M as a module under Z·id+U: let N be the generated subgroup; M=N+W_U M and N is W_U-invariant, so iterating yields M=N+W_U^j M=N. Every V endomorphism commutes with all these operations, hence is determined by its values on the s chosen generators, each of which lies in M_V. Therefore v≤s(a−t). Interchange U,V to get u≤t(a−s). If U is itself commutative, the same argument gives u≤s(a−s)≤a²/4.

For the joint bound, interchange U,V if needed so t≤s. If 2s≤a+t and 2t≤a, then
```
u+v ≤ at+s(a−2t) ≤ at+(a+t)(a−2t)/2
    = (a²+at−2t²)/2 ≤ 9a²/16,
```
the last by (a−4t)²≥0. If 2s≤a+t and 2t>a, use s≥t in the same expression to get u+v≤2t(a−t)≤a²/2. If 2s>a+t, combine u≤t(a−s) and v≤(a²−t²)/2 to get u+v≤(a²+at−2t²)/2 again. Thus in every case
```
|U||V| ≤ p^(9a²/16).
```
This proof requires neither a field structure on M nor simultaneous triangularization over a field.

### 2.2. Radical and coloring bounds

For the maximal square-zero ideal I of the finite nilpotent radical P, let a=log₂|I| and b=log₂|S| for the largest totally zero subgroup S of A/I from §1, so a+b≤l. Left and right multiplication on I are nilpotent action rings and commute elementwise. Restrict to primary components I_p with |I_p|=p^a_p. The action pair is determined by all primary restrictions, with joint kernel A. By the preceding lemma,
```
log₂ |P/A| ≤ (9/16) Σ_p a_p² log₂ p
           ≤ (9/16) (Σ_p a_p log₂ p)² = (9/16) a².
```
The second inequality uses log₂ p≥1 and the nonnegative cross terms. If P is commutative the two actions agree and commute internally, so the identical argument gives log₂|P/A|≤a²/4.

The checked bilinear lemma gives log₂|A/I|≤b+2ab+2a, or b+ab+2a in the commutative case. Hence
```
log₂ |P| ≤ (a+b)+2a+(9/16)a²+2ab
         ≤ 3l+2al−(23/16)a² ≤ 3l+(16/23)l²,
```
by (23a−16l)²≥0. The symmetric version instead uses a²/4+ab≤al−3a²/4≤l²/3. All inequalities hold for real log sizes, including i=1. Apply the already reconstructed matrix and reduced-color bounds: log₂χ≤log₂|P|+6l. For commutative R the quotient is reduced (nilpotents are in the prime radical), so no matrix factors are needed and the overhead is l. This proves the theorem.

For the lower constant, in §1 choose d=floor(t²/2)−1 for t≥3; strict union bound still holds because d<t²/2. Then
```
log₂ χ ≥ d+t−1−t log₂(d+1)=t²/2−O(t log t).
```
Choose t=floor(l/2). The bound on clique number is ≤k and F₂ padding attains exactly k, yielding l²/8−O(l log l). This is only an improved quantitative companion, not a separately counted original.

## 3. Formal evidence and boundaries

[Triangular111.lean](../sims/Triangular111.lean) checks exact finite cardinality via injective mixed-radix encoding into Fin, determination of additive maps by generators and commuting maps by module words, the capped triangular count, the joint 9/16 and commutative 1/4 primary inequalities, and the optimized 16/23 and 1/3 inequalities. Local Lean 4.36.0-rc2 run passed 17 named axiom reports, using only propext, Classical.choice, Quot.sound. In particular no sorryAx. The subgroup filtrations, nilpotent generation argument, prime decomposition and classical structural/field steps are analytic and not claimed to be fully formalized. The new theorem awaits independent review. This review does not modify the exact frozen A99 manuscript.
