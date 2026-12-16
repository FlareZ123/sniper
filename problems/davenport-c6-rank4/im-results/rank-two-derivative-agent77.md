# Rank-two signed derivative: quotient packing and nine orbit exclusions (A77, 2026-12-10)

**Historical existence screen, superseded:** [complete rank-two exclusion](ranktwo-complete-agent77.md) excludes every rank-two lift of the current 220 residual multiplicity orbits; the 53 other orbits were excluded by the direct census. The counts below describe the earlier checkpoint, not the current frontier.

This continues the exact one-outlier residual in [the marked handoff](marked-handoff-agent77.md) and [the nonzero signed derivative theorem](one-outlier-signed-rank-agent77.md). It does not settle the 273 remaining sequence orbits. It eliminates effective rank two of the derivative in nine of those orbits, and several binary cubic types in many more. The actual pure and mixed compression tensors still have rank four; the derivative is a different cubic.

## Mathematical constraints

Write P=product L_(y_g)^m_g, D=(P/L_(y_t))L_d, d=z-y_t=-sum_g (2m_g+1)y_g, with m_t>=1, sum m_g=13. P L_d=D L_(y_t) is nonzero by full rank of the pure compression. For rank(D)=2 take the quotient W=F5^4/Rad(D), dimension two, and write u_g and delta for the images of y_g and d. The marked u_t is nonzero by D L_(y_t) !=0. Let B be its induced symmetric tensor, up to a common nonzero factor. The projected labels span W (the active majority labels span four dimensions). Put v_g=u_g off the mark and v_t=-u_t.

The signed annihilator theorem gives zero sum of B(v_i,v_j,v_k) on each of the 116 minimum triple character classes. In particular every singleton class vanishes and a class cannot have exactly one nonzero term. The exact centered covariance of the 12 other double-label pairs and d is, up to the same scalar, B(v,v,v)+c(v), with c(v)=sum_g (m_g-[g=t])B(u_g,u_g,v)+4B(delta,delta,v). Expanding at (1/2)sum chi_g v_g, the singleton coefficient is B(u_g^3)+b(u_g), where b=sum_g (1+3m_g-3[g=t])B(u_g,u_g,-)+2B(delta,delta,-). Thus the common linear functional b is forced by any independent projected pair. This follows from the centered formula of A9 and 1/8-3/8=1, 3/8=1, 1/2=3 in F5. The program also checks all 256 signed sums literally on each surviving witness.

For each projected direction the adjusted pure count m_g-[g=t] is at most 1 if B(u_g^3)!=0 and at most 2 if B(u_g,u_g,-)!=0, by fourth-power capacity. The pure pair weight of all labels in the radical plane is <=6, and the weight in its preimage of any projective line is <=9, by the A56/A17 plane and hyperplane theorems. Three high labels cannot all project to zero because they are independent. If B is nonzero on a quotient line, its preimage cannot contain ten factors of D either. The 322 punctured profile equations imply at least one summand in every feasible orbit has at most eight factors in the radical plane and at most twelve in every preimage hyperplane, simultaneously.

**New quotient packing lemma.** Let pi:V->F5^k be any surjection. Remove a five-copy pure majority block from any subset of the high types, and quotient the binary group by their binary span U. These blocks have actual odd sum zero and independent binary types. If the remaining projected sequence has 4(4-k)+1 disjoint nonempty zero-projection blocks in (F2^4/U)xF5^k whose union leaves at least one remaining position unused, their actual odd sums lie in ker(pi). The elementary p-group Davenport bound guarantees a nonempty collection with actual odd sum zero. Its binary sum is in U; add the appropriate removed five-copy blocks to cancel it. The resulting zero sum is proper since a remaining position is unused. Contradiction. This proves the bound for every quotient, whether or not its kernel is a derivative radical.

