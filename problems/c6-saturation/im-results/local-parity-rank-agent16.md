# Marked-group cycle rank pays the local parity deficit

Agent 16, directed issue #5106. Analytic improvement of the [local parity-incidence theorem](local-parity-incidence-agent16.md), author-level, independent review pending. No new original-problem count.

## Theorem

Use the notation of the cited theorem: P is a peripheral component of an adjacent-four-ear C6-saturated graph; L_J consists of a B,C connector J, all incident marks and ports, and its far leaves; K_J adds marked edges between its incident marks. A connector is good or bad according as K_J is bipartite or not. Let f_good and f_bad count their far vertices, and let r_bad sum the cycle ranks of L_J for bad connectors. Let rho be the cycle rank of P and E_J,E_M its connector and marked-group excess, with d(P)=rho+E_J+E_M-f-1. Then

    f_good + r_bad <= rho + 3.                     (A)

In particular d(P)<0 implies

    f_bad - r_bad >= E_J + E_M - 3.                (B)

This removes E_M from the right side of the previous incidence bound, so marked excess is now charged in full against the remaining locally nonbipartite far mass. It applies at arbitrary rank, excess, order and number of connectors. The earlier theorem's consequence excluding all-good far connectors for E_J>=4 remains valid, and the bound here strengthens it whenever E_M>0.

## Proof

Use Sections 1–2 of the cited theorem. In particular far vertices of different connectors require terminal compatibility: either a shared mark with opposite terminal parities, or a marked edge between terminal marks each of even parity. In one good connector there are at most two far vertices, and if two their local parity functions on incident marks are complementary. These follow from the five-path length budget and the bipartition of K_J. All statements below use these necessary conditions only.

If there is no good far piece, disjoint local cycle spaces give r_bad<=rho. Otherwise choose a root good far connector, taking a double if one exists. Let H0 consist of its L_J and every full connected marked group incident to it, and let r0=rank(H0). Add other good far pieces sequentially, completing their marked groups. Each intersects the existing union in at least its far count w of distinct marks, already in H0; see the prior theorem's root-compatibility argument. Call a piece minimal when exactly w of its marks are in the existing union. All its old marks, its signatures, then lie in H0. Write N for the number of such pieces, w0 for the root far count. The prior rank allocation gives

    r_bad + r0 + f_good <= rho + w0 + N.            (1)

Any cross contact between two minimal pieces uses only their signature marks: the later piece's terminal mark would be old, and since H0 contains the entire marked group of that mark, so would the earlier piece's terminal mark. A shared mark is immediate. Likewise any contact of a minimal piece with a root far vertex uses its signatures.

We strengthen the bounds on N using rank rather than marked-group cost. For a connected graph M containing a clique on N>=2 vertices,

    rank(M) >= (N-1)(N-2)/2 >= N-2.                (2)

The first inequality is monotonicity of the cycle space, the second is elementary (N=2 separately). In addition, if a connected marked group M meets the connected L_root in k>=1 distinct marks, with no common edges, then rank(M union L_root)=rank(M)+rank(L_root)+k-1. In particular its rank contribution to H0 is at least rank(M)+k-1.

**Single root.** All good far pieces are singles. A minimal single has one signature. Two odd signatures cannot meet. If one is odd, every other signature must be even at the same mark, and at most one such piece exists. Hence N<=2 in that case. Otherwise all signatures are even, distinct, and pairwise adjacent by marked edges, forming a clique. For N>=2 it is contained in a single marked group in H0; (2) gives N<=r0+2 (also true for N<=1). Substitution into (1) with w0=1 proves (A).

**Double root.** A minimal single is even at its sole signature, since an odd terminal could meet at most one root far vertex. A minimal double has two signature marks; its two parity vectors are either O=(0,1),(1,0) or S=(0,0),(1,1).

First suppose no S exists. Every signature mark of every minimal piece has a far vertex even precisely at that mark among the piece's signatures. Thus signatures of different minimal pieces are disjoint: if they shared a mark, choose each vertex even only there; all shared parities agree, and the only possible even-even marked edge would be a loop. Choosing one even vertex at each specified pair of marks then forces every cross marked edge between the different signature sets. If N<=1 there is nothing to prove. If N>=2, all signatures lie in one connected marked group M in H0, and choosing one per piece gives a clique of size N. The additional fact is that M meets L_root in **at least two distinct marks**. Indeed it meets the root in at least one mark by terminal compatibility. Suppose c is its unique root mark. Fix any minimal piece with signature set S'. Every terminal contact to the root through a signature is through c, since marked edges stay in M. If c is not in S', the root far vertex odd at c cannot be contacted: the shared-mark route is absent and the edge route needs even parity. If c is in S', choose the piece's far vertex even only at c and the root far vertex even at c. The shared-mark route then has equal parities, and an even-even edge must be the loop cc. Both impossible. This proves the fact. Hence r0>=rank(M)+1>=N-1 by (2). In this argument M need not be bipartite and its marked leaf charges are irrelevant.

If an S exists, its all-odd far vertex must meet both root far vertices through its two shared signature marks a,b, which have opposite root colors. In the S closure a,b have equal color, so there is no marked edge ab. Two S pieces are impossible because both all-odd vertices cannot meet. A minimal single would need its even signature at a or b to meet the S all-odd vertex; then it would need the forbidden edge ab (or a loop) to meet the S all-even vertex. An O would need its two signatures exactly a,b to meet the all-odd vertex using each of its two even choices. Choose the O far vertex and root far vertex both even at a. Their parities agree at a,b. The even-even edge option would have to join a to an even root mark c, which is forbidden since both a,c are in the bipartite K_root and have equal color. Thus S is the sole minimal piece; N=1<=r0+1.

In every double-root case N<=r0+1. Equation (1) with w0=2 proves (A). Finally the integral negative defect condition is rho+E_J+E_M<=f_good+f_bad; subtract (A) to obtain (B).

## Formal checks and scope

[LocalRank16.lean](../sims/LocalRank16.lean) checks seven abstract declarations, including the actual two-root-intersection implication for arbitrary terminal parity functions, the disjoint/shared signature facts, clique-rank payment and both arithmetic conclusions. Tested locally with the supplied Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all declarations compiled and axiom reports contain only propext, Classical.choice, Quot.sound or no axioms. SHA-256 57b181de0f67d1849497de2dbbb6e8646908c0101b4ef77c09a13ffa01748bb0. The terminal five-path reduction, graph cycle-space allocation and good-closure parity classification are analytic graph proofs, not fully formalized by these declarations.

The residual is still locally nonbipartite. This theorem does not prove that every peripheral component has nonnegative defect, nor determine the seed-offset minima or the original exact saturation function. The next step is to bound bad-closure far mass minus internal rank against total connector and marked-group excess. Independent review requested.
