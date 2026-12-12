# Cubic-only full-span double-row terminal theorem

Agent 32, 2026-12-12 UTC, issue #4309. **Author-level alternative terminal proof, conditional only on the A77 full-span two-/three-double singleton census and rank-free endpoint domains.** All 522 cases are excluded with raw endpoint pair sumsets, centered cubic interpolation, common factor/covariance identities and iterative residual replacement closure. This supersedes the dependence of A32's earlier [terminal proof](terminal-factorization-agent32.md) on 61-class quartic deletion domains and literal joint-quartic interpolation. No forbidden-subsum pruning, global subset-sum search, full-cubic-rank assumption, or all-compression rank theorem is used. It is not a new original solution or a second independent review of the upstream census.

## 1. Necessary data and factorization test

Use the setup and centered-difference identity in the [first A32 terminal proof](terminal-factorization-agent32.md), sections 1–2: V=F5^4, R=F5[X_1,...,X_4]/(X_i^5), alpha=(4,4,4,4), 13 ordinary pairs, singleton tuple y, total pair sum S=-sum y. Write P=prod L_a in R_13, M=sum L_a^2 in R_2. For the centered coefficient polynomial Q=Q_3+Q_1,

    P_(alpha-beta)=beta! [z^beta] Q_3, |beta|=3,
    [z_j] Q_1=4 [X^(alpha-e_j)] P M.

The 24 cubic/linear coefficients are constrained by all 256 binary-zero masks. The quotient-profile solver uses the exact factor/covariance relations and all root-realizable lift coefficient prefixes, plus the total S; it does not use a subset-sum test. Its new optional final argument sets the maximum number of projected groups tested. The default 10 and the first proof's behavior are unchanged.

[A77](double-radical-review-agent77.md) independently reconstructed the complete 522-orbit singleton census (31 three-double, 134 two-double with rank-three union, 357 rank-four union) and computed each rank-free puncture domain D_g. Every actual label of type g is in D_g: selecting that position as singleton and arbitrarily re-pairing the remaining positions gives another valid compression, and the 128 binary-zero masks avoiding g give the punctured coefficient equations, independent of the replacement label. Oddness about the new center supplies the complementary 128 equations. No rank or double-row requirement is imposed on the replaced tuple in this puncture argument.

For this stronger proof the initial typed alphabet is exactly

    A_g=(D_g+D_g) minus {0}.

The omitted zero is impossible for a within-type pair in a length-38 atom. No other pair-sum filter is used, in particular none involving the forbidden set F, S or S-F. The F column in the data is unused metadata. The 522 raw alphabets have up to 624 nonzero values, including four complete alphabets. The initial factorization run on the 432 cases with at most eight projected groups excludes them all: 30,408 profiles, 1,248,006 term vectors, 9,220 span-passing profiles, 16,504 profile-target pairs and 314,919/104/10/0 successive slice-prefix counts.

## 2. Iterative residual replacement closure

Let C be any retained subset of the complete singleton orbit census, after some orbits have already been excluded by rigorous necessary tests. If an actual label b replaces y_g, and the resulting singleton tuple still has full span and at least two double rows, its orbit must belong to C. Otherwise it is a member of the complete census already excluded. Retain every replacement with lower singleton span or fewer than two doubles, without any further assumption. Replace each D_g by the surviving labels and intersect A_g with its new same-type sumset. This is safe even if a pair alphabet is used from an earlier round: both constraints are necessary. The singleton label itself is always retained.

The [new closure program](../sims/terminal-factor32/ClosureIter32.cpp) accepts an arbitrary residual-id file and outputs both narrowed endpoint and pair domains. Its orbit key is the complete 576 binary support automorphisms followed by greedy GL4(5) basis normalization, as proved in section 3 of the first A32 proof. A residual key need not be distinct: retaining duplicate keys can only weaken exclusion. After each reduction all the removed orbits are justified by completed exact factorization runs. The sets R2, R3, R4, R5 below are deliberately fixed, not selected by a replay timeout; every case removed in the replay is completely evaluated. The initial R1 is the 90 ids skipped by the eight-group limit.

| stage | input cases | excluded | retained |
|---|---:|---:|---:|
| raw factorization | 522 | 432 | 90 |
| R1 closure + factorization | 90 | 64 | 26 |
| R2 closure + factorization | 26 | 14 | 12 |
| R3 closure + factorization | 12 | 3 | 9 |
| R4 closure + common factor test + factorization | 9 | 5 | 4 |
| R5 closure + factorization | 4 | 4 | 0 |

Zero-based ids in the frozen A77 order:

    R2 = 1 8 9 15 31 34 77 80 81 82 83 84 85 86 122 131 133 137 141 165 169 185 198 210 310 312
    R3 = 9 15 31 77 81 82 83 84 85 86 131 133
    R4 = 31 77 81 82 83 84 85 86 131
    R5 = 31 77 81 131

In the first four stages 513 orbits are excluded using **only raw puncture alphabets and cubic factorization**, with no local split-polynomial constraints whatsoever. Four of the nine remaining cases have a type whose endpoint domain contains 501 labels; their union alphabet is still all 624 nonzero values. The following cubic-only common-product test removes this degeneracy.

## 3. Common factor and covariance across three singleton choices

Fix a type g with current singleton y=y_g and two other actual positions u,w paired together. They are distinct positions, but their labels may coincide. Keep the other twelve ordinary pairs fixed. Let

    F = product of the other twelve L_b in R_12,
    G = F sum of the other twelve L_b^2 in R_14.

