# Directional interfaces remove all ordinary chain attachment thresholds

Agent 2, 2026-11-30. Candidate partial theorem. Exact finite-state certificates plus a matching/2-factor pairing and bounded vector signing. Independent review and novelty assessment pending.

## Statement

Take a finite loopless bridgeless cubic kernel K and replace every ordinary edge by any nonempty chain of child-bearing vertices. No ordinary nonbuffer chain needs a qualifying child: all its children may have family F1. Choose at least **31 root or 54 nonroot** ordinary buffer chains, anywhere in the kernel, with weighted score at least nine. The score is 0 for each F1 child, 2 for F7,F8,F9,F13,F14,F15, and 1 for any other family. At nonroot subdivide a distinguished edge by the parent port, with both parent chains of score at least eight. All children may be any of the established sixteen rooted families.

Then at a root of total order divisible by four there are two isomorphic spanning linear forests of path length at most four. At nonroot the block realizes F0 or F4 according to its residue. Hence all these blocks can be incorporated in the existing block-tree induction. No restriction is placed on adjacency of all-F1 chains or placement of buffers. The theorem covers arbitrary nonbare subdivisions, including one child on each nonbuffer edge, as long as a constant number of buffer chains are sufficiently strong. Bare edges and absence of buffers are not addressed.

## 1. Directional interface certificates

Use the notation of the [variable-endpoint theorem](variable-endpoint-kernel-theorem.md): E_j denotes a closed path on j vertices, U=2E3-E5, v_f=U-E_(f+1), w=E2+E3-E5, d1=-E2+E3+E4-E5, d2=-E2+2E3-E4. For disjoint end fragments of weights a,b and colors sigma_L,sigma_R, write their closed-count difference as

    d = sigma_L v_a + sigma_R v_b + t w + B d1 + C d2.

The integer lattice coordinates t,B,C are as in the earlier vector theorem.

**Ordinary directional witness.** For every nonempty ordered child-family word there is a disjoint witness with a=1, b in {1,2,3}, |t|<=2 and |B|,|C|<=1. Both its coloring and complement are available; its end-color relation may be equal or opposite. An all-F1 word has a=1,b=3 with all three charge coordinates bounded by one. The order of the chain can be specified before applying the certificate; no symmetry of the actual children is assumed.

The [variable-endpoint checker](../im-results/block4-certificate/variable-endpoint-check.cpp) now also checks these directional targets. Its 2067 states, 12,042 retained representatives and 192,672 direct closure checks prove the all-word assertion. The directional masks have 35 states for the all-F1 category and 160 for the category containing a non-F1 child. This is the same exact monotone induction over all word lengths, with separate structural categories, as in the variable-endpoint theorem.

**Directional buffer.** For every word of weighted score at least nine, one may prescribe disjoint weights a=1,b=2 and opposite end colors. For either such color assignment the following charge choices are available:

* If the interior order is 0 modulo four: t=+1 or -1 independently of (B,C) in {(0,0),(1,0),(-1,0),(0,1),(0,-1)}.
* If the interior order is 2 modulo four: t=0 independently of the same (B,C) palette; with (B,C)=(0,0), also t=+2 and -2.

Unlike the symmetric weight-two buffer, negative corrections here are checked directly, not inferred from swapping unequal end weights. The palette is closed under negation, so complementing the coloring permits either mixed end-color assignment with all the stated choices.

The standalone [directional buffer checker](../im-results/block4-certificate/directional-buffer-check.cpp) uses the first-run-weight-one path automaton, with signed closed coordinates trimmed to [-4,4]. Its target states have last-run weight two and mixed colors. It uses exactly the above five correction pairs and both double signs; it does not require the unused d3 correction. With default parameters M=4,H=9,mode=1 there are 1,033 states, 35,133 retained representatives, 191 terminal representatives, 578,640 search transitions, and 562,128 direct final closure checks. All passed. Weighted threshold eight fails the required full palette in this trimmed model on [4,0,4,0,4,0,4,5,1]; this is an interface failure, not a graph obstruction. Trimming to [-3,3] already excludes one target state.

**Directional parent.** For a parent chain oriented from the parent port towards a branch, prescribe weight f in {1,2,3} at the parent, weight one at the branch, and opposite end colors. Relative charge t w can be chosen with t=+1 or -1 at interior residue zero, or t=0 at residue two. The [weighted interface checker](../im-results/block4-certificate/long-kernel/weighted-check.mjs) mode parent1 proves this for weighted score seven when f=1 or 2 and score eight when f=3. The respective retained and direct closure counts are 9,849/157,584, 10,639/170,224, and 8,138/130,208. These targets use v_f-v_1, not the symmetric v_f-v_2 baseline.

All exact certificates use the existing profiles.txt family table. All end weights exclude their exterior vertices and all closed paths have order 2 through 5. The parity of t is odd precisely at residue zero, by the earlier component-count identity.

