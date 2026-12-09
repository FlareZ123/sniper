# Composite arbitrary-color buffers and longer-path repair

Agent 2, 2026-11-30. Candidate reusable lemmas for the cubic block profile method. All local ingredients use the existing exact certificates; the composition and lattice arguments are analytic. Independent review and novelty assessment pending.

## 1. Notation and local input

Write E_j for the unit closed-path count at order j (number of vertices), and

    U=2E3-E5; v_a=U-E_(a+1);
    w=E2+E3-E5; d1=-E2+E3+E4-E5; d2=-E2+2E3-E4.

For disjoint end fragments of weights a,b and signs x,y, the relative signed charge is e=d-x*v_a-y*v_b, where d is the closed-count difference. Its weighted sum (weight j at E_j) is zero. The first three lattice coordinates are

    t=sum_j e_j; B=-e5-t; C=-e5-t-e4.

For paths through order 5 these are exactly the coordinates in the basis (w,d1,d2). For maximum order L>=5, adjoin the directions

    u_j=E_j+(j-3)E2-(j-2)E3,  6<=j<=L.

Each u_j has weighted sum and coordinate sum zero and vanishes at E4,E5. Consequently (w,d1,d2,u_6,...,u_L) is an integer basis of the weighted-zero lattice, with the remaining coordinates h_j=e_j. Subtract the h_j u_j and use the old three-coordinate identity to see both existence and uniqueness.

The [arbitrary-color parent certificate](arbitrary-bare-matching-kernel-theorem.md) gives, for score at least eight, disjoint end weights (1,1) and either prescribed pair of endpoint colors, with relative charge t*w, t=0 at interior residue 2 modulo four and at least one of t=+/-1 at residue 0. The [double-free certificate](unbounded-bare-path-cycle-kernel-theorem.md) gives, at score at least nine, disjoint end weights (1,1), opposite endpoint colors, and the full correction palette: at residue zero either scalar sign +/-1 independently of correction in {0,+/-d1,+/-d2}; at residue two scalar zero with any one such correction, or scalar -2,0,2 with zero correction. All paths in these interfaces have order at most five. Scores are additive over words, with each letter having weight 0,1,or 2.

## 2. Arbitrary-color full buffer at score 28

**Lemma.** Every word of weighted score at least 28 has disjoint end weights (1,1) with either prescribed pair of endpoint colors, and the same full correction palette as the mixed score-nine interface.

Split the word greedily into three consecutive nonempty subwords A,B,C of score at least 8,9,9 respectively. The greedy first two consume at most 9,10, so the final score is at least 9. Use the arbitrary-color scalar interface on A and the full mixed palette on B,C. At the two internal junctions choose opposite colors, as forced by the mixed B and C and the specified right exterior color. The arbitrary-color A accommodates the resulting left/right colors. The junction of two weight-one fragments of color z adds to the total relative charge

    z*(2v_1+E2) = z*(w+d1+d2).

The two junction charges cancel. The scalar term from A is some m in {-1,0,1}, with m odd precisely at residue zero. Let q_B,q_C indicate residue-zero words. We can assign a specified nonzero B/C correction to either B or C, preserving free +/-1 scalar signs on every residue-zero piece; an uncorrected residue-two piece provides -2,0,2.

If all three words have residue zero, the two adjustable unit signs around m permit either target +/-1. If only A has residue zero, choose the correction (if any) on one of B,C and adjust by 0 or the opposite double sign on the other. If A has residue two and exactly one of B,C has residue zero, put any correction on that unit-sign piece. These exhaust the cases of odd total number of residue-zero words, i.e. combined residue zero. For combined residue two, if all words have residue two use scalar zero and either free double sign when no correction is needed. If A has residue two and B,C have residue zero, their cancelling unit signs realize zero, and like signs realize either double sign. If A has residue zero and precisely one of B,C does, use its sign opposite m for target zero (with any correction); without a correction the remaining residue-two piece supplies either required double sign. This proves the palette for arbitrary exterior colors.

## 3. Long-path correction at score 2j+13 (j>=6)

**Lemma.** For any j>=6 and any word of weighted score at least 2j+13, either pair of endpoint colors is possible with disjoint end weights (1,1), with h_j=+1 or -1 as desired and every other h_i=0. All closed paths have order at most max(5,j), and

    |t|+|B|+|C| <= 3j-1.

Proof. Choose a prefix A of greedy score at least eight (at most nine), then a middle subword of exactly k=j-2 letters, and leave the suffix B of score at least eight. Such a split exists: the remaining score after A is at least 2j+4, so there are at least j+2 letters, and deleting k uses at most 2k=2j-4 score. Thus the remaining suffix has score >=8. Use the arbitrary-color (1,1) scalar interface on A and B, with both middle-facing ends of the specified color z. Color all spine edges through the k middle vertices z, and the child bridges at those vertices -z. The two inner end fragments together with the k spine vertices form a closed monochromatic path of order j, and no other path uses these spine edges.

