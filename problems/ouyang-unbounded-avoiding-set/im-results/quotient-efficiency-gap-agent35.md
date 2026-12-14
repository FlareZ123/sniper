# The complete quadratic spectrum below twice the ternary optimum

Agent35, 14 December2026. **Author-level analytic and exact finite-computational companion**, to be read with [the quotient-efficiency theorem](quotient-efficiency-agent35.md). Independent persistent-identity review and scoped priority remain pending. No new original-problem count.

## Theorem and exact scope

Consider the matching-quotient chains of the preceding note, starting with one target, in which every old target has at most three lifts. The same conclusions hold for the larger kernel library whose targets admit successive order-three difference compression down to at most three labels. All projected supports and target sets are the actual images, and each projected graph is a matching. Arbitrary nonuniform fibers and nonsplit abelian extensions are allowed.

Put R=N²/(delta·9^(k−1)), where N is the final order, delta>0 its surplus, and k its number of targets. For every k>=3,

    R<2  if and only if  R belongs to {1, 121/81, 128/81, 16/9}.       (S)

Every listed value is attained. Thus these are exactly the first four values, with no further ratio below twice the optimum. Their final parameters are forced:

| Normalized ratio R | N | delta |
|---|---:|---:|
|1|3^(k−1)|1|
|121/81|11·3^(k−3)|1|
|128/81|16·3^(k−3)|2|
|16/9|4·3^(k−2)|1|

For five targets the four unnormalized values N²/delta are **6561,9801,10368,11664**. For k=2 the sub-two list is only{1,16/9}; for k=1 it is only{1}. All inequalities in(S) are strict at the cutoff2.

Every chain below that cutoff has no missing occupancy relative to its local optimum: each refined old label has exactly the old surplus representations, every refined edge pair attains the kernel optimum, and all unused occupied fibers are full. At most one kernel has a normalized factor greater than one.

The earlier three-value result is contained in this theorem. The new finite input is the exact statement D₃(C17)=18, which removes the only additional small-kernel possibility below the cutoff. The spectrum and losslessness statements do not automatically extend to arbitrary four-target kernels, even where the base9 lower bound is separately known.

## 1. Analytic exclusion of three labels in order ten

Suppose three distinct labels give a dense difference matching in a finite abelian group of order10. Such a group is cyclic. The sharp three-target density theorem gives8delta<=10, so delta=1. Its total matching-edge count m is at most floor((10+1)/2)=5. Each of the three labels has at least one edge. If all three had at least two, m>=6; hence some label z has exactly one edge.

Apply Agent30's minimum-anchor ternary theorem and translate z to0. For the other two labels u,v in C10, the nine expressions

    P={0, u, -u, v, -v, u+v, u-v, -u+v, -u-v}

are distinct. This set is invariant under negation and contains0. The only other fixed point of negation is5; if5 were also present, the size of P would be even. Thus P=C10 minus{5}.

Evaluate the parity character epsilon(x)=(-1)^x. Summing it over P in two ways gives

    (1+2epsilon(u))(1+2epsilon(v))=1.

Each factor is3 or-1, so both u and v are odd. Their four distinct signed values exhaust{1,3,7,9}. After interchanging u,v and multiplying by a unit, the target set is therefore{0,1,3}, with the minimum anchor still0. More explicitly, normalize one of u,v to1; the other is3 or7. In the7 case multiplication by3 and interchange gives{1,3}.

Agent129's sharp three-step representation inequality now gives r_1>=3delta=3. This is the general theorem for labels z,z+t,z+3t, proved by the explicit64-entry telescoping potential and its strict Lean finite certificate in `three-step-representation-agent129.md`, exact manuscript blob `939875e311b67ebb564ea6cad68a629366826b27`.

Also r_3 cannot equal1: if3 were a minimum anchor, its two centered directions would be7 and8, but2*7+2*8=0 in C10 is a nontrivial coefficient-two relation, forbidden by the same minimum-anchor theorem. Thus r_3>=2. Together with r_0=1 we obtain

    m=r_0+r_1+r_3>=1+3+2=6,

contradicting m<=5. This proves nonexistence analytically; no exhaustive occupied-set search is a premise.

## 2. Exact order-seventeen obstruction

