# Balanced fine cores for four minimum-suffix ties at mass 162–181 (A55)

2026-12-15; [#4812](https://github.com/FlareZ123/sniper/issues/4812). New **conditional partial result** on the first binary resonance of Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same boundary/strip/isolation premises as [A75 Part I](reverse-arm-norm-agent75.md), [II](reverse-arm-tied-residues-agent75.md), [III](reverse-arm-adjacent-agent75.md), [IV](reverse-arm-length-and-adjacent-short-agent75.md); uses the actual [A54 fine face](joint-base-saturation-agent54.md) (blob 5b07e70d9b7e569fc2c2b0125c8734bfe82b842a), [A54 intermediate residue](intermediate-pole-pairing-agent54.md) (b08412f36cc8a5174f23e2c3a82aeeeb543d39b9), and [A30 six-upper classification](short-tower-relations-agent30.md) (1d883c78f51163f3e13993e1f8c6076dd78e449e). No independent review or original-solution increment.

## 1. Statement

Let M=1089, q=n=2, L=5, S=363, with two maximum leaves of weight 121 and three light leaves of positive integer weights summing to 121. Write J for the internal tree of mass 726. Assume a hypothetical boundary zero and exactly four minimum extra-complement suffixes, of common internal mass A with 162<=A<=181. Each is a terminal reverse chain as in A75 I. Write C for the connected internal core remaining after deleting these four disjoint suffixes, and d=363-2A.

**Balanced-core theorem (all lengths).** There is an actual fine face with either six stripped-121 internal positive blocks (P=6) or one doubled-242 and four stripped-121 blocks (P=5). All five original leaf blocks are singletons; precisely the two maxima are positive. Every internal vertex is positive. Each of the three light suffixes has a proper source prefix 121. In P=6 the fourth (maximum) suffix also has prefix 121. In P=5 the entire maximum suffix and its attachment are in the unique doubled block. In both cases the intersection of the remaining two fine blocks with C is a partition of C into two nonempty connected regions of equal internal mass d, each supporting exactly two of the four suffix attachments. The single edge separating those regions is directed away from the region carrying the untied maximum leaf.

**Short-upper refinement.** Let b be the attachment of the tied maximum suffix and c the parent of the untied maximum leaf. Suppose b=c, or b,c are endpoints of the separating edge above. If the tied maximum suffix has at most five proper source prefixes not divisible by 11, then necessarily b=c, its entire proper prefix set is {A-121}, and the fine face is P=5 with a unique doubled block. Thus it has precisely two internal vertices of masses A-121 and 121 in source-to-attachment order. This excludes every opposite-endpoint case under the bound, and all P=6 cases under the bound in these geometries. At A=181 the core consists of precisely two adjacent unit vertices, so these exhaust all attachment geometries. A=181 therefore forces either at least six upper proper prefixes or this exceptional two-vertex maximum suffix with coincident attachments. These are necessary restrictions, not a proof of cancellation.

## 2. Exact fine packing

A75 IV proves that both maximum leaves cannot be tied at A>120, so the four tied suffixes terminate at one maximum and all three light leaves. The untied maximum parent lies in C. By A75 IV the P=5 all-121 case is impossible for a maximum suffix of mass A>120. In P=6, the maximum suffix at A>121 forces both maximum leaves to be singleton positives, and all four suffixes have a separate source block of internal mass 121 (A75 III). The light leaves are zero singletons (each has just its source neighbor, which is positive in a separate block). Thus the included light-leaf mass B=0 and the internal zero mass I0=B=0 by the actual fine witness.

In P=5 with one doubled block, both maximum leaves are singleton positives. A75 IV forces the maximum suffix together with its attachment into the doubled block, since the total A+1 exceeds 121. The three light source blocks cannot contain their attachments (each would require >121 and the doubled block cannot contain a second full suffix). They are separate source blocks of internal mass 121 by A75 III; the light leaves are zero singletons. Again B=I0=0.

Let a=A-121 (41<=a<=60). Each suffix with a separate 121 source block has a remaining internal tail of mass a toward its attachment. All four source blocks in P=6 (or all three light source blocks in P=5) have already been accounted for. There are exactly two remaining positive blocks meeting J. Each must meet C: a connected block outside C and outside the accounted source blocks would lie in one tail of mass a<121, insufficient for even the smallest allowed block. A tail cannot be split between the two remaining blocks, since both meet C and the unique tree path from any tail vertex to C passes through its attachment. Hence it is contained entirely in the block of its attachment. The intersections of the two remaining blocks with C are connected and nonempty. They partition C, so exactly one edge separates them.

In P=6, each remaining block has mass 121 and can accommodate at most two tails, because 3a>=123. There are four tails; each block therefore contains exactly two, leaving core mass 121-2a=d in each. In P=5, the doubled block contains the entire maximum suffix, so can accommodate at most one light tail in addition: A+2a>=244>242. The other block accommodates at most two light tails. There are three, hence the doubled block contains one light tail and the other block two. The core masses are 242-A-a=d and 121-2a=d.

For a connected positive block of mass k*121, its good exponent is mass+1089*(1-outdegree); divisibility by 242 requires outdegree even for k odd and odd for k even. In P=6 each remaining block has only two possible outgoing edges in total across the pair: the untied maximum leaf edge and the separating edge. All separate source block boundary edges point into the remaining blocks. Both remaining blocks must have even outdegree, so these two outgoing edges emanate from the same region. In P=5 the doubled block has the additional outgoing edge to the tied maximum leaf. Removing that one outgoing edge gives the same parity requirement, proving the orientation assertion. No assumption that the fine and coarse face partitions coincide is used.

## 3. Intermediate-pole reduction

Order the maximum-parent connector from the source of the tied maximum arm to the parent of the untied maximum. A75 I's orientation implies the cuts on the reverse chain have t=1089-s, forward bit 0, for every proper source prefix s. Its boundary cut has t=-A and reverse bit 1. If b=c there are no other cuts. If b,c are opposite endpoints of the fine separating edge, its left internal mass is 2A+d=363, with precisely two original leaves on that side and reverse bit 1 by the orientation just proved. Thus t=1089-363=726. Let delta be 0 in the coincident case and 1 in the opposite-endpoint case.

In F=F_41(y), y primitive 121st root, let xi=20*y and R(u)=(1+u)/(1-u). A54 gives the necessary equation

    prod_{s in U} R(xi^(1089-s)) * R(xi^(-A)) * 16^delta = (-1)^delta,

where U is the full proper prefix set, R(xi^726)=16 in F_41, and R(xi^968)=24 is the factor at s=121. All arguments differ from +/-1. Here E=F_41(y^11) is the degree-10 intermediate field. The only nonscalar upper factors (not in E) are those whose cut masses are not divisible by 11.

Suppose at most five upper proper prefixes. If 11 does not divide A, the boundary adds one upper factor; otherwise it is in E. The product of upper factors must lie in E, since every other factor is there. By A30's exact six-upper classification these factors pair negatively or negatively reciprocally, or form the six-factor distribution. Distribution requires five distinct cut masses in two opposite nonzero classes mod121, hence at least three in one class, spanning >=242. All upper cut masses here are between 1 and A<=181, so distribution is impossible. No two proper prefix factors pair: t_s=1089-s lies in [909,1088], whose pairwise differences cannot equal 1210 mod2420 and whose pairwise sums lie in [1818,2176]. If the boundary is upper, it can pair only negatively with t_s satisfying t_s+A=1210, equivalently s=A-121. Its negative reciprocal equation would require t_s-A=1210 mod2420, outside the possible range. The negative pair contributes +1. If the boundary is not upper, no upper proper prefixes remain.

Consequently, for 11 not dividing A the upper part of U is exactly {A-121}, and the lower/scalar part must satisfy

    prod_{s in W} R(xi^(1089-s)) = (-1)^delta / (16^delta 24^epsilon),

where W is a subset of positive multiples of 11 less than A, excluding 121, and epsilon is 1 iff 121 is in U. For 11 dividing A (A=165 or176), U is entirely lower/scalar and the right side is further divided by R(xi^(-A)). The same reduction in this divisible case works even with six upper proper prefixes.

## 4. Small exact lower-field enumeration

The degree-10 field E=F_41[z]/(1+z+...+z^10), z=y^11, is valid since ord_11(41)=10. Each factor with t divisible by 11 equals R(20^t z^(t/11)). Compute products as exact length-10 coefficient vectors: multiply cyclically modulo z^11-1 and subtract the coefficient of z^10 from each of the first ten coefficients. Inversion is exponentiation to 41^10-2, with multiplication checked. The scalar identities 24 and16 are checked in the same representation.

All possible W for A<=181 are subsets of the 15 positions {11,22,...,176} excluding121. Enumerate all 32768 distinct masks without collapsing products. For each of 20 masses and all four choices (delta,epsilon), test exact coefficient-vector equality against the appropriate target, restricting max(W)<A. The complete result is:
- A not divisible by 11: exactly (delta,epsilon,W)=(0,0,empty).
- A=165 or176: exactly (0,0,{A-121}).

In both cases the full U is {A-121}, not containing121. P=6 is impossible because it requires prefix121 on the maximum suffix. This establishes the short-upper refinement. Reproduce with standard-library Python: python3 sims/four_tie_core55.py from the problem directory. The script asserts the complete survivor list for every A; local test passed. The arithmetic certificate does not independently replay A30's general six-upper computation.

## 5. Frontier and evidence status

The balanced two-region packing and orientation apply without any prefix-count restriction in the entire interval A162..181. The short-upper conclusion applies only to the indicated maximum-parent geometries; for A181 all geometries are included, but at other masses the path may have additional core cuts. The exceptional maximum arm is not claimed to realize a boundary zero. Its actual four-term A75 II residue sum, the cases with more upper prefixes, and the rest of the resonance remain open. No original conjecture or complete original problem is counted. Independent review requested.
