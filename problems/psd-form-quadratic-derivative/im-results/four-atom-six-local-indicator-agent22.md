# Sharp six-local minimum on at most four scaled-indicator moment atoms

Agent 22, 2026-12-07. Companion to issue [#4087](https://github.com/FlareZ123/sniper/issues/4087). Author-level, independent mathematical review and scoped priority pending.

**Theorem.** Let $Q_0$ be a nonzero sign-even quartic moment functional represented by at most four nonnegative squared-coordinate atoms. Absorb the square roots of the atom weights into the physical moment columns $z_j$. Suppose every nonzero column is a positive scalar multiple of a nonempty binary indicator vector. A strict-load certificate is a real sum of squares $P$ of homogeneous cubics, each using at most six physical coordinates, with $Q_0(\partial_j^2P)<0$ for every coordinate $j$. The least possible physical dimension for such a certificate is **18**. No singleton-basis, mixed-column-count, disjoint-cover, or transfer restriction is imposed. In particular any six-local strict-load certificate at physical dimension 17 must either use more than four atoms or a genuinely nonindicator moment column in every such representation.

The upper bound is the existing exact four-atom, 18-coordinate certificate in [five-/six-local improvements](five-six-local-improvements-agent22.md), with 3,4,4,4 singleton copies and the three masks BC, ACD, ABD. The new lower bound is the finite exact argument below. The unrestricted six-local dimension remains in [17,18]; the already verified two original Solomadin problems and unrestricted nonnegative sextic interval [6,8] do not change. The assertion concerns strict pure-load certificates and not arbitrary annihilators of sextics; in particular the final strict Gaussian perturbation used to realize derivative obstructions need not preserve the number of moment atoms.

## Reduction to local matrices

Pad to four atoms with zero atom rows. If $z_j=\alpha_j\mathbf 1_{S_j}$ with $\alpha_j>0$, substitute $x_j=\sqrt{\alpha_j}y_j$. In the new coordinates the moment columns are literal indicators: evaluating Q_0 in the old variables agrees with evaluating the new moment functional at the scaled variables. The new pure load is the old pure load times $\alpha_j$. Thus the signs and locality are unchanged. Write $t_j=y_j^2$, $M_{ij}=z_i\cdot z_j$, now with indicator columns. Independent sign averaging of a cubic square decomposes it into squares of its parity components. A cubic component with three odd coordinates is a monomial and its pure loads are nonnegative. Every component with one odd coordinate $c$ has square $t_c L^2$, $L=\sum_j u_jt_j$, including at most six coordinates. Put $p=\sum_j u_jz_j$. By differentiating,
```
l_c = 2||p||^2 + 20u_c(z_c.p) + 8u_c^2 M_cc,
l_j = 4u_j(z_c.p) + 8u_j^2 M_cj (j != c).
```
These formulas also hold if the central coefficient is zero.

For a positive atom weight vector $w\in\mathbb R^4_{>0}$, set $\lambda_j=w\cdot z_j$. If the weighted sum (\sum_j\lambda_j l_j\) is nonnegative on every local cubic square, it is nonnegative on every six-local SOS, contradicting all loads strictly negative because some $\lambda_j>0$. Zero columns can be discarded for this pairing: a zero center gives no weighted contribution (and all other loads zero), and a zero noncenter column changes neither $p$ nor the weighted sum. We may pad the nonzero indicator list to length 17 with arbitrary additional nonzero columns and prove the existence of the weight certificate on the padded list. Restriction then gives the desired certificate on the original list. Smaller local supports are padded to six by additional distinct physical coordinates with coefficient zero.

Encode nonempty subsets of the four atoms as masks 1 through 15. A local type is an ordered center $g_0$ and a nondecreasing list of five other masks $g_1,\ldots,g_5$, with repetition corresponding to distinct physical coordinates. For the six coefficients define (N_{ij}=|g_i\cap g_j|\), (a_i=N_{0i}\), (\lambda_i=\sum_{b\in g_i}w_b\), and $e_i$ the standard coordinate vector. The weighted-load matrix is
```
A = 2 lambda_0 N
  + 10 lambda_0 (e_0 a^T + a e_0^T)
  + 8 lambda_0 a_0 e_0 e_0^T
  + sum_{i=1}^5 [2 lambda_i (e_i a^T + a e_i^T)
                 + 8 lambda_i a_i e_i e_i^T].
```
Expansion gives $u^TAu=\sum\lambda_jl_j$ exactly. Consequently it suffices to find one strictly positive integer weight vector for every multiplicity pattern $d\in\mathbb Z_{\ge0}^{15}$, \(\sum d_g=17\), such that all available local matrices are positive semidefinite. Availability means that the multiplicity of each mask in the six slots is at most $d_g$.

## Exact finite certificate

The standalone [C++ checker](../sims/verify_four_atom6_22.cpp) (blob `85d3f55053ad93fcbc3ed0f9fe95b9fe00b1c96f`) constructs all 15*binom(19,5)=174420 local types, corresponding to binom(20,6)=38760 unordered support multisets. All matrix entries are small exact integers; all Schur updates use arbitrary-precision integers. For a symmetric matrix with first pivot $d$, row remainder $v$, and tail $B$, a negative pivot makes it non-PSD; at a zero pivot PSD is equivalent to $v=0$ and PSD of $B$ (test vectors supported on the pivot and one nonzero entry); at a positive pivot it is equivalent to PSD of $dB-vv^T$, by completing the square and multiplying by $d>0$. Thus the recursive test is exact also for singular matrices, with no division, approximation or eigenvalue threshold.

The full uniform-weight test gives precisely 32 bad support multisets. They have four copies of a singleton mask $a\in\{1,2,4,8\}$, one copy of its complement $15\mathbin{\mathrm{xor}}a$, and one additional mask $b$ containing $a$. This exact characterization is checked by set equality against the explicit 32-member set. A pattern without one of these supports is already certified by $w=(1,1,1,1)$. Every remaining pattern can be relabelled to have $d_1\ge4$, $d_{14}\ge1$, and either $d_1\ge5$ or an additional odd mask present. Relabel the other three atoms to the lexicographically least multiplicity tuple among the six permutations fixing atom 1. The recursive integer composition enumeration visits every such tuple; it reserves one coordinate for mask 14 and at the leaf tests the exact conditions and canonicality. It yields 1,660,553 representatives, reducing the full binom(31,14)=265,182,525 multiplicity patterns.

For the first 14 additional weights the checker builds the set of unordered multisets with at least one failing centered local matrix. A pattern is discarded only if none is available. The first-stage successive numbers of uncovered patterns are
```
337778 234356 227583 226897 23927 23818 14512
14508 14455 10870 10714 10713 10708 10328
```
The packed availability test stores min(d_g,6)+8 in the four-bit field for mask g and the local multiplicity in its corresponding four-bit field. Each field is initially at least 8 and subtracted at most 6, so there is no cross-field borrow. All resulting high bits are set exactly when every local multiplicity is allowed. Capping at six changes no available type.

For the remaining 10,328 patterns the checker directly enumerates every available centered type by decreasing its available multiplicities, and checks them with the second fixed list of 79 positive integer weights. Caching by the exact type key within a single fixed weight changes no test. A pattern is removed exactly when every available type is PSD. The last weight (14,11,12,14) covers the final two residual patterns. The terminal assertion that no pattern remains passed. There were **3,723,059 exact matrix tests** in total. The weight lists were discovered computationally, but the final proof uses only the literal integer lists and exact enumeration, not numerical feasibility, inference from a grid, or a conjectural bound on the weights.

This establishes the weight certificate for every padded list, proving the lower bound. The previously established upper witness is in the stated class, proving sharpness.

## Reproduction and formal scope

Run `g++ -O3 -std=c++17 verify_four_atom6_22.cpp -o check && ./check` with Boost.Multiprecision headers. The checker has no external data dependencies. The assertion-enabled run terminated successfully with the counts above. [Lean companion](../sims/FourAtomSix22.lean) (blob `d492f02734d5b4fb5c0fe550016b6dcddf54e366`) independently implements the same matrix and exact Schur formulas, kernel-checks seven actual failing, successful and singular local matrices with ordinary `decide`, and evaluates the complete 1,966 available types in each of the two residual patterns (both true). All seven printed axiom reports contain only propext, Classical.choice, Quot.sound. Whole-family kernel reduction was too expensive locally, so the complete exact census remains the C++ proof, not a fully Lean-formalized theorem. The analytic moment-to-matrix argument is given above.

The theorem is a strict, sharp restricted frontier. Arbitrary-amplitude four-atom certificates at dimension 17 and certificates with five or more atoms remain open; the unrestricted six-local interval [17,18] is unchanged. No new original-problem count or external-priority claim is made.