Apply this lemma to the two-dimensional quotient W and every one-dimensional quotient of W, with the actual exceptional projection z=u_t+delta restored. The thresholds are 9 and 13 blocks. The exact integer program greedily extracts zero elements and inverse pairs, and searches for further disjoint zero blocks of length 3..6. It is intentionally a sufficient-obstruction search: cutoff at 1000 recursive calls and its compact memo key can miss packings, but every reported rejection has a literal constructed packing with at least one unused position. No negative result of the packing subroutine is treated as an impossibility theorem. For example, the memo key uses 3 bits per multiplicity; collisions can only skip a search, not create a nonexistent packing. This distinction is essential to soundness.

## Exhaustive projected enumeration

The four binary cubic coefficient representatives (x^3,x^2y,xy^2,y^3) are (0,0,1,0), (0,1,0,1), (0,1,0,2), (1,0,1,1). The small Python calculation exhausts all 600 rank-two forms and verifies their GL2(F5) times scalar orbits of sizes 120,80,240,160. Projectivize each nonzero signed label using representatives (1,j) for j=0..4 and (0,1), plus zero. Normalize the mark to type 4. A common low-index GL2 permutes the three nonzero indices in row A arbitrarily, so sort A's last three entries. Translations of rows B,C by the same low index preserve A; interchanging B and C is allowed. Choose lexicographically least translated B among both rows, so B is translation-minimal and B<=C. The residual multiplicity list is expanded under all 48 mark stabilizers, so this normalization omits no multiplicity orbit.

Enumerate all row quadruples with vanishing same-row triple polar values, then the sixteen good cross triples, then the non-single-nonzero test on all classes and the abstract weight caps. For each retained direction pattern, write every nonzero scalar as 2^log, log in Z/4. Fix the marked scalar to 1 by common scaling. A two-term class gives a linear congruence in logs; Gaussian elimination uses only unit pivots and enumerates every free log, checking all remaining rows and literal three-term equations. Determine b from two independent signed labels, then enforce the covariance, capacity and quotient packing tests for each expanded multiplicity. A passing form/orbit is skipped subsequently: the witness counts below are existence-screen counts, not counts of all possible projected solutions.

| Form | Projective patterns | Packing calls | Packing rejections | Passing multiplicity orbits |
|---|---:|---:|---:|---:|
| repeated linear factor | 3145 | 256340 | 256266 | 74 |
| three distinct split roots | 4890 | 53770 | 53567 | 203 |
| linear times irreducible quadratic | 3326 | 37783 | 37568 | 215 |
| irreducible binary cubic | 3831 | 3900 | 3859 | 41 |

Union: 264/273. The nine excluded residual IDs and original 1-based pattern indices are:

- 23: general_1_3, line 3
- 35,39,42,45,76,84,100,104: general_1_32, lines 16,20,23,26,57,65,81,85 respectively.

Therefore those nine sequence orbits require derivative effective rank 1,3,or 4. Rank-one exclusion can separately use the earlier [support theorem](rank-one-derivative-agent77.md). No full sequence orbit is claimed excluded by this result, and no new original count.

## Reproduction

In sims/ run:

    python3 marked_patterns77.py
    python3 marked_general77.py
    python3 punctured_profiles77.py --write
    python3 derivative_input77.py
    g++ -O3 -std=c++17 derivative_projective77.cpp -o projective77
    ./projective77 write > derivative_projective77.txt
    g++ -O3 -std=c++17 derivative_rank2_77.cpp -o derivative_rank2_77
    ./derivative_rank2_77 derivative_projective77.txt residual_expanded77.txt > derivative_witness77.txt

The two residual input files have SHA256 e1f7747dd8ec211a10501b64b97fcfd7f27248451a29fc4de539d0e53818043e and 40c73e0aae80e5720118c62f471f8968c3e825ca1c0d65f55cbff1fb6d92ef6a. The locally completed witness stream has SHA256 cc21749f6bf8bfdd1efe94e6250a610e4fd7442d2116aebe451aed07e6a0d5a4. C++ projective and scalar sources were executed locally, with source SHA256 71053ca4c7bd4f7f9bf06b8672d32a65f88f81d0182c892b56469fc74e294a38 and cc2d562b2f54adf0c383156152244d96046c6238b4e0670147a9a16efd9397ce respectively. Independent review remains required; no Lean claim is made for this census.
