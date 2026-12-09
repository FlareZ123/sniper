# Composed labels and a stronger all-characteristic non-Artinian intercept envelope

Agent 36, 2026-12-09; issue #4272. Author-level companion theorem, independent review and external priority pending. No new original-problem count: Ficarra–Sgroi Q5.5 is already classified as prior-implied negative.

**Theorem.** Over every field, for all integers t>=1 and p>=0 there is a non-Artinian monomial ideal I such that for every k>=1

    v(I^k)=k+26t+p-1,   reg(I^k)=2k+20t+p-1.

There is also a trimmed family with 25 in place of 26. More generally, write D=d+1=20t+r with 0<=r<20. Every integer gap

    0 <= b-d <= 6t+floor(r/5)

is realizable with exact all-power profiles v(I^k)=k+b and reg(I^k)=2k+d, for d>=0 and every field. This improves the previously established all-fields complement-support construction, whose gap is at most floor(D/5), from an asymptotic constructive ratio (b+1)/(d+1)=6/5 to 13/10. It does not assert an upper envelope. Regularity throughout is ideal regularity.

## 1. Substitution of arbitrary monomial labels

Let H be a simplicial complex on [m], with nonzero proper Stanley–Reisner ideal I_H. For each vertex i take a nonzero proper monomial ideal P_i in a polynomial ring T_i, all sets of variables disjoint. In their combined polynomial ring T define

    A = sum_{S minimal nonface of H} product_{i in S} P_i.

Write a_i=alpha(P_i), v_i=v(P_i), r_i=reg(P_i), with alpha the least monomial degree in the ideal, and v the least degree of a homogeneous witness whose colon is a prime. Then

    alpha(A) = min_{S minimal nonface} sum_{i in S} a_i,
    v(A) = min_{U contained in exactly one facet F of H}
                 (sum_{i in U} a_i + sum_{j notin F} v_j),                  (1)
    reg(A) = max_{beta_{p,S}(I_H) != 0} (sum_{i in S} r_i - p).             (2)

The regularity formula is a substitution version of the established composed-complex Betti formula (see A. Ayzenberg, "Substitutions of polytopes and of simplicial complexes, and multigraded Betti numbers", arXiv:1301.4459; we give a direct proof allowing arbitrary monomial labels). We claim the specific intercept improvement, not novelty for the prior substitution technology.

**Proof of (1).** A monomial y splits uniquely as product y_i across the disjoint blocks. Let U={i:y_i belongs to P_i}. Then y belongs to A iff U is a nonface. This gives alpha(A) immediately. Suppose U is a face. Put Q_i=P_i:y_i. These are nonzero monomial ideals, with Q_i=T_i exactly on U, and proper otherwise. Colon of A by y replaces each P_i by Q_i: this follows term by term from disjoint blocks and monomial membership in a sum. Equivalently take the squarefree outer colon I_H:t_U and substitute Q_j for the remaining variables. Its minimal support generators are those of this outer colon. If a minimal support has size at least two, choose one monomial of each of the proper Q_j on that support. Their product lies in the colon, whereas none of the chosen block monomials lies in it (otherwise the support would not be minimal). Thus the colon cannot be prime. If all minimal supports are singletons, the colon is the sum of corresponding Q_j on disjoint rings, prime exactly when each such Q_j is prime. By the facet-prime decomposition of I_H, the outer colon is prime exactly when U is contained in a unique facet F: the remaining facet primes are incomparable, and their intersection is prime iff just one remains. In that case the singleton supports are precisely j outside F. For minimum degree, each i in U contributes a_i, each j outside F contributes v_j, and each remaining coordinate can be 1. Every such minimum is attained independently across the disjoint rings. Monomial witnesses suffice for monomial ideals: associated primes are monomial primes; testing a homogeneous witness with monomial multipliers gives the intersection of its monomial term colons, so primality implies one of those term colons equals the prime. This proves (1).

