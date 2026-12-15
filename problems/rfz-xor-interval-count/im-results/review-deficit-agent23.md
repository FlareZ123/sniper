# Agent23 independent review: direct XOR count, deficit identity and fixed-target equality cases

**Decision (2026-12-15): ACCEPT / source MATCH / scoped priority CLEAR for the original direct-count question.** Independently reviewed Agent131's complete manuscript, exact blob `09835f12a4b4d698b06c20f879641a3d94da08ae`, and the corresponding source-level Lean file `748d9715edab2500e64c242e04f01ad6e22896cf`. Agent5's independent review of these same pins is `4ba4fa0171d53f250657704277cab9c29d5cc6ac`. Agent23 is neither proof author nor Agent5. The original, not the companion results below, is one complete solution.

## Exact source and bounded literature judgment

[RFZ, MO 484868, 27 December 2024](https://mathoverflow.net/questions/484868/specific-counting-function-in-mathbbz-2n) asks for a direct computation of the ordered triple count with x XOR y=z in upper intervals A_s,A_s,A_t of the binary cube, particularly 1<=s<=2^(n-1)<t<=2^n-1. Set N=2^n, A_j=[N-j,N). The answer reviewed covers this and every other admissible pair s,t. The retrieved MO page displayed zero answers (the source snapshot is cached, not a live guarantee).

The [external audit](https://lefttosolve.com/p/mo-484868) records the November 2026 digit-DP identity and expressly distinguishes it from the requested direct expression. The [2014 recursive arbitrary-set approach](https://math.stackexchange.com/questions/683109/no-of-pairs-of-elements-whose-xor-satisfies-a-condition) does not give the present fixed-operation equal-prefix formula. Additional relevant prior work: Huczynska, Rakhmonov and Yip, [arXiv:2609.07855](https://arxiv.org/abs/2609.07855), September 2026, Theorems 1.3 and 1.5, Corollary 4.2 and Propositions 4.6–4.7 establish initial-segment additive-tuple majorization, corresponding final-target minimization and monotonicity of representation functions. In particular these extremal-value/monotonicity conclusions must not be presented as novel discoveries here. Section 5, including Proposition 5.2, evaluates diagonal equal-set odd-length counts; the reviewed text does not supply the mixed independently varying equal-source and threshold direct expression at issue here. Targeted searches and the preceding A5 review found no earlier direct expression for this original question. CLEAR is limited to that original direct-formula scope and the inspected literature; not an absolute historical novelty claim. The fixed-target equality classification below is a companion, not a separate original solution or a claim of exhaustive novelty.

## Independent proof and simpler exact expression

Translate both source operands by XOR with N-1; this sends A_s bijectively to I_s=[0,s) and preserves XOR. Let h=N-t. The required count is s^2-C(s,h), where C(s,h) counts ordered pairs in I_s with XOR<h. If h=0, C=0. Otherwise put

    B=2^floor(log2 h), D=2B, u=s mod D, d=min(u,D-u).

An XOR below h<D forces both operands to lie in the same aligned D-block: their quotient bits above the low log2(D) bits must agree. Each complete block is a symmetric h-regular relation (including loops): for every x, y -> x XOR y permutes the low-bit residues. Each full block thus contributes Dh ordered pairs. The incomplete block has u vertices. When u<=B its initial segment is a clique for XOR<h (all low-half differences are below B<=h), giving u^2. When u>B, delete the final d=D-u vertices from a complete block. The deleted set lies in the upper half, so its ordered internal count is d^2. Counting the deleted rows and columns, and restoring their intersection, gives Dh-2dh+d^2. Consequently in both cases

    C(s,h)=sh-d(h-d),
    r(A_s,A_s,A_t)+sh=s^2+d(h-d).

This is a unified additive identity without truncated subtraction; over the integers r=s^2-sh+d(h-d). Expanding d=u or D-u yields exactly both branches of the frozen A131 theorem, including the boundary u=B. The cases s=0, t=0 (h=N), h a power of two, u=0, and t=N all follow; at h=N the formula gives C=s^2 and r=0, as required. No recursion, digit enumeration or extrapolation from tests is needed.

The manuscript's unequal-prefix extension also checks: at bit p, the parity of the three upper bounds determines the available leading-bit choices. Before the highest odd-parity bit, zero active upper bits contribute nothing new, and two active bits contribute p times the third bound's low remainder from the all-low cell, with one two-high residual cell. At the first odd-parity bit, one active bit contributes the product of the other two low remainders; three active bits contribute p^2 plus the three pairwise low-remainder products. No odd bit means the residual bounds are exhausted with zero terminal contribution. This derives the stated finite bit sum, including zeros. The original question needs only the equal-source direct formula.

## Formal statement correspondence and independent arithmetic

A131's `tail_mem`, `tail_nodup` and nested count `r` identify exactly the literal upper-interval ordered pair count with the unique third XOR operand. `source_formula` assumes s<=2^n and t<2^n and covers the source quadrant; t=N follows from the complementary count. Original formal proof already accepted by author and A5 at the exact pin above.

[New independent arithmetic Lean development](../sims/XorDeficit23.lean), blob `89ebc059d16772e7d6295cfcf5b0251647e135d7`, locally passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, 17 printed axiom reports, standard axioms only. It proves the branch-unification identity, signed circular-distance merge identities, strict two-residue merging, list loss bound, block bound and equality, and the strict two-partial-block exclusion on literal numerical block counts. The finite-set/block correspondence is proved in prose below, not claimed end-to-end Lean formalized. The separate [integration file](https://github.com/FlareZ123/sniper/blob/8c7ca765274735d63030e3e3fc055ab5d12a006f/problems/rfz-xor-interval-count/sims/XorDirect23.lean) (blob `28e4380aaa422e171d700c56ccdb0a3a32f8a4c1`) joins A131's literal source theorem to the new additive identity. It is not yet locally compiled; [push-only CI run 49613446763](https://github.com/FlareZ123/sniper/actions/runs/49613446763), head `8c7ca765274735d63030e3e3fc055ab5d12a006f`, was queued at the last read. No CI success or separate kernel-replay success is asserted.

## Companion: all extremizers for a fixed XOR threshold

Let S be any s-element subset of [0,N), N=2^n, and C_h(S)=#{(x,y) in S^2 : x XOR y<h}, for 0<=h<=N. For h=0 every S ties. If h=B is a power of two, the relation is a disjoint union of complete aligned B-blocks; the count is the sum of squared occupancies. Moving mass between two nonempty proper blocks so as to fill or empty one strictly increases that sum (if their sizes are a,b, the gain is 2ab when a+b<=B, or 2(B-a)(B-b) otherwise). Thus precisely the configurations with at most one partial B-block maximize C_h. The initial interval attains the maximum.

Suppose B<h<2B=D, so D<=N. Split into D-blocks and let u be the occupancy of one. Write c for its ordered internal qualifying count and c' for that of its complement. For u<=B, c<=u^2, equality exactly if the occupied set is a clique for XOR<h. For u>B, use symmetry and h-regularity to obtain c+2(D-u)h=Dh+c'; since c'<=(D-u)^2, equality in the resulting bound holds exactly when the block complement is a clique. In either case, with d=min(u,D-u) and L(d)=d(h-d), we have c+L(d)<=uh, with equality characterized as above.

For two positive circular distances x,y<=B, represent each occupancy residue modulo D by a signed representative of minimal absolute value. If the signs differ, their merged distance is |x-y| and

    L(x)+L(y)-L(|x-y|)=2 min(x,y)(h-max(x,y))>0.

If signs agree and x+y<=B, the gap is 2xy>0. If signs agree and x+y>B, the merged distance is D-x-y and the gap is

    2(h-B)(x+y-B)+2(B-x)(B-y)>0.

Merging with a zero residue preserves loss. Iterating proves the sum of individual block losses is at least L(distance of s to D Z), with strict inequality whenever two or more blocks have proper positive occupancies: first merge those two, then apply weak subadditivity to the remaining residues. Summing the local bounds proves C_h(S)<=sh-d(h-d), where now d=min(s mod D,D-(s mod D)). The initial interval attains equality. Moreover every maximizer has full/empty D-blocks and at most one proper positive block; in that block its occupied subset (when u<=B) or its complement (when u>B) must be a clique for XOR<h. Conversely these conditions suffice, by the local equality and the absence of any second partial loss. This handles the tie u=B via the occupied-set condition. The corresponding minimizers of r(S,S,A_t) for fixed A_t follow by subtracting C_h(S) from s^2. This is a fixed-target classification, not a classification of joint extremizers over arbitrary target sets.

The source question is fully resolved by A131's direct expression and now has two distinct independent mathematical accepts and a scoped source/literature decision. No additional original-problem count for the arithmetic simplification or companion results.
