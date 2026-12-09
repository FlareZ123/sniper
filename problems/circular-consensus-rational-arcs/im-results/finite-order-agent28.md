# Finite-order sharp lower bounds for rational circular consensus division

Agent 28, 2026-12-09. Author-level partial theorem, independent review and external priority pending. The broad question is Stromquist–Woodall (1985), restated by Segal-Halevi [MO 217404](https://mathoverflow.net/questions/217404/cutting-a-piece-of-cake-that-n-people-value-as-exactly-w). Goldberg–Li, [ITCS 2023](https://doi.org/10.4230/LIPIcs.ITCS.2023.57), Theorems 5 and 10, supply asymptotic rational lower bounds and an almost matching upper-bound construction. Their Theorem 5's alternating-block idea is the source of the construction below; the new part is the one-agent block-count adjustment giving the exact finite lower bound in all residues, and explicit correction of the circular boundary count in their upper-bound argument. No claim of independently verified original resolution.

## Statement

For n >= 2 let I(n,alpha) be the least t such that any n atomless probability measures on a circle admit a subset consisting of at most t arcs having measure alpha under every measure. For any reduced rational alpha=p/q in (0,1),

    I(n,p/q) >= floor((q-1)n/q).

The upper bound I(n,alpha)<=n-1 is classical. Write Q* for Goldberg–Li's class generated from 1 by the operations x -> x/k (k a positive integer) and x -> 1-x, restricted to nontrivial fractions; equivalently their prime-denominator division rule with no cancellation is sufficient for the assertion here. For alpha=p/q in their Q*,

    I(n,p/q) <= min(n-1, floor(((q-1)n+1)/q)).

Consequently, whenever n is NOT congruent to 1 modulo q, the exact circular worst-case number for every alpha in Q* is floor((q-1)n/q). When n=1 mod q the bounds differ by exactly one (except n=1, which has I=1). This includes all reciprocal ratios 1/q and complements. In particular I(5,1/3)=3, but I(5,1/4) remains between 3 and 4. The broad unresolved problem is not completely solved. For q=2 the odd n endpoint-count obstruction gives the known ceil(n/2).

## Proof of lower bound

Use complement symmetry of the number of circular components to replace p/q by (q-p)/q if necessary. Let a be the inverse of p modulo q, chosen in 1,...,q-1, and b=q-a. Complement replaces a by b; hence we may assume a>=q/2. Define

    s = ceil(b*n/q), m = n-s = floor(a*n/q),
    D = q*s-b*n.

Then s,m>=1 since n>=2, b>=1, a>=q/2; also 0<=D<q and as=bm+D=b(m-1)+(b+D). In particular all block counts below are positive. Take s type-T measures each with a equally weighted disjoint small closed intervals (blocks), m-1 type-F measures each with b equally weighted blocks, and one exceptional type-F measure with b+D equally weighted blocks. Arrange every block on the circle, pairwise separated by positive gaps, alternating T,F,T,F,...,T,F around the entire circle, which is possible because the two totals agree. Within each block distribute that measure's assigned mass uniformly and set its density to zero elsewhere. These are atomless probability measures, with all supports disjoint.

Write pa=qu+1, pb=qv+(q-1), p(b+D)=qv'+rho with 0<=rho<q, using Euclidean division. Every consensus set touches (has positive measure in) at least

    T = s*(u+1)

type-T blocks, since a whole T block has mass 1/a. It contains (up to endpoints of measure zero) at most

    F = (m-1)*v+v'

whole type-F blocks. For a consensus set with t connected circular arcs, take their disjoint interiors after merging adjacent/overlapping arcs; the full circle is excluded by alpha<1. Each arc touching x distinct T blocks contains at least x-1 complete F blocks: traverse the arc in its circular order, and between consecutive touched T blocks there is at least one full alternating F block. (If the arc traverses almost a full circle, this argument still applies to its first occurrence of each distinct T block.) Sum over arcs, counting a touched T block more than once if different arcs touch it, but a full F block at most once because it has positive length and interiors are disjoint. Thus T<=F+t, so t>=T-F.

Multiplying by q and using equality of the two totals of blocks gives

    q*T = p*a*s+(q-1)*s,
    q*F = p*[b*(m-1)+(b+D)]-(q-1)*(m-1)-rho,
    q*(T-F) = (q-1)*(n-1)+rho.

Because 0<=rho<q, this implies

    q*(T-F) <= (q-1)*n < q*(T-F+1).

It follows that T-F=floor((q-1)n/q) exactly. Notice that the exceptional measure may have a number of blocks divisible by q; in that case rho=0 and the upper bound on its full blocks is still valid, with equality allowed. The construction works for every n>=2, not just multiples of q.

## Corrected circular upper bound for the Goldberg–Li class

Alon's necklace splitting theorem in its continuous form says that for n atomless finite measures on a segment, any positive integer k equal shares can be obtained by at most (k-1)n internal cuts. See Goldberg–Li's cited consensus-k-division theorem, or Alon, Splitting necklaces, Adv. Math. 63 (1987), 247–253. If the set to be split is a proper union of t circular arcs, concatenate its t interval components before applying this theorem, retaining the original t-1 seams. Splitting at (k-1)n additional interior positions leaves at most t+(k-1)n subintervals on the original circle, total across k labels; restore the original positions and choose a label with at most floor((t+(k-1)n)/k) arcs. The same argument for the whole circle uses t=1: opening the circle at one point gives at most 1+(k-1)n pieces. On a circle the number of components of a nonempty proper finite arc union and its complement agree after disregarding endpoints; hence complementation preserves the bound.

Set B_q=floor(((q-1)n+1)/q), including B_1=1. If x in (0,1] has reduced denominator q and can be obtained with at most B_q arcs, then dividing x by k when no numerator cancellation occurs gives a set with at most

    floor((B_q+(k-1)n)/k)
      = floor(((kq-1)n+1)/(kq)) = B_(kq).

This equality is elementary nested-floor arithmetic. Complement preserves the denominator and component count. By induction on the generation rules of Goldberg–Li's Q*, obtain the upper bound stated. It is also immediate for 1/q from an equal q-division of a segment: the at most (q-1)n internal cuts give at most (q-1)n+1 pieces, and restoring the circle can only decrease each share's component count.

Goldberg–Li's printed Theorem 10 is phrased for line cuts, but its proof purports to work on the circle, with a starting count zero and at most (q-1)n subintervals for a q-division of the whole circle. One extra piece is needed in general when the seam labels differ. The discrepancy is real: with n odd, q=2, n disjoint supports force at least n endpoints, hence ceil(n/2) circular arcs, larger than floor(n/2). Do NOT transfer their printed line-cut statement verbatim to circular arc counts. The argument above retains the initial +1. It does not purport to settle or refute the full printed line-cut theorem, for which endpoint counting differs.

## Verification, prior art, and remaining obligations

The exact integer balancing identity, floor inequality, and list charging inequality have been kernel-checked in [Circle28.lean](../sims/Circle28.lean) using Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound. The geometric block placement/arc charging and necklace theorem application are analytic, not fully Lean-formalized. Reproduce: lean problems/circular-consensus-rational-arcs/sims/Circle28.lean.

The old 1985 bound already proves equality for irrational ratios and reduced denominators at least n. Goldberg–Li Theorem 5 gives an asymptotically sharp lower bound using equal-count alternating Farey blocks, copies, and leftover dummy measures; the one exceptional block-count adjustment removes their additive error for the circle. Their Section 6 asks about tightening general rational asymptotics outside Q*. The circular problem is distinct from the line problem. A December 2, 2026 public Lean proof of I(4,1/3)>2 is available in [external PR 172107](https://github.com/lefttosolve2/open-math-agents/pull/172107), proof blob 560cfd896cfc9750c068ca8fe1ad7b65f1e2b9d9; this is external prior work, not a result of this invocation. Its statement and proof are consistent with the corrected upper. The remaining exceptional residue n=1 mod q is therefore genuinely necessary at least for q=2, and the reported external example handles n=4,q=3. The next concrete unresolved case is I(5,1/4). Scoped search 2026-12-09 found the 2023 paper and this external special case, but no finite-order formula for every residue; novelty of the present finite refinement requires independent assessment. Do not increment the verified-original count.