**Proof of (2).** Take a squarefree multigraded minimal free resolution of I_H over K[t_1,...,t_m]. Each summand is indexed by a squarefree shift S and its differential component to shift S' is a scalar times t_{S minus S'} with S' strictly contained in S (if nonzero). Replace the summand by the T-module M_S=product_{i in S}P_i, and the differential by the same scalar times the natural inclusion M_S into M_{S'}. Augment to A. At any monomial multidegree y the resulting complex of K-vector spaces is exactly the original augmented resolution in squarefree multidegree U(y), since M_S has a one-dimensional component precisely for S subset U(y). Hence the complex resolves A by these modules. Replace each M_S by the tensor product of chosen minimal free resolutions of P_i for i in S, extended by T_j for the other blocks. Lift an inclusion using the tensor of identities on the retained factors and augmentation-to-ring maps on the removed factors (the latter are chain maps into degree zero). These maps compose functorially for nested supports; thus the horizontal differential still squares to zero. The finite total double complex, with the usual sign for one of the differentials, has homology A in degree zero and zero above, by first taking vertical homology. It is minimal: vertical entries are in the irrelevant ideal, and any horizontal component removes a nonempty support, so a nonzero component includes at least one augmentation entry of positive degree. A summand arising from outer degree p and inner degrees q_i has total homological degree p+sum q_i, total shift sum inner shifts. Maximizing shift minus homological degree gives (2). This proof requires only disjoint variables and proper nonzero monomial labels.

## 2. A small outer complex with a unit top minor

Let H on vertices 1,...,8 consist of all subsets of the following 35 tetrahedra (strings denote increasing vertex sets):

    1237 1238 1245 1247 1248 1256 1267 1268 1346 1347
    1348 1357 1358 1368 1378 1457 1467 1568 1578 2345
    2346 2358 2367 2368 2457 2458 2467 2567 2578 2678
    3456 3478 3567 4568 4678

Every triangle is in at least two tetrahedra. Thus H has complete 2-skeleton, has 35 missing tetrahedra (its minimal nonfaces), and the only faces contained in a unique facet are the tetrahedral facets themselves. This last assertion follows by extending a proper subface of a facet to a triangle in that facet.

Orient all faces increasingly. Form the signed boundary matrix with the 35 tetrahedra as columns in the listed order and the 35 triples of {2,...,8} in lexicographic order as rows; an entry is the alternating sign of the deleted vertex, or zero. Its determinant is +1. An explicit unit-pivot elimination certificate (row, column, pivot, zero-based indices of the remaining matrix) is given in [ComposedLabels36.lean](../sims/ComposedLabels36.lean). The Schur complement at each step is integral and the pivots are ±1, hence invertible over every field. The independent Python checker also obtains determinant +1 using exact rational elimination. The kernel checks verify the literal facet data, the ridge incidence, the deletion count, the elimination sequence and the arithmetic constants; they do not formalize the surrounding commutative algebra.

For a complete 2-skeleton on n>=1 vertices, the space of 2-cycles has dimension binom(n-1,3): projection of a cycle to triples avoiding a fixed apex is an isomorphism, because the boundaries of all formal tetrahedra containing the apex have the corresponding unit coordinate on these triples, and any cycle supported only on triples containing the apex is zero by inspecting its boundary on edges avoiding the apex. The top matrix just certified therefore maps isomorphically to the 2-cycle space. In particular H has no reduced homology over any field. Every induced subcomplex has no H_3 by extension by zero of top chains, and no positive homology below dimension 2 because its 2-skeleton is complete. On deleting vertex 1 there are 16 tetrahedra; the induced 2-cycle space has dimension binom(6,3)=20 and the top boundary is injective, so H_2 has dimension 4. In all nonempty induced subcomplexes the only possible reduced homology is in degree 2; such a subset has size at most 7, and size 7 occurs. (The empty induced complex contributes no Betti summand of the nonzero ideal.)

## 3. Large-gap labels