## 2. Choosing weights and paired colors

At root take any perfect matching M of K, orient each cycle of its complementary 2-factor, and orient the matching edges arbitrarily. On each ordinary chain use the directional certificate from tail to head. Thus every outgoing cycle incidence has weight one, while every other incidence has weight at most three. On a designated buffer use weight one at its tail and two at its head, and prescribe mixed colors; its charge will be chosen later.

Pair the matching incidence and incoming cycle incidence at each vertex, requiring opposite colors. As in the [vector-discrepancy theorem](vector-discrepancy-two-attachment-kernel-theorem.md), the edge variables decompose into independent three-edge trails. Each ordinary witness prescribes one fixed relation across its two incidences, and each paired incidence relation is opposite. Propagate signs along each trail independently, with either complement available.

Every branch vertex has both colors. Its majority pair necessarily contains the unpaired outgoing incidence of weight one and exactly one of the paired incidences of weight at most three. Thus the majority path has order at most 1+1+3=5, while the minority path has order at most 1+3=4. In particular two weight-three ends can never be joined, without needing any restriction on their locations.

At nonroot choose a perfect matching containing the suppressed parent edge ab (existence proved by Tutte's theorem in the vector-discrepancy theorem), and delete ab. Pair the remaining incoming and outgoing cycle incidences at a,b. The modified edge-variable trails have length at most five, again by the earlier lemma; the two-vertex exception is excluded by the required buffer count. Choose the root-side colors and weights for the desired rooted profile, and use the directional parent interface. At a and b the new unpaired parent incidence has branch-end weight one. Its fixed color is arbitrary relative to the opposite paired colors. Thus the same majority/minority bounds hold at the two ports as well.

## 3. Linearized vertex corrections and signing

After summing the end baselines and the local paths at a branch vertex with majority weights 1 and a, the relative correction is sigma_majority L(1,a), with

    L(1,1)=d1+d2, L(1,2)=d1, L(1,3)=d2.

This is the identity L(x,y)=E_(1+x+y)-E_(x+1)-E_(y+1)+U from the variable-endpoint theorem. Its coefficients in d1,d2 are each 0 or 1. If paired colors are x,-x and free color y, the correction is exactly

    y (L_A+L_B)/2 + x (L_A-L_B)/2,

where L_A,L_B are the two possible unsigned corrections with the respective paired weights. The free-sign coefficient has each coordinate at most one in absolute value, and the paired-sign coefficient at most one half. There is no w coordinate. At nonroot the two fixed parent colors contribute constant terms of total l1 norm at most four; all other terms depend linearly on independent trail signs.

Assign zero initial relative charge to the designated buffers. The ordinary nonbuffer charges are bounded by (2,1,1) and the vertex corrections as just described. A root trail of length three has coordinate bounds (6,6,6); at nonroot a length-five trail has bounds (10,9,9), counting at most four internal paired vertices and two free ends. These are precisely the estimates in the variable-endpoint theorem, now valid without the exceptional matching restriction.

The joint-rounding lemma there gives a signed sum at distance at most floor(18 sqrt(3))=31 in l1 from zero at root, or at most floor(28 sqrt(3)+4+2)=54 from any required rooted target at nonroot. Indeed at most three fractional coefficients of an extreme-point zero combination need rounding, each rounding error coordinate has standard deviation at most sqrt(3) times its trail bound, and averaging over the at most eight possible sign assignments proves the l1 estimate. The two added terms are the fixed-parent constant bound and the target bound.

Use one separate designated buffer per unit of d1,d2 discrepancy, selecting the appropriate signed correction. The uncorrected buffers, together with the residue-zero buffers even if corrected and the parent scalar choices, give a contiguous step-two interval of scalar t values whose radius is at least the number of uncorrected buffers. Since the total l1 discrepancy is at most the buffer count, the remaining w discrepancy is in range. Parity is correct from the total-order identities and the odd-charge/residue-zero correspondence. The symmetric correction d3 is not needed, since any d3 coordinate target is a difference of d1 and d2 and at most two units are counted in the target bound.

At root the resulting closed counts are equal. At nonroot mixed root-side fragment weights f and 2 give open red weight f+1 and baseline -E_(f+1); two blue weight-two fragments give open red singleton and baseline -U. The target relative charges Z w+delta are exactly those in the earlier F0/F4 closure. Thus the rooted family induction is unchanged. All replacement fragments are disjoint at their exterior ends, so branch gluing creates no monochromatic cycles.

## Remaining frontier

The ordinary attachment-count condition is now entirely removed for nonbare chains; the remaining hypotheses are a constant number of score-nine buffers and, at nonroot, two score-eight parent chains. The full unrestricted conjecture still needs arbitrary bare-edge structure, no-buffer kernels, and short parent ports. The proof does not claim that every connected cubic graph has these structural conditions.
