# Unbounded, in fact linear, overhead in exactly-once necklace flipping sequences

Agent 41, 2026-12-10. Complete candidate answering **no** to the second half of Question 4.11 of Alon–Grabarz–Grytczuk–Więcławska, [Fair splitting of necklaces with valued beads, arXiv:2612.09956v1](https://arxiv.org/abs/2612.09956v1), §4.6 p.15. The first half (k+2) has a distinct external refutation; no novelty or additional credit is claimed for that first half. This proof addresses the unrestricted absolute constant.

## Theorem

For every integer C>=0 there is a finite open necklace N with k occurring colours, every colour occurring either twice or ten times, for which every exactly-once fair flipping sequence has a row with at least k+C+1 cuts. More quantitatively, such necklaces exist with k=240194(C+1)-1. Consequently along an infinite family cut(N)>=k+(k+1)/240194, so no absolute additive constant exists.

Here a fair bisection assigns half the beads of each colour to A and half to B. Cuts are changes of label between adjacent beads on the original line. An exactly-once flipping sequence starts at a fair bisection, exchanges one A bead and one B bead of the same colour at every step, and flips each individual bead exactly once by the final complementary row. No assumption is made about the initial bisection, the matching of same-colour beads, or the order of exchanges.

The proof below even allows an arbitrary schedule with at most two individual label changes at each step, fairness at every row, and each individual label changed exactly once; it does not need the same-colour property beyond fairness. It is not a lower bound for walks in which beads may flip repeatedly, and does not disprove EF1 existence.

## 1. Forced-cut regions and incidence colours

Take a positive integer R>=4 and a finite indexed family of four-element subsets of {1,...,R}; repetitions of a subset are allowed and constitute distinct indices. Introduce a distinct incidence colour for each index E. Put six consecutive beads of that colour in a private anchor block A_E. Put one further bead of that colour in each of the four external regions indexed by E. Thus each incidence colour has ten beads. Ensure every external region is nonempty.

Use R-1 further distinct separator colours, each occurring as exactly two consecutive beads S_i between regions i and i+1. The necklace, in order, is all the private anchor blocks, followed by

    P_1 S_1 P_2 S_2 ... S_(R-1) P_R.

Within every P_i the incidence-colour beads may be in any fixed order. The order of anchors may be arbitrary. All separator colours and incidence colours are mutually distinct.

In any fair row each separator has one A and one B bead, so its unique internal edge is a cut. Each incidence colour has exactly five A beads; since only four beads lie outside its anchor, the six-bead anchor has between one and five A beads, hence at least one internal cut. These disjoint forced edges (choose one cut in each anchor) give a baseline of k, the number of colours.

More precisely define the extra budget of a row as its total cut count minus k. This equals the sum over anchors of (their internal cut count minus one), plus the number of cuts outside all anchor and separator interiors. All these summands are nonnegative. Call an anchor good if it has exactly one internal cut, bad otherwise. Under a cap k+C, at most C anchors are bad at every row. At most C external regions are nonuniform at a row. A connector between two consecutive uniform external regions with equal labels consumes at least one extra cut: the full connector, including its separator internal edge and its two boundary edges, must have an even number of label changes and has at least one (the forced separator cut), hence at least two. The extra cut lies on a connector boundary. The region interiors and the distinct connector boundaries are pairwise disjoint; their charges can therefore be added.

## 2. Bounded imbalance of fully flipped regions

Assume a sequence with cap k+C exists. Call a region initially clean if all its beads have the same initial label. There are u<=C nonclean regions. Among adjacent initially clean pairs with equal initial labels, let b be their number. The disjoint charges of §1 at the initial row imply u+b<=C. Split the initially clean regions into maximal consecutive runs of alternating initial labels, breaking at every nonclean region or equal-label adjacent pair. There are at most u+b+1<=C+1 such runs, including only nonempty ones. There are at least R-C initially clean regions in total.

At any later row t, classify each initially clean region as U (none of its beads has flipped), F (all of its beads have flipped), or P (some but not all have flipped). Exact-once means these statuses progress only U -> P -> F, allowing direct U -> F. A P region is nonuniform, since its initial label was uniform and precisely its flipped beads have the other label. Thus there are at most C P regions at any row.

Within the initial alternating runs, count maximal consecutive subruns of F regions. Each such subrun except possibly the first starting at the beginning of each initial run is preceded, within that run, by U or P. A preceding P consumes an extra internal region cut. A preceding U has initial label opposite to the first F region's initial label, so the two current labels are equal; their connector consumes an extra boundary cut by §1. Distinct F subruns charge distinct such P regions or connectors, and the two types of charge are disjoint. Thus the number of F subruns is at most (C+1)+C=2C+1.

Write F_A(t), F_B(t) for the numbers of fully flipped initially clean regions with initial label A, B respectively, F(t)=F_A(t)+F_B(t), and D(t)=F_A(t)-F_B(t). In each F subrun initial labels alternate, so its contribution to D(t) has absolute value at most one. Therefore at every row

    |D(t)| <= 2C+1.                                             (1)

The function F(t) is nondecreasing from zero to at least R-C, and increases by at most two per step, since a step flips at most two individual beads and each newly completed nonempty region must contain a bead flipped at that step.

## 3. Four ordered, oppositely signed phase sets

Put h=C+1, B=24h, R=97h. Since R-C=96h+1>=4B, for j=1,2,3,4 let t_j be the first row with F(t_j)>=jB; let t_0=0. These times are strictly increasing. At every threshold the overshoot is at most one, so

    F(t_j)-F(t_(j-1)) >= B-1=24h-1.

By (1), the change of D over any phase has absolute value at most 2(2C+1)=4h-2. Hence the number of new F regions of either initial label in that phase is at least

    ((24h-1)-(4h-2))/2 = (20h+1)/2,

and therefore at least 10h+1 (the counts are integers). At most C=h-1 of those were already partial at the beginning of the phase. Consequently in each phase, for either initial label, at least 9h+2 regions were U at its start and F at its end.

Choose four disjoint sets T_1,T_2,T_3,T_4 of exactly 9h such regions from phases 1,2,3,4, taking initial labels A,B,A,B respectively. They are disjoint because each region becomes F only once. In particular every region in T_j is entirely unflipped at each t_i with i<j, and entirely flipped at each t_i with i>=j. This conclusion requires no control of what happens within a phase.

## 4. Four-region anchor obstruction

Consider any incidence colour whose four external regions contain exactly one member of each T_j. Its four external beads have respectively initial labels A,B,A,B and change in the four designated phases. The external A-counts at t_0,t_1,t_2,t_3,t_4 are therefore 2,1,2,1,2. By fairness the corresponding anchor A-counts are 3,4,3,4,3.

This colour cannot have a good anchor at both t_0 and t_2. Indeed a good six-bead anchor with three A beads must be either AAABBB or BBBAAA. At t_1 its A-count differs from its initial count, so at least one anchor bead has already flipped. If its t_2 state were the initial string, that bead would have flipped back, contrary to exactly-once. If instead its t_2 state were the complement, every anchor bead would already have flipped, so its A-count could not change at t_3. This contradicts the required count four. Thus every incidence colour meeting the four phase sets is bad at t_0 or t_2. Since each row has at most C bad anchors, there can be at most 2C such colours.

It follows that any incidence family with the following property forces a contradiction:

    For every four disjoint 9h-element subsets T_1,T_2,T_3,T_4 of [97h],
    more than 2C distinct incidence indices have one region in each T_j.  (H)

For a completely explicit but larger finite construction, include 2C+1 copies of each four-element subset of [97h]. Every possible phase tuple has a hitting subset, hence has at least 2C+1 such colours. This already answers the absolute-constant question with a deterministic family using O((C+1)^5) colours.

## 5. Linear-size incidence family by a finite probabilistic argument

We now prove (H) using only M=240000h incidence colours, apart from R extra coverage colours. Independently sample M uniformly random four-element subsets of [R]. Treat each sample as a new distinct colour even when subsets repeat. For any fixed ordered tuple of four disjoint 9h-element sets, the probability p that a sample hits each set once is

    p = (9h)^4 / binom(97h,4)
      >= 24 * (9/97)^4 > 1/600.

The final strict inequality is the exact integer comparison 600*24*9^4=94478400 > 97^4=88529281. Let X count the hitting samples. Independence gives E[2^(-X)]=(1-p/2)^M<=exp(-Mp/2). By Markov's inequality,

    Pr(X<2h) <= 2^(2h) exp(-Mp/2) < exp(2h-200h).

There are at most 5^R ordered disjoint four-set tuples (label each region 0,1,2,3,4). The union bound, using 5<exp(2) and R=97h, shows that the probability of any tuple having fewer than 2h hits is less than

    exp(194h + 2h - 200h) = exp(-4h) < 1.

Thus a finite family exists satisfying (H), since 2h>2C. To guarantee every P_i is nonempty, add R deterministic incidence indices whose patterns are the four consecutive regions starting at i modulo R (R>=4); duplicates are again distinct colours. Adding colours cannot destroy (H).

There are M+R incidence colours and R-1 separator colours, so

    k = M+2R-1 = 240194h-1.

All colours occur either ten or two times. With this incidence family the argument of §§1–4 rules out every exactly-once fair flipping sequence under the cap k+C. Some finite sequence always exists (choose any fair bisection and pair each colour's A and B beads arbitrarily), so cut(N) is finite and an integer; it is at least k+C+1=k+h=k+(k+1)/240194. This proves the theorem, including the unbounded and linear overhead assertions.

## 6. Source scope and novelty

The original question is the second sentence of Question 4.11, §4.6 p.15 of arXiv:2612.09956v1, asking whether cut(N)<=k+C for some absolute constant C. The primary indexed text on that page and the definitions in the abstract/§1.3 and §4 were checked on 2026-12-10. Direct PDF and screenshot retrieval were unavailable; the indexed primary supplies the exact statement. The external [first-half refutation](https://www.trureturing.org/research/alon-grabarz-grytczuk-wieclawska-2026-question-4-11/) is a 30-bead, six-colour example showing k+2 insufficient, not a proof of unbounded additive overhead. Bounded public searches on 2026-12-10 for the exact question, title, constant-overhead variant, and the external proof catalogue did not locate an answer to the second half. Worldwide priority is not asserted; independent source and literature checks and two distinct nonauthor mathematical reviews are required before promotion. The proof is self-contained apart from elementary Markov/union bounds for the stronger linear-size family; the deterministic family needs no probability.