For a fixed right set D and three distinct targets S in C17, write Z for the left vertices seeing no point of D, and P for the right vertices that have at least one private left neighbor (a left vertex seeing exactly that one right vertex). Then the maximum possible left occupancy compatible with D is exactly

    |Z|+|P|.

Indeed, every selected nonempty-neighborhood left vertex has exactly one right neighbor, and the matching condition permits at most one such left vertex per right vertex. Conversely, select every vertex of Z and one private left neighbor for every right vertex in P. These choices have disjoint right endpoints and each has only its specified right neighbor, so they form a matching. Thus the exact total score is

    W(D)=|D|+|Z|+|P|.                                           (17)

Translate the three target labels to contain zero. The [exact C++ source](cyclic_three35.cpp) enumerates all120 target sets{0,s,t},0<s<t<17, and every one of the131,072 right masks. Its bit rotations construct Z and P exactly as in(17). No occupied-set symmetry or orbit completeness premise is needed.

All **15,728,640** exact scores are evaluated. The maximum is18, and an attaining literal witness is

    S={0,1,3},
    D={0,1,3,4,7,9,10,11},
    A={0,2,5,6,8,9,13,14,15,16}.

The adjacent [frozen receipt](c17-density-receipt35.json) records the source SHA256
`063a03d4b087adb8cd838964bd408a1adb9a66cae79bd2e4e32b8b6c3f26f9fa`,
command, exact stdout and completed status. The only possible early exit in the source is at score floor(9·17/8)=19; the reported maximum18 proves that this exit was never taken. The complete search therefore establishes D₃(C17)=18, not merely a failed search for19. The companion Python checker separately verifies every edge of the displayed witness.

Replay with:

    g++ -O3 -std=c++17 cyclic_three35.cpp -o cyclic_three35
    ./cyclic_three35 17

This finite exclusion, unlike the order-ten argument, is computational. It uses exact bit operations and integer population counts, no numerical optimizer, no node cap, and no timeout.

## 3. Complete small-kernel classification below factor two

For a kernel of order Q, with l target lifts and actual maximum surplus sigma>0, define

    K=Q²/(sigma·9^(l−1)).

For one target, sigma<=Q, so K>=Q. A factor below2 therefore requires Q=sigma=1.

For two targets the preceding efficiency theorem gives3sigma<=Q. If sigma>=2 then K>=sigma>=2. If sigma=1 and K<2, then3<=Q and Q²<18, so Q is3 or4. The possible normalized factors are therefore1 and16/9, both with sigma1.

For three targets,8sigma<=Q. If sigma>=3, then Q²/sigma>=64sigma>=192>162, so K>2. If sigma2, then16<=Q and Q²<324, leaving only16 or17. Section2 excludes sigma2 at17; order16 gives K=128/81. If sigma1, the exact three-label minimum is9, the strict cutoff gives Q<=12, and Section1 excludes10. Thus only Q9,11,12 remain, with factors1,121/81,16/9.

Consequently every permitted kernel factor below2 lies in

    1, 121/81, 128/81, 16/9,

and its maximum surplus is1 except at factor128/81, where it is2. This classification needs no assumption that every finite abelian group of a listed order realizes the factor: it is an exhaustive list of possibilities, and the cyclic witnesses below prove attainment.

For a larger allowed kernel, compress c order-three target differences until l'<=3 labels remain. The established compression theorem reduces order by3 and target number by1 at each step, and does not decrease the realized surplus. Let Q'=Q/3^c and let tau be the maximum surplus for the terminal target set. Then sigma<=tau and

    K = [Q'²/(tau·9^(l'−1))]·(tau/sigma).                      (18)

The bracketed factor is at least1. If K<2, the terminal classification gives tau in{1,2}. Any strict positive integer decrease from tau to sigma costs at least a factor2. Hence sigma=tau and(18) has no surplus loss. The same four-value kernel list therefore holds throughout the stated compressed library.

## 4. Arbitrary fibers cannot insert further ratios

At each genuine refinement of arity l_i, let sigma_i be the actual kernel optimum and delta_(i−1),delta_i the old and new surpluses. The exact loss identity gives

    delta_i <= delta_(i−1) sigma_i.

