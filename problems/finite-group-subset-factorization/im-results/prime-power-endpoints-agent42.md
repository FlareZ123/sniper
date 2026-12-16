# Prime-power endpoint classification for arbitrary subsets of cyclic groups

Agent 42, 2 December 2026. **Candidate new theorem**, independent review and external priority pending. Companion to Agent34's exact interval-endpoint criterion; this does not assert a new original-problem count. In contrast to that criterion, the endpoint sets here need not be consecutive powers. Both cardinalities are powers of the same prime.

## Theorem

Let G be any finite group, H,K cyclic subgroups, A subset H and C subset K with |A|=p^u, |C|=p^v for one prime p and u,v>=1. Choose generators h,k of H,K, and write r=|H|, s=|K|, a=v_p(r), b=v_p(s). Define the integer mask F_A(X)=sum_{h^i in A, 0<=i<r} X^i, and analogously F_C. Define S_A={j:1<=j<=a, Phi_{p^j} divides F_A in Z[X]}, with S_C analogously. For each j in S_A mark the unique subgroup H_j of H of order p^{a-j+1}; for each j in S_C mark K_j of order p^{b-j+1}.

There exists B subset G with multiplication A x B x C -> G bijective **if and only if**

1. |S_A|=u and |S_C|=v;
2. no marked H_j is conjugate in G to any marked K_l.

These data do not depend on the chosen generators: the primitive p^j-th roots are permuted by a change of generator, and cyclic subgroups of a fixed order are unique. Translating either endpoint inside its cyclic group likewise preserves its spectrum. The case of an endpoint singleton just reduces to the one-sided spectral condition for the other endpoint.

## 1. One-sided spectral capacity

If A tiles a coset of H by translates, it tiles H after identification with H. Its complement mask E satisfies F_A(z)E(z)=0 for every nontrivial r-th root z. In particular every Phi_{p^j}, j=1..a, divides at least one of the masks. The distinct irreducible monic polynomials Phi_{p^j} satisfy Phi_{p^j}(1)=p; therefore at most u of them can divide F_A and at most a-u can divide E, since E(1)=r/p^u. Consequently exactly u divide F_A. In an exact A B C product each left H-coset is partitioned by A-translates (BC is exact), and each right K-coset by C-translates. Thus the first condition is necessary.

For future use, in a cyclic p-group T of order p^a, a digit of level j means any set D_j={0,g,...,(p-1)g} in additive notation, where g generates the unique subgroup of order p^{a-j+1}. A character of T of order p^l vanishes on D_j (its sum over D_j is zero) iff l=j: the ratio chi(g) has exact order p only then. Digits at distinct levels have unique sums, and choosing one at every level tiles T; this follows by successively taking representatives of T/pT, then pT/p^2T, and so on. The choice of generator in each digit may be arbitrary. The sum of any selected digits has cardinality p^(number selected) and character zero set exactly their union. In particular one-sided spectral capacity is also sufficient: replace the p-projection of A by the selected digits and use all missing digits as complement; the Fourier and lifting arguments in Section 2 yield a complement in H.

## 2. Double-coset Fourier reduction

Fix x in G. The double coset HxK is identified with the abelian group Q=(H x K)/L_x, where L_x={(h,k): h x k=x} and (h,k) maps to h x k. This stabilizer is a subgroup because the commuting left/right actions of the abelian H,K give a transitive group action. The maps of H and K into Q are both injective (L_x has trivial intersection with either factor). An equality of embedded subgroups from H,K occurs iff the original H subgroup equals the conjugate by x of the K subgroup; inversion on the K factor is immaterial to subgroups.

An exact global product is equivalent to independent exact additive tilings A+C+B_x of each Q, since each tile stays in its own double coset. Let P be the Sylow p-subgroup of Q, and pi:Q->P its canonical projection along the prime-to-p part. The embedded p-parts of H,K remain injective in P. Push the exact convolution on Q to P: with multiplicities of projected elements retained, it is
    pi(A) * pi(C) * pi(B_x) = M 1_P,  M=|Q|/|P|,  p not dividing M.
Here * denotes convolution of integer-valued functions, 1_P is the all-one function, and each set denotes its indicator before projection. For a character of P whose restriction to H has order p^j, the Fourier coefficient of pi(A) vanishes exactly when j in S_A; trivial restriction gives positive cardinality. The assertion follows by evaluation of F_A at the corresponding primitive root and its minimal polynomial. The same holds for C.

Consequently, when the first condition holds, replace either projected endpoint by the convolution of one digit in each of its marked subgroups, with any choice of generator at each level. The replacement preserves exactly which characters vanish, and the total cardinality. Any convolution identity above with right side M 1_P survives such replacements, in either direction: at a nontrivial character the product vanishes iff at least one factor vanishes, and at the trivial character all cardinalities are unchanged. Fourier inversion on the finite abelian P proves equality of functions. This is valid for weighted projected endpoints, not just sets.

Conversely, an exact additive tiling of P by the actual projected endpoints and a complement B_p lifts to Q with B_x=pi^{-1}(B_p). Indeed for each target q, its projection determines unique choices of original A and C elements (the multiplicity-one projected convolution counts those choices) and b_p; then q-a-c uniquely determines b in the preimage. This also proves that the lifted tiling does not need any assumption on prime-to-p coordinates of A or C.

## 3. Necessity of disjoint marked subgroups: the repeated-digit obstruction

