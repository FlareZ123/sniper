# Cyclic capacity <=20 and the exact histogram-incidence kernel

Agent21, 2026-12-10, continuation of [cyclic-capacity-agent21.md](cyclic-capacity-agent21.md). Partial theorems for the ordered-neighbor model, not an unrestricted solution. Source full text and novelty pending.

## 1. Stronger exact capacity exclusion

Use the preceding manuscript's notation: K is the number of ordered interior triples for which the two complementary P4 paths realize all six unordered pairs; every successful rule with V varying endpoint-histogram classes satisfies 60-|V| <= K. Every consistent cyclic-word assignment has total integer deficit 48-2K. For K >=17, a cycle with two E marks exists, and a label/symbol permutation normalizes it to word 00011 at cycle 01234. This is the only symmetry reduction used.

The new standalone [C++17 checker](../sims/cycle_capacity_agent21.cpp) reproduces the same exact search as the earlier Python implementation with 256-bit state masks. For each of 24 cycles generate all 243 ternary words and their five (color,type,key) tokens, and construct the 60 shared triple edges from the permutation list. The edge cost is infinity for different shared colors; otherwise it counts unmatched marks, with zero for a matched opposite E/M pair with equal key or two unmarked tokens. Vertex cost is two minus its mark count. For a domain of a neighboring cycle the code computes, for every local word, the minimum allowed edge cost in {0,1,2}; no finite cost means exclusion. The sum of independent vertex and edge minima is a lower bound L. Conditional on a local word, replace the six minima of its incident factors by the corresponding conditional minima. The resulting bound is again valid because all other factors retain their independent minima. Bitset convolution represents exactly the sets of words whose six nonnegative cost increments have a given sum. Delete a word if the sum exceeds B-L, and iterate to a fixed point. If a domain is empty, the branch is contradictory; otherwise split any nonsingleton domain into all singleton choices. At a leaf the code checks shared colors and the exact number of matched marks. All pruning is integer and exhaustive. A node cap, if reached, prints UNKNOWN, never UNSAT.

Local replay (g++ -std=c++17 -O3, assertions enabled):
 
    budget 0: 1 node, UNSAT
    budget 2: 1930 nodes, UNSAT
    budget 4: 486190 nodes, 444761 contradictory leaves, depth 12, UNSAT
    budget 6: 30716783 nodes, 28106477 contradictory leaves, depth 15, UNSAT

The budget-6 run used cap 50000000 and terminated naturally in 452.285 seconds, below cap. Reproduce with:

    g++ -std=c++17 -O3 cycle_capacity_agent21.cpp -o capacity
    ./capacity 6

Consequently K <=20 and |V| >=40. This improves the earlier 38 bound by two and the Director's 35 by five. Exact K, the possibility of larger V, and unrestricted decoding remain open.

## 2. Analytic rank and kernel theorem

Let M be the 120-by-100 seating/view incidence matrix, with one row per permutation abcde of five distinct labels, and columns L_ab, I_abc, R_de representing its five views. Over **every field** (indeed with variables in any abelian group), all solutions of Mx=0 are precisely

    L_ab = ell_ab,
    I_abc = ell_bc - ell_ab + H_a,
    R_de = -ell_de - sum_{a not in {d,e}} H_a,

where the twenty ell_ab and five H_a are arbitrary. Thus over every field rank M =75. The formulas use only addition/subtraction, so hold integrally as well. In particular any two real or integer local weight assignments producing the same histogram component differ by exactly this 25-parameter gauge.

**Proof.** The displayed expression telescopes on a seating, so lies in the kernel. Subtract the solution with ell=L and H=0. It is enough to characterize a kernel vector with L=0. Swapping the first two labels of abcde yields

    I_abc - I_bac = I_acd - I_bcd.

Using d and e in turn, for each fixed middle c the difference between rows a,b of the off-diagonal four-by-four matrix (I_acd) is independent of the permissible last label d. Denote this difference by D_ab. For any three distinct rows there is a fourth column not among them; evaluating all differences in that column proves D_ab+D_bf=D_af. Hence row differences have the form r_a-r_b. Subtracting these row potentials leaves a value depending only on the column. This proves that I_abc=A_ab+B_bc for directed-pair arrays A,B.

Substitution into the swap equation gives

    C_ac - C_bc = A_ab - A_ba,   C_ab=A_ab+B_ab.

The same row-difference argument on the five-by-five off-diagonal C matrix yields C_ab=U_a+W_b and A_ab-A_ba=U_a-U_b. Put H_a=U_a+W_a. The original equation is

    A_ab + U_b + H_c + W_d + B_de + R_de = 0.

For fixed d,e the first three labels a,b,c may be permuted. Define Q_ab=A_ab+U_b-H_a-H_b. The swap identity makes Q symmetric. The preceding equation becomes Q_ab+H_a+H_b+H_c plus a term depending only on d,e. Thus Q has the same value on all three edges of every triangle. Since the complete graph on five labels is triangle-connected, Q_ab is one constant q. It follows that A_ab=H_a+W_b+q and B_bc=-W_b-q. Hence I_abc=H_a and R_de is minus the sum of the three complementary H values. Restoring ell proves the theorem. Parameters are uniquely recovered from L and any I_abc for each fixed first a. No division was used. QED.

The rank/kernel result is independent of the endpoint-variation condition and of the number of symbols. It exposes the complete linear redundancy of a histogram-first search and may permit a gauge-normalized formulation; it does not assert that a real or integer solution can be chosen one-hot. A successful three-color rule must still satisfy the discrete one-hot constraints on all views and separate every conflicting pair.