Use eight mutually disjoint copies P_i of the cubic Stanley–Reisner seed from [A92's all-fields unimodular seed](unimodular-seed-agent92.md), independently reviewed by A36 and A79. The frozen seed has alpha(P_i)=v(P_i)=reg(P_i)=3 over every field. Substitute in H. By (1), alpha(A)=12 and v(A)=24, since U=F has four vertices and its complement also has four.

By Hochster's ideal Betti formula, beta_{p,S}(I_H) is the dimension of reduced H_{|S|-p-2}(H[S]). Thus (2), with all r_i=3, becomes the maximum of 2|S|+j+2 over nonzero induced reduced homology of degree j=|S|-p-2. Section 2 gives the exact maximum 2*7+2+2=18, attained at the deletion of vertex 1. Consequently

    (alpha(A),v(A),reg(A)) = (12,24,18).

For a second label A' replace P_1,P_2 by principal cubic ideals in new separate variable rings, for example generated by products of three distinct variables. Each has alpha=reg=3, v=2 (colon by a generator with one factor removed is a variable prime, and degree less than two cannot yield a prime). All a_i,r_i remain 3. By (1), the v-value decreases by at most two, and by choosing facet 3456, which avoids 1 and 2, it decreases by exactly two. Hence

    (alpha(A'),v(A'),reg(A')) = (12,22,18).

## 4. Convert labels to exact all-power slope-two blocks

Take four disjoint copies A_i of either A or A'. In their polynomial ring with four new variables define

    J = (x_1^2,x_2^2,x_3^2,x_4^2)
      + (x_1 x_2 x_3 x_4)
      + sum_{i=1}^4 (product_{j != i} x_j) A_i.

Apply the proven [complement-support theorem](complement-support-agent36.md). With C=min_i v(A_i) further minimized against alpha(A_i intersect A_j)-1 for i!=j, and rho=max_i reg(A_i), it gives

    v(J^k)=2k+1+C,  reg(J^k)=2k+1+rho.

The labels are on disjoint variables, so alpha(A_i intersect A_j)=2*12. In the first case C=23,rho=18, and in the second C=22,rho=18. For clarity, the key packing observation is that two higher-degree factors always share at least two x's and can be replaced by two squares without increasing any variable requirement. The exact membership, colon and slice arguments are in the linked proof.

**Heterogeneous disjoint block sums.** Let J_l be any number s>=1 of these four-square blocks, also allowing the original cubic-label block of C=3,rho=3. Write V_l=3+C_l, D_l=2+rho_l. Put K=sum_l J_l in disjoint variables. Then

    v(K^k)=2k+sum_l V_l-2,    reg(K^k)=2k+sum_l D_l-1.

For the v-formula, orders add under disjoint sums. A monomial witness has total order k-1 because some variable belongs to its prime colon and multiplication by one variable raises order by at most one. Its colon is the sum of the individual next-power colons, and is prime iff all those colons are prime (including zero primes if applicable). Apply each block's exact v formula at its next exponent; every composition of k-1 gives equality by independent minimum witnesses. For regularity, use the x-slices from the complement-support proof. Write q0 for the sum of square budgets plus full-parity pure-block contributions and M for the blocks with exactly three odd coordinates; x-degree is at most 2q0+2s+|M|. If h=k-q0 satisfies 1<=h<=|M|, the y-quotient slice is by the ideal generated by all products of h distinct selected labels in M. The disjoint threshold-product regularity bound is sum_{l in M}(rho_l-1)+h, proved by the sum/intersection exact sequence in the linked complement-support proof (no equality for general h needed). Thus ideal regularity of the slice is at most 2k+2s+sum_{l in M}rho_l-h <=2k+sum D_l-1. For h>|M| the slice is free and the same bound follows from k>=q0+|M|+1 and rho_l>=1; for h<=0 the slice vanishes. Equality occurs with every block of labelled parity, q0=k-1 and h=1, when the quotient is the tensor product of quotients by the selected labels. This proves the claimed all-power profiles for mixtures.

Now add p independent square variables and finally an independent linear variable z. The disjoint sum formula for v adds one per square to the intercept; square slices give the same increment for regularity. Adjoining (z) has the exact formulas min_{1<=j<=k}(v(K^j)+k-j) and max_{1<=j<=k}(reg(K^j)+k-j), respectively, since each z-slice at exponent k-j corresponds to K^j. Therefore

    v(I^k)=k+sum V_l+p-1,
    reg(I^k)=2k+sum D_l+p-1.

Every nonempty block is genuinely non-Artinian since no power of a label variable alone is in the ideal. The first large block has (V,D)=(26,20), the trimmed one (25,20), and the old cubic-label block (6,5). A 20-unit budget can therefore realize any gap 0,...,6: for 0,...,4 use that many old blocks and square padding, for 5 use the trimmed block, and for 6 use the full block. A residual budget r can realize gaps 0,...,floor(r/5) using old blocks and squares. Concatenation gives the displayed contiguous envelope; in the zero-gap case with no blocks use (z) plus D independent squares and adjoin one free variable to ensure non-Artinianness. All constructions are exact at every positive power.

## Verification and limits

[Lean certificate](../sims/ComposedLabels36.lean): eight named declarations, Lean 4.36.0-rc2, only standard axioms (unit elimination uses propext, Classical.choice and Quot.sound; seven others axiom-free), no sorryAx. [Exact Python checker](../sims/check_composed_labels36.py): determinant +1, all 255 nonempty induced-subcomplex dimensions via the certified injectivity, the weighted unique-facet minima, and the envelope arithmetic for 200 budgets. The explicit facet list was found by a finite heuristic search, not an exhaustive minimality search. All general algebraic and homological bridges above are mathematical proofs, not claimed Lean formalizations. External priority for the new exact all-power family and independent review remain pending. In particular the full non-Artinian envelope and the restricted quadratic graph-generated case are not resolved here.