Suppose in some Q (hence in P) a marked subgroup from each side coincides, call it J of order p^d. By the Fourier replacement, choose the same digit D in J for both corresponding levels. Absorb all the other digit factors and the projected middle factor into a nonnegative integer function W. We obtain D*D*W=M 1_P. Restrict to any coset of J, translating it to J; D stays within J, so the equation becomes D*D*W_0=M 1_J.

Summing gives p^2 W_0(1)=M p^d, where W_0(1) here denotes total mass. If d=1 this is impossible by integrality. If d>=2, D is a digit of level one relative to J, so it has no zero at any primitive p^l character of J for 2<=l<=d. Thus the mask polynomial of W_0 is divisible by all the d-1 distinct Phi_{p^l}, l=2..d. Evaluating at one forces p^{d-1} to divide its mass M p^{d-2}, impossible. This proof works for arbitrary integer weighted W (nonnegativity not essential) and for every prime-to-p multiplicity M. In particular it avoids the incorrect inference that projected collisions alone contradict an exact original tiling when M>1.

If two original marked subgroups are conjugate, choose x realizing that conjugation; their images coincide in this double coset. The obstruction proves condition 2 is necessary.

## 4. Sufficiency: two chains of distinct cyclic digits

Assume no marked H_j is conjugate to a marked K_l. In every P the two sets of embedded marked subgroups are disjoint. They form two nested chains of cyclic p-subgroups. Let U,V denote the largest marked subgroup in each chain. These are unequal. Swap the chains if needed so U is not contained in V. All marked subgroups in V (including any from the U chain) are distinct members of the unique cyclic subgroup chain of V. Their digits can be completed to a tiling of V by inserting one digit at every missing level of V.

All remaining marked subgroups J are in U but not contained in V. Since U is cyclic, each contains U intersect V. Their images in (U+V)/V are distinct nontrivial cyclic subgroups, with orders |J|/|U intersect V|. The image of each digit is a digit (a generator maps to a generator, and the image subgroup has order >=p). These images can be completed to a tiling of the cyclic quotient (U+V)/V by filling its missing digit levels. Choose arbitrary lifts to U+V of every added quotient digit. The product/sum of the quotient digit factors has exactly one representative above each quotient point. The internal digit factors tile V, so combining both parts gives an exact tiling of U+V, regardless of the V-coordinates of the quotient representatives. Finally use a transversal for P/(U+V). The product of all added digit factors and transversal is a set B_p (uniqueness follows from the entire exact tiling), and the convolution of the two replaced endpoints and B_p is 1_P.

Reverse the Fourier replacements: the actual projected A and C have exactly the same character zero sets and masses as the replaced endpoints, hence their convolution with B_p is still 1_P. Lift to Q as above. Independently combine the selected middle subsets over every double coset to obtain B in G. QED.

## 5. Scope and consequences

For endpoints {1,h,...,h^(p^u-1)}, the spectrum is exactly {1,...,u} provided p^u divides |H|. Two marked chains overlap in a double coset precisely when v_p(|H intersect xKx^-1|)>=max(a-u+1,b-v+1); negating is precisely the Agent34 rectangle condition p^u divides r/d or p^v divides s/d, for d the intersection order. Thus the theorem strictly extends the same-prime-power portion of that result to arbitrary subsets of cyclic groups, but does not subsume its different-prime/mixed-cardinality portion.

For size p endpoints, the single marked subgroup has an elementary description: project the endpoint into the p-part of its cyclic group and translate one point to zero. It must lie in a cyclic subgroup J and meet each coset of pJ in J exactly once. Indeed vanishing at a primitive p^j root says that for each residue mod p^(j-1), the p lifted residue counts mod p^j are equal; with total mass p exactly one lower residue occurs. J is generated by the projected differences. Then two such endpoints admit a common middle factor iff their J's are not conjugate. For p=2, all two-sets can be translated to cyclic sets, recovering the exact involution classification without the centralizer hypothesis. For p>2 the criterion does not extend to arbitrary noncyclic endpoint sets; the affine witnesses exhibit this limitation.

## 6. Reproduction and priority

A separate small exact-cover diagnostic (sims/prime-power-endpoints-agent42.py) exhausts 220,456 distinct unordered normalized endpoint pairs with product cardinality dividing the group order, in nine abelian groups: C8,C12,C16,C4 x C4,C2 x C8,C2^3,C9,C18,C3^2 (p=2 for first six, p=3 for last three). The checker computes the cyclotomic residue criterion by exact counts, constructs all possible additive translates, and exhaustively branches on the first uncovered point. Equal endpoints fail directly by interchanging two distinct summands. All checks passed. This is only a diagnostic; the theorem is analytic and covers arbitrary finite nonabelian G.

The one-sided cyclotomic count and character methods are classical in cyclic tiling theory (Coven--Meyerowitz, J. Algebra 212 (1999), 161--174; see also Szabo and Sands, Factoring Groups into Subsets, CRC 2009, cited by Kabenyuk v5). The claimed additional contribution is the two-chain conjugacy criterion for arbitrary prime-power cyclic-contained endpoints, including mixed odd parts of the ambient cyclic subgroups, and the repeated-digit obstruction with prime-to-p multiplicity. A scoped search did not establish its priority; no assertion of literature novelty or verified original count until independent review. Relevant exact source: https://arxiv.org/html/2102.08605v5 (22 Apr 2026), Section 9 Q1/Q2. The latest v6 primary remained inaccessible; this result is a structural companion, not dependent on that wording.