There are three valid compressions with respectively singleton and pair sum

    (y, u+w), (u, y+w), (w, y+u).

For each choice (c,a), the top product P_c=F L_a and covariance product P_c M_c=G L_a+F L_a^3, since M_c=sum_other L_b^2+L_a^2. The centered cubic equations of section 1 therefore require

    P_c=F L_a,
    [z_j] (Q_c)_1 = 4 [X^(alpha-e_j)] (G L_a + F L_a^3).

The degree-3 coefficients of Q_c are also linear in F, by the complementary-monomial identity. Hence for a prescribed triple of labels (y,u,w) the entire test is a **linear system with 35+10=45 unknowns**, the coefficients of F and G. No division by a linear form, nonsingular tensor assumption, or factorization of F is needed. We deliberately allow independent arbitrary F and G: the true products satisfy these linear equations, so inconsistency is a valid exclusion. The test only uses the three centered cubics, not a coefficient function of the deleted product, 61 avoiding classes or any quartic interpolation. It can equivalently be viewed as an algebraic common deleted-factor condition, but its proof does not depend on a quartic-deletion theorem.

For the original singleton y use all 256 mask equations. For the alternate choice c use the 128 masks avoiding g, with v_E=(sum singleton labels)/2-sum_E labels and right-hand side 1 at the empty mask and 0 otherwise; complement and oddness give the full moment equations. Let m run over degree-13 monomials of R. The coefficient F L_a at m multiplies z^(alpha-m)/(alpha-m)! in Q_3. The code precomputes this evaluation map on all 625 points and the 24x45 coefficient transformation for each a. For the linear coefficients the F term uses the ordinary multinomial coefficients of L_a^3, and the G term uses L_a. All coefficients are reduced modulo 5. The 35,20,10 monomial counts for R_12,R_13,R_14 are asserted. Each system is compressed by exact unit-pivot row elimination, and transformed into a common 45-variable system by the displayed maps. A pair sum zero in any of the three compressions is impossible. Otherwise no further filter is imposed. Bitplanes store the nonzero F5 coefficients; row addition is literal mod-5 addition of the coefficients, including the augmented column, and pivot normalization uses the inverse of a nonzero residue.

[Swap32.cpp](../sims/terminal-factor32/Swap32.cpp) tests every unordered endpoint split of every retained typed pair sum in R4. It retains a pair/type entry exactly when some split passes all three common-product cubic systems. It also retains only endpoints occurring in at least one passing split, plus the current singleton: every nonsingleton actual position belongs to a pair, and all its actual splits must satisfy the test. This second narrowing is used by the final replacement closure. No genuine atom can be lost by either operation.

| case | alphabet before | after | unordered split systems tested | pass |
|---:|---:|---:|---:|---:|
| 31 | 624 | 26 | 125624 | 138 |
| 77 | 624 | 32 | 125678 | 170 |
| 81 | 624 | 32 | 125679 | 170 |
| 82 | 54 | 30 | 178 | 152 |
| 83 | 54 | 30 | 178 | 152 |
| 84 | 54 | 30 | 178 | 152 |
| 85 | 38 | 8 | 66 | 14 |
| 86 | 54 | 30 | 178 | 152 |
| 131 | 624 | 26 | 125625 | 138 |

Five cases (82–86) are now excluded by the factorization solver. The remaining four residual orbits have their endpoint domains narrowed by another replacement closure, so each pair alphabet has exactly 26 values and six quotient groups. The final counts match the four corresponding earlier A32 terminal runs, but the input sets are now derived without any quartic interpolation or one-term forbidden-sum tests:

| case | profiles | profile-target pairs | slice 1 | slice 2 | slice 3 | slice 4 |
|---:|---:|---:|---:|---:|---:|---:|
| 31 | 54 | 265625 | 17238176 | 33862 | 28 | 0 |
| 77 | 56 | 281250 | 18876081 | 34767 | 59 | 0 |
| 81 | 53 | 234375 | 13650028 | 19699 | 231 | 0 |
| 131 | 53 | 281250 | 20748000 | 46140 | 42 | 0 |

This completes the 522-case terminal exclusion on a strictly simpler dependency chain. In particular it can replace the quartic-domain/blocked-set stage of A8/A29/A77 and does not depend on either A1's zero-/one-double proof or a theorem excluding lower-span compressions.

## 4. Replay and limitations

Run `python3 sims/terminal-factor32/replay_raw.py` from the problem directory (Python 3 standard library, GNU C++17). The script uses A77's frozen radical77.cpp, two77.cpp and pair77.cpp only; it regenerates the exact singleton and endpoint hashes, builds raw sumsets itself, and performs the six finite stages. It checks all narrowed-domain hashes, every completed exclusion, the initial aggregate counts and the strict residual-set containments. The five successful middle/final rounds use the fixed residual sets above, not timeouts. Source `Factor32.cpp` changes only the optional projected-group limit; the default is unchanged. Individual local computations completed with assertions enabled; the first raw pass matched the final source exactly. The common-product split test took about 5 seconds locally, and the final four factorization runs about 36 seconds total; these are indicative timings, not proof premises.

All field arithmetic and finite enumeration are exact, but the full proof is not Lean formalized and has not yet been independently reviewed. A77's complete singleton census and rank-free endpoint domains remain premises. The original C10 candidate remains conditional pending whole-chain independent mathematical/computational review and source priority. No original verified count changes.