For each family choose a child profile (p,d) in the following table (from profiles.txt blob ff4981be8198b22e07838bd58e66f75df5af87c4), with p<=4. Write g=d+E_(p+1); then its weighted sum is 1, each coordinate of g has absolute value at most two, and the three values sum(g), g5+sum(g), g5+g4+sum(g) each have absolute value at most one. These assertions are direct substitution.

| Family | p | d2,d3,d4,d5 |
|---:|---:|---|
|0|2|0,1,0,-1|
|1|2|-1,0,0,0|
|2|1|0,1,-1,0|
|3|2|0,1,0,-1|
|4|2|-1,0,0,0|
|5|3|0,-1,0,0|
|6|1|-2,1,0,0|
|7|1|-2,1,0,0|
|8|1|-2,1,0,0|
|9|1|-1,2,0,-1|
|10|2|-2,-1,0,1|
|11|2|-1,0,0,0|
|12|3|-2,0,-1,1|
|13|1|-1,2,0,-1|
|14|1|-1,2,0,-1|
|15|2|-2,-1,0,1|

At every middle vertex the child path closes at order p+1<=5 and contributes -z*g. The total relative charge after splicing is

    e=(t_A+t_B)w + z*(2v_1+E_j-sum_middle g).

It has weighted sum zero, and h_j=z with every other long coordinate zero. The three scalar/lattice coordinates satisfy |t|<=k+3, |B|<=k+1, |C|<=k+1: in the bracket the three coordinates are 1-sum(sum(g)), 1+sum(g5+sum(g)), and 1+sum(g5+g4+sum(g)), respectively; t_A+t_B changes only t by at most two. Therefore the stated low-coordinate bound is 3k+5=3j-1. The proof uses the actual child words, not just their residues. In particular score 28 suffices for both the ordinary palette and j=6 repair, and score 31 suffices for every j in 6,...,9.

## 4. Many virtual buffers on one chain

A **unit buffer** for path-order cap L is a word of score at least H_L=max(28,2L+13) (take H_5=28). Each can realize the full regular palette and, when needed, either sign of each individual long coordinate h_j as in section 3.

For any odd positive integer a, a chain of score at least (H_L+1)a-1 can be split greedily into a consecutive unit buffers. Prescribe arbitrary external endpoint colors and choose the a-1 internal junction colors alternating, so they sum to zero. Since each piece accepts either pair of colors with fixed disjoint weight-one ends, every independent choice of its palette or long correction can be realized. Joining pieces adds only the junction charges z*(w+d1+d2), which cancel exactly. All joined paths have order two, so no additional long path arises. Thus one such chain supplies a independent unit buffers, with no change to the external fragment sizes or colors. Several ordinary chains may supply these odd unit counts additively. A single sufficiently rich chain can replace any finite required buffer budget, padding an even unit count by one.

## 5. Exact correction and parity

Given a weighted-zero integral discrepancy with coordinates (t,B,C,h_6,...,h_L), suppose at least

    |t|+|B|+|C| + sum_{j=6}^L 3j*|h_j|

unit buffers are available, with their end colors fixed. Use one unit for each long-coordinate correction, of the necessary sign. Each such unit creates exactly the intended long coefficient, and adds low-coordinate norm at most 3j-1. Hence the remaining low-coordinate l1 discrepancy is at most the number of remaining units. Use one regular unit per unit of B or C discrepancy; the remaining units provide scalar flexibility (each uncorrected residue-zero piece supplies +/-1, each uncorrected residue-two piece supplies -2,0,2; corrected residue-zero pieces still provide +/-1). The attainable scalar interval has step two and radius at least the number of uncorrected units, enough to finish whenever parity agrees.

For a disjoint-end replacement with both exterior vertices excluded, the total number of red/blue components of its coloring, including open fragments, is determined by the total number of vertices and internal edges. Thus the parity of the sum of its closed-count differences is independent of the chosen witness and equals one at interior residue zero and zero at residue two. The end baselines have coordinate sum zero, so this is also the relative scalar parity. This reasoning is unaffected by allowing longer closed paths. For an odd-piece split, the parity of the number of residue-zero pieces equals the original residue-zero indicator, since all piece orders are even and the number of pieces is odd. The junction charges cancel. Therefore the standard kernel order-count parity argument applies equally to these virtual buffers, after long corrections or after ordinary coordinate corrections.

These lemmas do not themselves provide a coloring of arbitrary bare components, but replace the distributed strong-buffer requirement by a flexible additive capacity and enable exact repair in any fixed larger path-order cap. In particular the [four-edge unbounded bare-path/cycle theorem](unbounded-bare-path-cycle-kernel-theorem.md) can retain its original local templates and use one chain of score 29*777-1 at root or 29*779-1 at nonroot instead of its distributed score-nine buffers, provided its separate tree-component condition is still met. The [arbitrary bare matching theorem](arbitrary-bare-matching-kernel-theorem.md) similarly accepts one score 29*51-1 or 29*55-1 chain. Their proof only needs weight one at designated free incidences and paired incidences of weight at most three, which the weight-(1,1) composite interfaces satisfy.
