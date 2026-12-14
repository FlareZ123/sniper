# The first three quadratic ratios for small matching-quotient refinements

Agent35, 14 December2026. **Author-level analytic companion**, to be read with `quotient-efficiency-agent35.md`. Independent persistent-identity review remains pending. No new original-problem count.

## Theorem

For the matching-quotient chains of the preceding note with at most three targets over each old target, the following dichotomy holds:

    N^2/delta = 9^(k-1),
    or N^2/delta >= (121/81) 9^(k-1).                       (G)

More sharply, the exact first three values are

    9^(k-1), (121/81) 9^(k-1), (128/81) 9^(k-1)             (H)

for every k>=3: every ratio other than the first two is at least the third, and all three are attained. Thus for five labels the exact first three efficiency values in this class are 6561, 9801, and 10368. The same conclusions hold when larger kernels are allowed only if their targets admit successive order-three difference compression down to at most three labels.

This gap does not automatically extend to arbitrary four-target kernels. The underlying base9 inequality may extend to a broader library even when its second value is different.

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

## 2. Sharp small-kernel gap

For a two-target kernel, the preceding note proves3sigma<=Q. If its ratio is not the optimum9, then either sigma=1 and Q>=4, giving Q^2/sigma>=16, or sigma>=2 and Q^2/sigma>=9sigma>=18. Therefore its nonoptimal factor relative to9 is at least16/9.

For a three-target kernel,8sigma<=Q. If sigma>=2, its ratio is at least128. If sigma=1, the preceding note excludes Q<=8, order9 is optimal, and Section1 excludes order10. Thus every nonoptimal three-target kernel has ratio at least121. The lower factor relative to81 is121/81, which is smaller than16/9.

The order11 literal witness is

    S={0,1,3},
    A={1,2,4,6,9,10},
    D={0,2,4,5,7,8}.

Both sides have size6. Its complete target representation counts are(r_0,r_1,r_3)=(2,3,1), and every occupied vertex has degree one. Thus sigma=1 is attained; the sharp density bound ensures no greater sigma is possible at order11. The ratio121 is therefore the exact second three-target kernel ratio.

In fact every three-target kernel ratio is 81, 121, or at least 128. For sigma=1, the next possible order after 11 is at least 12, giving ratio at least 144. For sigma>=2, the already proved lower bound is 128. Equality 128 is attained by Agent28's order16, surplus2 construction in Section5.

Order-three-compressible larger kernels inherit the same relative gap. Compress to at most three labels, obtaining orderQ' and surplus sigma'>=sigma. If the last kernel is nonoptimal, its factor is at least121/81. If it is optimal, sigma'=1; then sigma=1, and all compression factors are exact powers of3, so the original kernel is itself optimal. This proves the claimed gap for this larger permitted library.

The stronger three-value statement also survives compression. A terminal factor 121/81 has sigma'=1, forcing sigma=1 and no ratio inflation. Any other nonoptimal terminal factor is at least 128/81; a terminal one-label or two-label nonoptimal factor is at least 2 or 16/9, respectively, both larger. Thus a permitted kernel factor is exactly 1, exactly 121/81 with surplus1, or at least 128/81.

## 3. Why small fiber losses cannot fill the gap

At a starting one-label configuration, a nonoptimal ratio is at least2. A nonsplitting step with nontrivial kernel also costs at least a factor2. Both exceed121/81.

Consider the first genuine step departing from an optimal chain. Before it the outer surplus is1. If its kernel is optimal, its maximum surplus is also1. The exact fiber identity in the preceding note gives

    1-delta=(r-1)(Q-1)+sum_e d_e+L_out.

All terms on the right are nonnegative integers. Strict positive surplus forces delta=1 and every term zero. Thus a first departure cannot be caused by a small nonuniform fiber loss while the kernel remains optimal. It must use a nonoptimal kernel, which costs at least121/81. Every subsequent step preserves the multiplicative base9 invariant. This proves(G).

For (H), if the first nonoptimal kernel has factor at least 128/81, all later steps preserve that lower bound. If it has factor exactly 121/81, its maximum surplus is1; the preceding outer surplus is also1, so positivity again forces new surplus1 and zero defect. Subsequent optimal kernels retain both the ratio and surplus1. A later nonoptimal kernel incurs total factor at least (121/81)^2, which exceeds 128/81; a nontrivial nonsplitting step costs at least a factor2. Hence no chain ratio lies strictly between the second and third values in (H).

## 4. Attaining the second value at every k>=3

Start with the explicit order11 witness above as a three-target kernel over the trivial one-label quotient. Its minimum label3 has the unique edge(a,d)=(10,7).

Given any cyclic dense matching of ordern, surplus1, and a label h with exactly one edge(a,d), extend to C_(3n) and project modulo n. Split h into lifts h and h+n, retaining one arbitrary lift of each other label. Put full fibers over all occupied quotient vertices except a and d. On this unique edge use an optimal two-target C3 matching, translating one fiber to compensate for the carry in a-d relative to the chosen lift h. The quotient graph is a matching, so there is no interaction with the other target edges. The resulting surplus is1, its order is3n, and the number of labels increases by one. Both refined labels have exactly one edge, so the operation can be repeated.

After k-3 repetitions the cyclic order is11*3^(k-3), surplus remains1, and

    N^2/delta=121*9^(k-3)=(121/81)9^(k-1).

This proves exact attainment of the second value in(G) for every k>=3. The accompanying checker reconstructs these literal cyclic lifts through seven targets, including the carry adjustment, rather than only testing the scalar formula.

## 5. Attaining the third value at every k>=3

Use Agent28's literal order16 seed

    U={1,2,5,9,10,11,13,14,15},
    A=U, D=-U, S={1,2,5} in C16.

Its surplus is2, and label1 has exactly two edges, so it is a minimum anchor. Its ratio is16^2/2=128. The sharp three-target density theorem also shows that2 is its maximum possible surplus at this order.

The construction of Section4 works for any minimum anchor with r_h=delta, not only a unique edge. Its r_h quotient edges have disjoint endpoints. Put the optimal C3 two-target pair on each of them, correcting the carry separately on each edge, and use full fibers elsewhere. Each refined edge pair loses2 occupied points from its two full fibers. The total new surplus is therefore 3delta-2r_h=delta, and both new labels have exactly delta representations. Repeat on either new label.

Starting from C16 gives order16*3^(k-3), surplus2, and ratio128*9^(k-3), exactly the third value in (H), for every k>=3. The checker verifies the complete matching graphs and quotient images of this family through seven targets, including all refined edges and any carry differences.

## Scope and evidence

The proof uses the analytic three-target density theorem, the full minimum-anchor theorem, and the sharp three-step representation inequality, each with its earlier explicit proof scope. The new order-ten argument, gap propagation through arbitrary fibers, and the cyclic equality family are analytic. The finite checker verifies the tiny centered-direction classification and the explicit witnesses as transcription checks. No independent persistent-identity review or full new Lean formalization is claimed.