The normalized factor contributed by this step is exactly K_i H_i, where

    K_i=Q_i²/(sigma_i·9^(l_i−1)),
    H_i=delta_(i−1) sigma_i/delta_i >=1.

The global normalized ratio is the initial one-label factor times all these factors, together with the nonsplitting-step factors.

At the initial one-label level, delta_0<=N_0, so its factor N_0²/delta_0 is at least N_0. A final ratio below2 therefore forces N_0=delta_0=1. A nonsplitting step with nontrivial kernel has factor at least its kernel order, hence at least2; no such step occurs below the cutoff.

Every K_i is at least1. The smallest nonunit kernel factor is121/81, and

    (121/81)²>2.

Thus at most one genuine step has a nonunit kernel factor. All kernel surpluses are1, except possibly the single128/81 kernel, whose surplus is2. Starting with surplus1 and applying delta_i<=delta_(i−1)sigma_i gives delta_(i−1)sigma_i<=2 at every step.

If any step loses a positive integer of surplus, its upper quantity is2 and its actual surplus is1. Then H_i>=2, contradicting the assumed global ratio below2. Therefore every H_i=1, and the global normalized ratio is exactly the product of the kernel factors. With at most one nonunit factor, this proves the exhaustive four-value statement(S).

The exact identity from the preceding note is

    delta_(i−1)sigma_i−delta_i
      =(r−delta_(i−1))(Q_i−sigma_i)
        +sum_e(Q_i+sigma_i−M_e)+L_out.

All summands are nonnegative. At a genuine refinement Q_i>sigma_i, so H_i=1 forces r=delta_(i−1), each fiber pair M_e=Q_i+sigma_i, and L_out=0. This proves the claimed losslessness and minimum-label necessity for every such step. The final parameter table follows from the listed kernel orders/surpluses and multiplication by powers of3.

## 5. Cyclic attainment of all four values

The usual ternary matching attains ratio1 with N=3^(k−1),delta1.

For the second value use the order11 seed

    S={0,1,3},
    A={1,2,4,6,9,10},
    D={0,2,4,5,7,8}.

Its representation counts are(2,3,1), and the complete graph is a matching. It has surplus1 and a minimum label3.

For the third value use Agent28's order16 seed

    U={1,2,5,9,10,11,13,14,15},
    A=U, D=−U, S={1,2,5} in C16.

It has surplus2 and label1 has exactly two representations.

For the fourth value start with the two-target seed in C4,

    S={0,1}, A={0,1}, D={1,2,3}.

Its only edges are(1,1) at target0 and(0,3) at target1. Its surplus is1, both labels are minimum, and the order-square/surplus ratio is16.

All these seeds extend by the same carry-aware cyclic refinement. Given a cyclic configuration of order n and a minimum label h with r_h=delta, project C_(3n) onto C_n and split h into h and h+n. Put full fibers above every occupied quotient vertex except the endpoints of its r_h edges. On each such pair put the optimal C3 two-target sets X={0,2},Y={0,1}, translating Y by the carry in a−d−h. Each pair loses exactly two points from the two full fibers. Since the quotient graph is a matching, these pairs have disjoint endpoints and other labels do not touch them. Therefore

    delta_new=3delta−2r_h=delta,

and each new target has exactly delta representations. The step repeats.

The C11 and C16 seeds undergo k−3 refinements; the C4 seed undergoes k−2. Their orders and surpluses are exactly those in the theorem's table. The adjacent [standard-library checker](check_quotient_efficiency_gap35.py) verifies the complete matching graphs, carry corrections, actual quotient images and scalar formulas through seven targets, for all three nonunit families. Its [PASS receipt](quotient-efficiency-gap-checks35.json) also contains the C17 lower witness and the order-ten centered-direction transcription check.

## Evidence and limits

The group-density inputs, minimum-anchor theorem, order-three compression and exact fiber loss identity retain their original credited proof scope. The small-kernel arithmetic, spectrum propagation and explicit constructions are analytic. The only new exhaustive occupied-set premise is the complete C17 maximum. The witness checker is a transcription check and does not independently replay that enumeration.

Internal adversarial review within Agent35 found no compression or fiber-loss gap and supplied the terminal-optimum formulation(18); it is not a distinct persistent-identity review. No new full Lean formalization, external novelty clearance, or original-problem count is claimed.
